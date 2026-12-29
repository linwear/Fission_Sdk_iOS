//
//  FBDemoPayLoginController.m
//  FissionBluetooth
//

#import "FBDemoPayLoginController.h"
#import "FBDemoPaySupport.h"
#import <AuthenticationServices/AuthenticationServices.h>
#import <FirebaseMessaging/FirebaseMessaging.h>

@interface FBDemoPayLoginController () <ASAuthorizationControllerDelegate, ASAuthorizationControllerPresentationContextProviding>
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *detailLabel;
@property (nonatomic, strong) ASAuthorizationAppleIDButton *appleSignInButton;
@property (nonatomic, strong) UILabel *appleEmailWarningLabel;
@property (nonatomic, strong) ASAuthorizationController *appleAuthController;
@property (nonatomic, copy) NSString *appleEmail;
@end

@implementation FBDemoPayLoginController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = LWLocalizbleString(@"Set Up Payment");
    self.view.backgroundColor = COLOR_HEX(0xF4F6FA, 1);

    self.titleLabel = UILabel.new;
    self.titleLabel.font = FONTBOLD(22);
    self.titleLabel.textColor = COLOR_HEX(0x1C2430, 1);
    self.titleLabel.numberOfLines = 0;
    self.titleLabel.text = LWLocalizbleString(@"Set Up Payment");
    self.detailLabel = UILabel.new;
    self.detailLabel.font = FONT(15);
    self.detailLabel.textColor = COLOR_HEX(0x8A93A6, 1);
    self.detailLabel.numberOfLines = 0;
    self.detailLabel.text = LWLocalizbleString(@"Sign in before using payment on the watch");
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

    self.appleSignInButton = [ASAuthorizationAppleIDButton buttonWithType:ASAuthorizationAppleIDButtonTypeSignIn style:ASAuthorizationAppleIDButtonStyleBlack];
    self.appleSignInButton.cornerRadius = 12;
    [self.appleSignInButton addTarget:self action:@selector(appleSignIn) forControlEvents:UIControlEventTouchUpInside];
    self.appleEmailWarningLabel = UILabel.new;
    self.appleEmailWarningLabel.font = FONT(13);
    self.appleEmailWarningLabel.textColor = UIColorRed;
    self.appleEmailWarningLabel.numberOfLines = 0;
    self.appleEmailWarningLabel.text = LWLocalizbleString(@"Share your Apple ID email. Hiding it will make sign-in fail.");
    UIStackView *stack = [[UIStackView alloc] initWithArrangedSubviews:@[self.appleSignInButton, self.appleEmailWarningLabel]];
    stack.axis = UILayoutConstraintAxisVertical;
    stack.spacing = 12;
    [self.view addSubview:stack];
    [stack mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(16);
        make.right.mas_equalTo(-16);
        make.top.equalTo(self.detailLabel.mas_bottom).offset(24);
    }];
    [self.appleSignInButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(48);
    }];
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
                if (weakSelf.signedIn) weakSelf.signedIn();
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

@end
