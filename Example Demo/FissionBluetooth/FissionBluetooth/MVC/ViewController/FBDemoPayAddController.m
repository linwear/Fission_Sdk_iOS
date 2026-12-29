//
//  FBDemoPayAddController.m
//  FissionBluetooth
//

#import "FBDemoPayAddController.h"
#import "FBDemoPaySupport.h"
#import "FBDevicePayViewController.h"
#import <AuthenticationServices/AuthenticationServices.h>
#import <FirebaseMessaging/FirebaseMessaging.h>
#import <WebKit/WebKit.h>

typedef NS_ENUM(NSInteger, FBDemoPayAddState) {
    FBDemoPayAddStateAccount = 0,
    FBDemoPayAddStateTerms,
    FBDemoPayAddStateMethod,
    FBDemoPayAddStateCode,
    FBDemoPayAddStateNickname,
    FBDemoPayAddStateWorking,
    FBDemoPayAddStateFailed,
    FBDemoPayAddStateSuccess,
};

@interface FBDemoPayAddController () <ASAuthorizationControllerDelegate, ASAuthorizationControllerPresentationContextProviding>
@property (nonatomic, copy) NSArray<FBPayCard *> *cards;
/// 不为空时是继续验证这张卡，不走录卡和条款。
@property (nonatomic, strong) FBPayCard *resumeCard;
@property (nonatomic, assign) FBDemoPayAddState state;
@property (nonatomic, strong) UITextField *codeField;
@property (nonatomic, strong) UITextField *nicknameField;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *detailLabel;
@property (nonatomic, strong) UIStackView *accountStack;
@property (nonatomic, strong) ASAuthorizationAppleIDButton *appleSignInButton;
@property (nonatomic, strong) UILabel *appleEmailWarningLabel;
@property (nonatomic, strong) ASAuthorizationController *appleAuthController;
@property (nonatomic, strong) UIButton *primaryButton;
@property (nonatomic, strong) UIButton *skipButton;
@property (nonatomic, strong) UITextView *termsView;
@property (nonatomic, strong) WKWebView *termsWebView;
@property (nonatomic, strong) UIStackView *agreeRow;
@property (nonatomic, strong) UISwitch *agreeSwitch;
@property (nonatomic, strong) UIStackView *methodStack;
@property (nonatomic, copy) NSArray<NSDictionary<NSString *, NSString *> *> *authMethods;
@property (nonatomic, strong) FBPayCard *pendingCard;
@property (nonatomic, copy) NSString *appleEmail;
@property (nonatomic, copy) NSString *failMessage;
@property (nonatomic, assign) BOOL addStarted;
@property (nonatomic, assign) BOOL addClosed;
@property (nonatomic, assign) BOOL termsAccepted;
@property (nonatomic, assign) BOOL waitingForUser;
@end

@implementation FBDemoPayAddController

- (instancetype)initWithCards:(NSArray<FBPayCard *> *)cards {
    if (self = [super init]) {
        _cards = [cards copy] ?: @[];
    }
    return self;
}

- (instancetype)initWithPendingCard:(FBPayCard *)card cards:(NSArray<FBPayCard *> *)cards {
    if (self = [self initWithCards:cards]) {
        _resumeCard = FBDemoPayCloneCard(card);
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = LWLocalizbleString(self.resumeCard ? @"Continue Verification" : @"Add Bank Card");
    self.view.backgroundColor = COLOR_HEX(0xF4F6FA, 1);

    self.primaryButton = FBDemoPayActionButton(LWLocalizbleString(@"Continue"), self, @selector(primaryTapped));
    [self.view addSubview:self.primaryButton];
    [self.primaryButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.leading.mas_equalTo(48);
        make.trailing.mas_equalTo(-48);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-16);
        make.height.mas_equalTo(48);
    }];
    self.skipButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.skipButton.titleLabel.font = FONT(15);
    [self.skipButton setTitle:LWLocalizbleString(@"Skip for Now") forState:UIControlStateNormal];
    [self.skipButton setTitleColor:BlueColor forState:UIControlStateNormal];
    [self.skipButton addTarget:self action:@selector(skipTapped) forControlEvents:UIControlEventTouchUpInside];
    self.skipButton.hidden = YES;
    [self.view addSubview:self.skipButton];
    [self.skipButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.bottom.equalTo(self.primaryButton.mas_top).offset(-8);
        make.height.mas_equalTo(36);
    }];

    self.titleLabel = UILabel.new;
    self.titleLabel.font = FONTBOLD(22);
    self.titleLabel.textColor = COLOR_HEX(0x1C2430, 1);
    self.titleLabel.numberOfLines = 0;
    self.detailLabel = UILabel.new;
    self.detailLabel.font = FONT(15);
    self.detailLabel.textColor = COLOR_HEX(0x8A93A6, 1);
    self.detailLabel.numberOfLines = 0;
    [self.view addSubview:self.titleLabel];
    [self.view addSubview:self.detailLabel];
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(24);
        make.right.mas_equalTo(-24);
        make.top.mas_equalTo(FBNavigationBarHeight + 28);
    }];
    [self.detailLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.titleLabel);
        make.top.equalTo(self.titleLabel.mas_bottom).offset(8);
    }];

    self.codeField = [self field:LWLocalizbleString(@"One-time Code") text:@""];
    self.codeField.keyboardType = UIKeyboardTypeNumberPad;
    self.nicknameField = [self field:LWLocalizbleString(@"Card nickname") text:@""];
    self.appleSignInButton = [ASAuthorizationAppleIDButton buttonWithType:ASAuthorizationAppleIDButtonTypeSignIn style:ASAuthorizationAppleIDButtonStyleBlack];
    self.appleSignInButton.cornerRadius = 12;
    [self.appleSignInButton addTarget:self action:@selector(appleSignIn) forControlEvents:UIControlEventTouchUpInside];
    self.appleEmailWarningLabel = UILabel.new;
    self.appleEmailWarningLabel.font = FONT(13);
    self.appleEmailWarningLabel.textColor = UIColorRed;
    self.appleEmailWarningLabel.numberOfLines = 0;
    self.appleEmailWarningLabel.text = LWLocalizbleString(@"Share your Apple ID email. Hiding it will make sign-in fail.");
    self.accountStack = [[UIStackView alloc] initWithArrangedSubviews:@[self.appleSignInButton, self.appleEmailWarningLabel, self.codeField, self.nicknameField]];
    self.accountStack.axis = UILayoutConstraintAxisVertical;
    self.accountStack.spacing = 12;
    [self.view addSubview:self.accountStack];
    [self.accountStack mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(16);
        make.right.mas_equalTo(-16);
        make.top.equalTo(self.detailLabel.mas_bottom).offset(24);
    }];
    for (UIView *view in self.accountStack.arrangedSubviews) {
        if ([view isKindOfClass:UILabel.class]) continue;
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(48);
        }];
    }

    self.termsView = UITextView.new;
    self.termsView.editable = NO;
    self.termsView.font = FONT(15);
    self.termsView.textColor = COLOR_HEX(0x1C2430, 1);
    self.termsView.backgroundColor = UIColor.whiteColor;
    self.termsView.layer.cornerRadius = 12;
    self.termsView.textContainerInset = UIEdgeInsetsMake(12, 10, 12, 10);
    self.termsView.hidden = YES;
    [self.view addSubview:self.termsView];
    self.termsWebView = [[WKWebView alloc] initWithFrame:CGRectZero];
    self.termsWebView.hidden = YES;
    self.termsWebView.layer.cornerRadius = 12;
    self.termsWebView.clipsToBounds = YES;
    [self.view addSubview:self.termsWebView];

    self.agreeSwitch = [UISwitch new];
    [self.agreeSwitch addTarget:self action:@selector(agreeChanged) forControlEvents:UIControlEventValueChanged];
    UILabel *agreeLabel = UILabel.new;
    agreeLabel.font = FONT(15);
    agreeLabel.textColor = COLOR_HEX(0x1C2430, 1);
    agreeLabel.numberOfLines = 0;
    agreeLabel.text = LWLocalizbleString(@"I agree to the terms and conditions");
    self.agreeRow = [[UIStackView alloc] initWithArrangedSubviews:@[self.agreeSwitch, agreeLabel]];
    self.agreeRow.axis = UILayoutConstraintAxisHorizontal;
    self.agreeRow.spacing = 12;
    self.agreeRow.alignment = UIStackViewAlignmentCenter;
    self.agreeRow.hidden = YES;
    [self.view addSubview:self.agreeRow];
    [self.agreeRow mas_makeConstraints:^(MASConstraintMaker *make) {
        make.leading.mas_equalTo(24);
        make.trailing.mas_equalTo(-24);
        make.bottom.equalTo(self.skipButton.mas_top).offset(-8);
    }];
    [self.termsView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(16);
        make.right.mas_equalTo(-16);
        make.top.equalTo(self.detailLabel.mas_bottom).offset(16);
        make.bottom.equalTo(self.agreeRow.mas_top).offset(-12);
    }];
    [self.termsWebView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.termsView);
    }];

    self.methodStack = UIStackView.new;
    self.methodStack.axis = UILayoutConstraintAxisVertical;
    self.methodStack.spacing = 12;
    self.methodStack.hidden = YES;
    [self.view addSubview:self.methodStack];
    [self.methodStack mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(16);
        make.right.mas_equalTo(-16);
        make.top.equalTo(self.detailLabel.mas_bottom).offset(24);
    }];

    if ([FBPayCommand fbPayHasWalletSession]) {
        FBDemoPaySignedIn = YES;
    }
    if (FBDemoPaySignedIn) {
        [self showState:FBDemoPayAddStateWorking];
        [self beginCapture];
    } else {
        [self.navigationController popViewControllerAnimated:YES];
    }
}

- (UITextField *)field:(NSString *)placeholder text:(NSString *)text {
    UITextField *field = UITextField.new;
    field.backgroundColor = UIColor.whiteColor;
    field.layer.cornerRadius = 12;
    field.font = FONT(15);
    field.placeholder = placeholder;
    field.text = text;
    field.clearButtonMode = UITextFieldViewModeWhileEditing;
    field.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 14, 44)];
    field.leftViewMode = UITextFieldViewModeAlways;
    return field;
}

- (void)showState:(FBDemoPayAddState)state {
    self.state = state;
    BOOL account = state == FBDemoPayAddStateAccount;
    BOOL code = state == FBDemoPayAddStateCode;
    BOOL nickname = state == FBDemoPayAddStateNickname;
    BOOL terms = state == FBDemoPayAddStateTerms;
    BOOL method = state == FBDemoPayAddStateMethod;
    self.accountStack.hidden = !account && !code && !nickname;
    self.methodStack.hidden = !method;
    self.appleSignInButton.hidden = !account;
    self.appleEmailWarningLabel.hidden = !account;
    self.codeField.hidden = !code;
    self.nicknameField.hidden = !nickname;
    if (!terms) {
        self.termsView.hidden = YES;
        self.termsWebView.hidden = YES;
    }
    self.agreeRow.hidden = !terms;
    self.skipButton.hidden = !code && !terms && !method;
    [self.skipButton setTitle:(terms || method) ? LWLocalizbleString(@"Cancel") : LWLocalizbleString(@"Skip for Now") forState:UIControlStateNormal];
    self.primaryButton.hidden = state == FBDemoPayAddStateWorking || account || method;
    self.primaryButton.enabled = !terms || self.agreeSwitch.on;
    self.primaryButton.alpha = self.primaryButton.enabled ? 1 : 0.4;
    NSString *title = LWLocalizbleString(@"Set Up Payment");
    NSString *detail = LWLocalizbleString(@"Sign in with Apple to add a bank card to the watch");
    NSString *button = LWLocalizbleString(@"Continue");
    if (terms) {
        title = LWLocalizbleString(@"Terms and Conditions");
        detail = @"";
        button = LWLocalizbleString(@"Accept");
    } else if (method) {
        title = LWLocalizbleString(@"Verify Identity");
        detail = LWLocalizbleString(@"Choose a verification method");
        [self reloadAuthMethods];
    } else if (code) {
        title = LWLocalizbleString(@"Verify Identity");
        detail = LWLocalizbleString(@"Enter the code sent to you");
        button = LWLocalizbleString(@"Verify and Add");
    } else if (nickname) {
        title = LWLocalizbleString(@"Name this card");
        detail = LWLocalizbleString(@"This name is shown in the wallet");
        button = LWLocalizbleString(@"Save");
    } else if (state == FBDemoPayAddStateWorking) {
        title = LWLocalizbleString(@"Adding the card to the watch");
        if (self.termsAccepted) {
            detail = LWLocalizbleString(@"Adding the card to the watch");
        } else if (self.resumeCard) {
            title = LWLocalizbleString(@"Verify Identity");
            detail = LWLocalizbleString(@"Preparing verification");
        } else if (self.pendingCard.maskedPan.length) {
            detail = LWLocalizbleString(@"Installing the card on the watch");
        } else {
            detail = LWLocalizbleString(@"Follow the instructions to enter the card");
        }
    } else if (state == FBDemoPayAddStateFailed) {
        title = LWLocalizbleString(@"Could not add the bank card");
        detail = self.failMessage ?: @"";
        button = LWLocalizbleString(@"Retry");
    } else if (state == FBDemoPayAddStateSuccess) {
        title = LWLocalizbleString(@"Bank card added");
        detail = @"";
        button = LWLocalizbleString(@"Done");
    }
    self.titleLabel.text = title;
    self.detailLabel.text = detail;
    [self.primaryButton setTitle:button forState:UIControlStateNormal];
}

- (void)primaryTapped {
    if (self.state == FBDemoPayAddStateTerms) {
        if (!self.agreeSwitch.on) return;
        [self continueAfterTerms];
    } else if (self.state == FBDemoPayAddStateCode) {
        [self verifyThenCapture];
    } else if (self.state == FBDemoPayAddStateNickname) {
        [self saveNickname];
    } else if (self.state == FBDemoPayAddStateFailed) {
        if (FBDemoPaySignedIn) {
            [self showState:FBDemoPayAddStateWorking];
            [self beginCapture];
        } else {
            [self showState:FBDemoPayAddStateAccount];
        }
    } else if (self.state == FBDemoPayAddStateSuccess) {
        [self returnToWallet];
    }
}

- (void)performPayLoginWithJWT:(NSString *)jwt {
    WeakSelf(self);
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    [[FIRMessaging messaging] tokenWithCompletion:^(NSString * _Nullable token, NSError * _Nullable error) {
        NSString *push = [token stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
        if (!push.length) {
            GCD_MAIN_QUEUE(^{
                [NSObject dismiss];
                [NSObject showHUDText:LWLocalizbleString(@"FCM token is required")];
            });
            return;
        }
        [FBPayCommand.sharedInstance fbPayLoginWithIdToken:jwt fcmToken:push email:weakSelf.appleEmail block:^(NSError * _Nullable error) {
            GCD_MAIN_QUEUE(^{
                [NSObject dismiss];
                if (error) {
                    [NSObject showHUDText:error.localizedDescription];
                    return;
                }
                FBDemoPaySignedIn = YES;
                FBDemoPaySyncPushTopics(YES);
                [weakSelf showState:FBDemoPayAddStateWorking];
                [weakSelf beginCapture];
            });
        }];
    }];
}

- (void)appleSignIn {
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    [FBPayCommand.sharedInstance fbPayPrepareLoginWithBlock:^(NSString * _Nullable nonce, NSError * _Nullable error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [NSObject dismiss];
            if (error) {
                [NSObject showHUDText:error.localizedDescription];
                return;
            }
            ASAuthorizationAppleIDProvider *provider = [ASAuthorizationAppleIDProvider new];
            ASAuthorizationAppleIDRequest *request = provider.createRequest;
            request.requestedScopes = @[ASAuthorizationScopeFullName, ASAuthorizationScopeEmail];
            if (nonce.length) request.nonce = nonce;
            ASAuthorizationController *controller = [[ASAuthorizationController alloc] initWithAuthorizationRequests:@[request]];
            controller.delegate = self;
            controller.presentationContextProvider = self;
            self.appleAuthController = controller;
            [controller performRequests];
        });
    }];
}

- (void)authorizationController:(ASAuthorizationController *)controller didCompleteWithAuthorization:(ASAuthorization *)authorization {
    self.appleAuthController = nil;
    if (![authorization.credential isKindOfClass:ASAuthorizationAppleIDCredential.class]) {
        [NSObject showHUDText:LWLocalizbleString(@"Apple sign-in failed")];
        return;
    }
    ASAuthorizationAppleIDCredential *credential = (ASAuthorizationAppleIDCredential *)authorization.credential;
    NSString *idToken = [[NSString alloc] initWithData:credential.identityToken encoding:NSUTF8StringEncoding];
    if (!idToken.length) {
        [NSObject showHUDText:LWLocalizbleString(@"Apple sign-in failed")];
        return;
    }
    self.appleEmail = credential.email;
    if (self.appleEmail.length) {
        DDLog(@"[FBPay] apple email %@", self.appleEmail);
    }
    [self performPayLoginWithJWT:idToken];
}

- (void)authorizationController:(ASAuthorizationController *)controller didCompleteWithError:(NSError *)error {
    self.appleAuthController = nil;
    if ([error.domain isEqualToString:ASAuthorizationErrorDomain] && error.code == ASAuthorizationErrorCanceled) return;
    [NSObject showHUDText:error.localizedDescription ?: LWLocalizbleString(@"Apple sign-in failed")];
}

- (ASPresentationAnchor)presentationAnchorForAuthorizationController:(ASAuthorizationController *)controller {
    if (self.view.window) return self.view.window;
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (![scene isKindOfClass:UIWindowScene.class]) continue;
        UIWindow *window = ((UIWindowScene *)scene).keyWindow;
        if (window) return window;
    }
    return UIWindow.new;
}

- (void)verifyThenCapture {
    NSString *code = self.codeField.text ?: @"";
    FBPayCard *card = self.pendingCard;
    if (!code.length || !card) {
        [NSObject showHUDText:LWLocalizbleString(@"Enter the code sent to you")];
        return;
    }
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPayResumeProvisionWithCode:code card:card block:^(FBPayCard * _Nullable resumed, NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            [NSObject dismiss];
            // 已退出添卡，验证被取消，不再提示。
            if (!weakSelf || weakSelf.addClosed) return;
            if (error || !resumed.referenceNumber.length) {
                if (error.localizedDescription.length) [NSObject showHUDText:error.localizedDescription];
                return;
            }
            weakSelf.pendingCard = resumed;
            weakSelf.nicknameField.text = resumed.nickname;
            [weakSelf showState:FBDemoPayAddStateNickname];
        });
    }];
}

- (void)agreeChanged {
    BOOL agreed = self.agreeSwitch.on;
    self.primaryButton.enabled = agreed;
    self.primaryButton.alpha = agreed ? 1 : 0.4;
}

- (BOOL)termsLookLikeHTML:(NSString *)terms {
    NSString *lower = terms.lowercaseString;
    return [lower containsString:@"<html"] || [lower containsString:@"<body"] || [lower containsString:@"<p"] || [lower containsString:@"<div"] || [lower containsString:@"<br"];
}

- (void)presentTerms:(NSString *)terms {
    [self showState:FBDemoPayAddStateTerms];
    self.agreeSwitch.on = NO;
    [self agreeChanged];
    BOOL html = [self termsLookLikeHTML:terms];
    self.termsView.hidden = html;
    self.termsWebView.hidden = !html;
    if (html) {
        [self.termsWebView loadHTMLString:terms baseURL:nil];
    } else {
        self.termsView.text = terms;
    }
}

- (void)continueAfterTerms {
    self.termsAccepted = YES;
    [self showState:FBDemoPayAddStateWorking];
    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPayContinueCardAfterTermsWithBlock:^(FBPayCard * _Nullable card, NSArray<NSDictionary<NSString *,NSString *> *> * _Nullable authMethods, NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            if (!FBDemoPaySignedIn) return;
            if (authMethods.count) {
                weakSelf.authMethods = authMethods;
                [weakSelf showState:FBDemoPayAddStateMethod];
                return;
            }
            if (error || !card.referenceNumber.length) {
                [weakSelf failCapture:error];
                return;
            }
            weakSelf.pendingCard.referenceNumber = card.referenceNumber;
            weakSelf.nicknameField.text = weakSelf.pendingCard.nickname;
            [weakSelf showState:FBDemoPayAddStateNickname];
        });
    }];
}

- (void)saveNickname {
    NSString *name = [self.nicknameField.text stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    if (!name.length || !self.pendingCard) {
        [NSObject showHUDText:LWLocalizbleString(@"Name this card")];
        return;
    }
    self.pendingCard.nickname = name;
    [self finishWithCard:self.pendingCard];
}

- (void)skipTapped {
    if (self.state == FBDemoPayAddStateTerms || self.state == FBDemoPayAddStateMethod) {
        [self cancelCapture];
        return;
    }
    [self beginCapture];
}

- (void)reloadAuthMethods {
    for (UIView *view in self.methodStack.arrangedSubviews) {
        [self.methodStack removeArrangedSubview:view];
        [view removeFromSuperview];
    }
    [self.authMethods enumerateObjectsUsingBlock:^(NSDictionary<NSString *,NSString *> *method, NSUInteger index, BOOL *stop) {
        NSString *title = method[@"type"].length ? method[@"type"] : method[@"key"];
        NSString *key = method[@"key"].uppercaseString;
        NSString *value = method[@"value"] ?: @"";
        if (![key isEqualToString:@"EMV_3DS"] && ![key isEqualToString:@"APP_TO_APP"] && value.length && ![value hasPrefix:@"{"]) {
            title = [NSString stringWithFormat:@"%@  %@", title, value];
        }
        UIButton *button = FBDemoPayActionButton(title, self, @selector(authMethodTapped:));
        button.tag = (NSInteger)index;
        [self.methodStack addArrangedSubview:button];
        [button mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(48);
        }];
    }];
}

- (void)authMethodTapped:(UIButton *)sender {
    if (sender.tag < 0 || sender.tag >= (NSInteger)self.authMethods.count) return;
    NSDictionary *method = self.authMethods[sender.tag];
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPaySelectAuthenticationMethod:method block:^(NSDictionary * _Nullable action, NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            [NSObject dismiss];
            if (error) {
                [NSObject showHUDText:error.localizedDescription];
                return;
            }
            NSString *kind = action[@"action"];
            if ([action[@"needsCode"] boolValue] || [kind isEqualToString:@"otp"]) {
                [weakSelf showState:FBDemoPayAddStateCode];
                return;
            }
            NSString *urlText = action[@"url"];
            NSURL *url = urlText.length ? [NSURL URLWithString:urlText] : nil;
            if (!url) {
                if (urlText.length) [NSObject showHUDText:urlText];
                return;
            }
            [weakSelf showState:FBDemoPayAddStateWorking];
            [[UIApplication sharedApplication] openURL:url options:@{} completionHandler:^(BOOL success) {
                GCD_MAIN_QUEUE(^{
                    if (!success) {
                        [NSObject showHUDText:LWLocalizbleString(@"Could not open the verification page")];
                        [weakSelf showState:FBDemoPayAddStateMethod];
                        return;
                    }
                    [weakSelf resumeAfterAuth];
                });
            }];
        });
    }];
}

- (void)resumeAfterAuth {
    FBPayCard *card = self.pendingCard;
    if (!card) return;
    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPayResumeProvisionWithCode:nil card:card block:^(FBPayCard * _Nullable resumed, NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            if (error || !resumed.referenceNumber.length) {
                [weakSelf failCapture:error];
                return;
            }
            weakSelf.pendingCard = resumed;
            weakSelf.nicknameField.text = resumed.nickname;
            [weakSelf showState:FBDemoPayAddStateNickname];
        });
    }];
}

- (void)beginCapture {
    self.addStarted = YES;
    self.addClosed = NO;
    self.termsAccepted = NO;
    self.pendingCard = nil;
    [self showState:FBDemoPayAddStateWorking];
    if (self.resumeCard) {
        [self resumeVerification];
        return;
    }
    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPayBeginAddCardWithBlock:^(NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            if (!FBDemoPaySignedIn) return;
            if (error) {
                [weakSelf handleBeginError:error];
                return;
            }
            [weakSelf captureCard];
        });
    }];
}

- (void)handleBeginError:(NSError *)error {
    if (error.code == FBPayPasscodeRequiredCode) {
        [self askPasscodeThenRetry];
    } else if (error.code == FBPayDeviceLinkedToOtherUserCode) {
        [self confirmTransferThenRetry];
    } else {
        [self failCapture:error];
    }
}

- (void)resumeVerification {
    self.pendingCard = FBDemoPayCloneCard(self.resumeCard);
    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPayContinuePendingCard:self.pendingCard block:^(NSArray<NSDictionary<NSString *,NSString *> *> * _Nullable authMethods, NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            if (!FBDemoPaySignedIn || !weakSelf || weakSelf.addClosed) return;
            if (error.code == FBPayVerificationUnavailableCode) {
                // 还没有通知手表，不用发结束。
                weakSelf.addClosed = YES;
                [UIAlertObject presentAlertTitle:LWLocalizbleString(@"Prompt") message:error.localizedDescription cancel:nil sure:LWLocalizbleString(@"Done") block:^(AlertClickType clickType) {
                    [weakSelf returnToWallet];
                }];
                return;
            }
            if (error) {
                [weakSelf handleBeginError:error];
                return;
            }
            weakSelf.termsAccepted = YES;
            weakSelf.authMethods = authMethods;
            [weakSelf showState:FBDemoPayAddStateMethod];
        });
    }];
}

- (void)confirmTransferThenRetry {
    self.waitingForUser = YES;
    WeakSelf(self);
    FBDemoPayAskTransfer(self, ^(BOOL confirmed) {
        weakSelf.waitingForUser = NO;
        if (!confirmed) {
            [weakSelf cancelCapture];
            return;
        }
        [NSObject showLoading:LWLocalizbleString(@"Loading...")];
        [FBPayCommand.sharedInstance fbPayTransferDeviceWithBlock:^(NSError * _Nullable error) {
            GCD_MAIN_QUEUE(^{
                [NSObject dismiss];
                if (!weakSelf || weakSelf.addClosed) return;
                if (error) {
                    [weakSelf failCapture:error];
                    return;
                }
                [weakSelf beginCapture];
            });
        }];
    });
}

- (void)askPasscodeThenRetry {
    self.waitingForUser = YES;
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:LWLocalizbleString(@"Set Payment Password") message:LWLocalizbleString(@"Set a 4-digit payment password before adding a card. Do not use four identical digits, or four strictly increasing or decreasing digits.") preferredStyle:UIAlertControllerStyleAlert];
    [alert addTextFieldWithConfigurationHandler:^(UITextField * _Nonnull textField) {
        textField.keyboardType = UIKeyboardTypeNumberPad;
        textField.placeholder = LWLocalizbleString(@"Enter a 4-digit password");
    }];
    WeakSelf(self);
    [alert addAction:[UIAlertAction actionWithTitle:LWLocalizbleString(@"Cancel") style:UIAlertActionStyleCancel handler:^(UIAlertAction * _Nonnull action) {
        weakSelf.waitingForUser = NO;
        [weakSelf cancelCapture];
    }]];
    [alert addAction:[UIAlertAction actionWithTitle:LWLocalizbleString(@"Save") style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        NSString *pin = alert.textFields.firstObject.text ?: @"";
        if (pin.length != 4) {
            [NSObject showHUDText:LWLocalizbleString(@"Enter a 4-digit password")];
            [weakSelf askPasscodeThenRetry];
            return;
        }
        [NSObject showLoading:LWLocalizbleString(@"Loading...")];
        [FBPayCommand.sharedInstance fbPayNotifyPin:pin block:^(NSError * _Nullable error) {
            GCD_MAIN_QUEUE(^{
                [NSObject dismiss];
                weakSelf.waitingForUser = NO;
                if (error) {
                    [NSObject showHUDText:error.localizedDescription];
                    [weakSelf askPasscodeThenRetry];
                    return;
                }
                [weakSelf beginCapture];
            });
        }];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (FBPayCardUIConfig *)demoCardEntryConfiguration {
    FBPayCardUIFieldColors *fields = [FBPayCardUIFieldColors new];
    fields.borderColor = UIColor.whiteColor;
    fields.placeholderColor = COLOR_HEX(0x8A93A6, 1);
    fields.labelColor = COLOR_HEX(0x1C2430, 1);
    fields.errorColor = UIColorRed;

    FBPayCardUIButtonColors *primary = [FBPayCardUIButtonColors new];
    primary.fillColor = BlueColor;
    primary.titleColor = UIColor.whiteColor;
    primary.borderColor = BlueColor;

    FBPayCardUIButtonColors *secondary = [FBPayCardUIButtonColors new];
    secondary.fillColor = UIColor.whiteColor;
    secondary.titleColor = BlueColor;
    secondary.borderColor = BlueColor;

    FBPayCardUIColorConfig *colors = [FBPayCardUIColorConfig new];
    colors.fields = fields;
    colors.backgroundColor = COLOR_HEX(0xF4F6FA, 1);
    colors.primaryButton = primary;
    colors.secondaryButton = secondary;

    FBPayCardUIConfig *configuration = [FBPayCardUIConfig new];
    configuration.colors = colors;
    return configuration;
}

- (void)captureCard {
    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPayCaptureCardEntryFromViewController:self configuration:[self demoCardEntryConfiguration] block:^(FBPayCard * _Nullable card, NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            if (!FBDemoPaySignedIn) return;
            if (error || !card.maskedPan.length) {
                NSLog(@"[FBPay] add card stopped: %@", error.localizedDescription ?: @"no card returned");
                [weakSelf failCapture:error];
                return;
            }
            weakSelf.pendingCard = card;
            [weakSelf showState:FBDemoPayAddStateWorking];
            NSString *scheme = card.scheme.length ? card.scheme : (card.bankType == FB_PAYBANKTYPE_VISA ? @"VTS" : @"MDES");
            [FBPayCommand.sharedInstance fbPayPrepareCardTermsWithScheme:scheme block:^(NSString * _Nullable terms, NSError * _Nullable termsError) {
                GCD_MAIN_QUEUE(^{
                    if (!FBDemoPaySignedIn) return;
                    if (termsError) {
                        [weakSelf failCapture:termsError];
                        return;
                    }
                    if (terms.length) {
                        [weakSelf presentTerms:terms];
                        return;
                    }
                    [weakSelf continueAfterTerms];
                });
            }];
        });
    }];
}

- (void)failCapture:(NSError *)error {
    if (self.addClosed) return;
    self.addClosed = YES;
    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPayStopAddCardCancelled:NO block:^(NSError * _Nullable failError) {
        GCD_MAIN_QUEUE(^{
            NSString *text = error.localizedDescription.length ? error.localizedDescription : failError.localizedDescription;
            weakSelf.failMessage = text;
            if (text.length) [NSObject showHUDText:text];
            [weakSelf showState:FBDemoPayAddStateFailed];
        });
    }];
}

- (void)cancelCapture {
    if (self.addClosed) return;
    self.addClosed = YES;
    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPayStopAddCardCancelled:YES block:^(NSError * _Nullable cancelError) {
        GCD_MAIN_QUEUE(^{
            if (cancelError) [NSObject showHUDText:cancelError.localizedDescription];
            [weakSelf returnToWallet];
        });
    }];
}

- (void)finishWithCard:(FBPayCard *)card {
    NSMutableArray<FBPayCard *> *next = NSMutableArray.array;
    for (FBPayCard *item in self.cards) {
        // 继续验证的卡原来就在列表里，用验证后的替换，不重复加入。
        if (self.resumeCard && FBDemoPaySameCard(item, card)) continue;
        [next addObject:item];
    }
    // 默认卡由 App 决定：没有其他可用的卡时，把这张设为默认。
    BOOL hasUsable = NO;
    for (FBPayCard *item in next) {
        if (!FBDemoPayIsPending(item)) hasUsable = YES;
    }
    if (!hasUsable) card.isDefault = YES;
    [next addObject:card];
    FBDemoPayAssignSlots(next);
    WeakSelf(self);
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    [FBPayCommand.sharedInstance fbPayFinishAddCardWithCards:next block:^(NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            [NSObject dismiss];
            if (error) {
                [weakSelf failCapture:error];
                return;
            }
            weakSelf.addClosed = YES;
            [weakSelf showState:FBDemoPayAddStateSuccess];
        });
    }];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    if (!self.isMovingFromParentViewController || !self.addStarted || self.addClosed) return;
    if (self.state == FBDemoPayAddStateSuccess) return;
    self.addClosed = YES;
    if (self.state == FBDemoPayAddStateTerms || self.state == FBDemoPayAddStateMethod || self.waitingForUser) {
        [FBPayCommand.sharedInstance fbPayStopAddCardCancelled:YES block:^(NSError * _Nullable error) {}];
    } else {
        [FBPayCommand.sharedInstance fbPayStopAddCardCancelled:NO block:^(NSError * _Nullable error) {}];
    }
}

- (void)returnToWallet {
    for (UIViewController *controller in self.navigationController.viewControllers) {
        if ([controller isKindOfClass:FBDevicePayViewController.class]) {
            [self.navigationController popToViewController:controller animated:YES];
            return;
        }
    }
    [self.navigationController popViewControllerAnimated:YES];
}

@end
