//
//  FBDevicePayViewController.m
//  FissionBluetooth
//

#import "FBDevicePayViewController.h"
#import "FBDemoPaySupport.h"
#import "FBDemoPayListCell.h"
#import "FBDemoPayAddController.h"
#import "FBDemoPayDetailController.h"
#import "FBDemoPayLoginController.h"

@interface FBDevicePayViewController () <UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UILabel *emptyLabel;
@property (nonatomic, strong) NSMutableArray<FBPayCard *> *cards;
@property (nonatomic, strong) FBDemoPayLoginController *loginController;
@property (nonatomic, weak) FBDemoPayDetailController *detailController;
@property (nonatomic, strong) UIButton *addButton;
@property (nonatomic, strong) UIButton *unlinkButton;
@property (nonatomic, strong) UIButton *passwordButton;
@property (nonatomic, strong) UIButton *deletePasswordButton;
@property (nonatomic, strong) UIButton *clearCardsButton;
/// 已经问过是否转移的手表，停留在本页期间不重复问。
@property (nonatomic, copy) NSString *transferAskedName;
@property (nonatomic, weak) UIAlertController *transferAlert;
@end

@implementation FBDevicePayViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.title = LWLocalizbleString(@"Bank Cards");
    self.view.backgroundColor = COLOR_HEX(0xF4F6FA, 1);
    self.cards = NSMutableArray.array;

    UIButton *addButton = FBDemoPayActionButton(LWLocalizbleString(@"Add Bank Card"), self, @selector(openAdd));
    [self.view addSubview:addButton];
    [addButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.leading.mas_equalTo(48);
        make.trailing.mas_equalTo(-48);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-16);
        make.height.mas_equalTo(48);
    }];
    self.addButton = addButton;

    UIButton *unlinkButton = [UIButton buttonWithType:UIButtonTypeSystem];
    unlinkButton.titleLabel.font = FONT(15);
    [unlinkButton setTitle:LWLocalizbleString(@"Unlink Device") forState:UIControlStateNormal];
    [unlinkButton setTitleColor:BlueColor forState:UIControlStateNormal];
    [unlinkButton addTarget:self action:@selector(confirmUnlink) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:unlinkButton];
    [unlinkButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.bottom.equalTo(addButton.mas_top).offset(-8);
        make.height.mas_equalTo(36);
    }];
    self.unlinkButton = unlinkButton;

    UIButton *passwordButton = [UIButton buttonWithType:UIButtonTypeSystem];
    passwordButton.titleLabel.font = FONT(15);
    [passwordButton setTitle:LWLocalizbleString(@"Set Payment Password") forState:UIControlStateNormal];
    [passwordButton setTitleColor:BlueColor forState:UIControlStateNormal];
    [passwordButton addTarget:self action:@selector(askPassword) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:passwordButton];
    [passwordButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.bottom.equalTo(unlinkButton.mas_top).offset(-4);
        make.height.mas_equalTo(36);
    }];
    self.passwordButton = passwordButton;

    UIButton *deletePasswordButton = [UIButton buttonWithType:UIButtonTypeSystem];
    deletePasswordButton.titleLabel.font = FONT(15);
    [deletePasswordButton setTitle:LWLocalizbleString(@"Delete Payment Password") forState:UIControlStateNormal];
    [deletePasswordButton setTitleColor:BlueColor forState:UIControlStateNormal];
    [deletePasswordButton addTarget:self action:@selector(confirmDeletePassword) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:deletePasswordButton];
    [deletePasswordButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.bottom.equalTo(passwordButton.mas_top).offset(-4);
        make.height.mas_equalTo(36);
    }];
    self.deletePasswordButton = deletePasswordButton;

    UIButton *clearCardsButton = [UIButton buttonWithType:UIButtonTypeSystem];
    clearCardsButton.titleLabel.font = FONT(15);
    [clearCardsButton setTitle:LWLocalizbleString(@"Clear All Cards") forState:UIControlStateNormal];
    [clearCardsButton setTitleColor:BlueColor forState:UIControlStateNormal];
    [clearCardsButton addTarget:self action:@selector(confirmClearCards) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:clearCardsButton];
    [clearCardsButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.bottom.equalTo(deletePasswordButton.mas_top).offset(-4);
        make.height.mas_equalTo(36);
    }];
    self.clearCardsButton = clearCardsButton;

    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
    tableView.delegate = self;
    tableView.dataSource = self;
    tableView.backgroundColor = UIColor.clearColor;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.rowHeight = UITableViewAutomaticDimension;
    tableView.estimatedRowHeight = 108;
    [tableView registerClass:FBDemoPayListCell.class forCellReuseIdentifier:@"card"];
    [self.view addSubview:tableView];
    [tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.top.mas_equalTo(FBNavigationBarHeight);
        make.bottom.equalTo(self.clearCardsButton.mas_top).offset(-8);
    }];
    self.tableView = tableView;

    UILabel *emptyLabel = UILabel.new;
    emptyLabel.text = LWLocalizbleString(@"No Bank Cards Yet");
    emptyLabel.textColor = COLOR_HEX(0x8A93A6, 1);
    emptyLabel.font = FONT(16);
    emptyLabel.textAlignment = NSTextAlignmentCenter;
    emptyLabel.numberOfLines = 0;
    [self.view addSubview:emptyLabel];
    [emptyLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(tableView);
        make.left.equalTo(self.view).offset(32);
        make.right.equalTo(self.view).offset(-32);
    }];
    self.emptyLabel = emptyLabel;
    [self refreshEmpty];

    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPayOnCardsChanged:^(NSArray<FBPayCard *> * _Nullable cards, NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            if (error.code == FBPayDeviceLinkedToOtherUserCode) {
                // 手表在别的账号下，当前账号在这只表上没有卡。添卡时会询问是否转移。
                weakSelf.emptyLabel.text = LWLocalizbleString(@"This watch is linked to another payment account. Tap Add Bank Card to move it to this account.");
                [weakSelf replaceCards:@[]];
                return;
            }
            if (error) [NSObject showHUDText:error.localizedDescription];
            if (!error && cards) {
                weakSelf.emptyLabel.text = LWLocalizbleString(@"No Bank Cards Yet");
                NSString *deviceName = [FBBluetoothManager.sharedInstance getConnectedPeripheral].name;
                NSArray<FBPayCard *> *cached = FBDemoPayStoredCards(deviceName);
                if (!cached.count) cached = weakSelf.cards;
                [weakSelf replaceCards:FBDemoPayMergeDisplay(cards, cached)];
                [weakSelf.detailController updateCards:[weakSelf.cards copy]];
            }
        });
    }];
    [FBPayCommand.sharedInstance fbPayOnWatchOperation:^(FB_PAYWATCHOPERATION operation, BOOL finished, NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            if (!finished) {
                [NSObject showLoading:LWLocalizbleString(@"Loading...")];
                return;
            }
            [NSObject dismiss];
            if (error) [NSObject showHUDText:error.localizedDescription];
        });
    }];
    [FBPayCommand.sharedInstance fbPayOnWatchAddCard:^{
        GCD_MAIN_QUEUE(^{
            // 转移询问还开着就先收起，添卡流程里会再问一次。
            [weakSelf.transferAlert dismissViewControllerAnimated:NO completion:nil];
            // 现在不能添卡，先告诉手表结束等待，再给出提示。
            if (![FBPayCommand fbPayHasWalletSession] || weakSelf.cards.count >= 6) {
                [FBPayCommand.sharedInstance fbPayStopAddCardCancelled:NO block:^(NSError * _Nullable error) {}];
            }
            [weakSelf openAdd];
        });
    }];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(paySignedOut) name:FBDemoPaySignedOutNotification object:nil];
    [self refreshLoginGate];
}

/// 被强制退出时收起弹出的界面，回到本页显示登录。
- (void)paySignedOut {
    [NSObject dismiss];
    UINavigationController *navigation = self.navigationController;
    if (navigation.presentedViewController) [navigation dismissViewControllerAnimated:NO completion:nil];
    if (navigation.topViewController != self && [navigation.viewControllers containsObject:self]) {
        [navigation popToViewController:self animated:NO];
    }
    [self refreshLoginGate];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self refreshLoginGate];
    [self refreshCardsIfNeeded];
}

- (void)refreshLoginGate {
    BOOL signedIn = [FBPayCommand fbPayHasWalletSession];
    FBDemoPaySignedIn = signedIn;
    self.addButton.hidden = !signedIn;
    self.unlinkButton.hidden = !signedIn;
    self.passwordButton.hidden = !signedIn;
    self.deletePasswordButton.hidden = !signedIn;
    self.clearCardsButton.hidden = !signedIn;
    self.tableView.hidden = !signedIn;
    self.emptyLabel.hidden = !signedIn || self.cards.count > 0;
    if (signedIn) {
        NSString *deviceName = [FBBluetoothManager.sharedInstance getConnectedPeripheral].name;
        NSArray<FBPayCard *> *cached = FBDemoPayStoredCards(deviceName);
        NSArray<FBPayCard *> *local = [FBPayCommand fbPayLocalCards];
        if (local.count) [self replaceCards:FBDemoPayMergeDisplay(local, cached)];
        else if (deviceName.length && !self.cards.count) [self replaceCards:@[]];
        self.title = LWLocalizbleString(@"Bank Cards");
        self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:LWLocalizbleString(@"Sign Out") style:UIBarButtonItemStylePlain target:self action:@selector(logoutTapped)];
        [self.loginController.view removeFromSuperview];
        [self.loginController removeFromParentViewController];
        self.loginController = nil;
        return;
    }
    self.title = LWLocalizbleString(@"Set Up Payment");
    self.navigationItem.rightBarButtonItem = nil;
    if (self.loginController) return;
    FBDemoPayLoginController *login = [FBDemoPayLoginController new];
    WeakSelf(self);
    login.signedIn = ^{
        [weakSelf refreshLoginGate];
        [weakSelf refreshCardsIfNeeded];
    };
    [self addChildViewController:login];
    login.view.frame = self.view.bounds;
    login.view.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.view addSubview:login.view];
    [login didMoveToParentViewController:self];
    self.loginController = login;
}

- (void)logoutTapped {
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPayLogoutWithBlock:^(NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            [NSObject dismiss];
            if (error) {
                [NSObject showHUDText:error.localizedDescription];
                return;
            }
            FBDemoPaySignedIn = NO;
            FBDemoPayClearPushTopics();
            [weakSelf refreshLoginGate];
            [NSObject showHUDText:LWLocalizbleString(@"Signed out")];
        });
    }];
}

- (void)dealloc {
    [NSNotificationCenter.defaultCenter removeObserver:self];
    [FBPayCommand.sharedInstance fbPayOnCardsChanged:nil];
    [FBPayCommand.sharedInstance fbPayOnWatchAddCard:nil];
    [FBPayCommand.sharedInstance fbPayOnWatchOperation:nil];
}

- (void)refreshCardsIfNeeded {
    if (![FBPayCommand fbPayHasWalletSession]) return;
    if (![FBBluetoothManager.sharedInstance IsTheDeviceConnected]) return;
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    // 错误由 fbPayOnCardsChanged 提示，在这个回调之后到达，不会被 dismiss 关掉。
    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPayRefreshCardsWithBlock:^(NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            [NSObject dismiss];
            if (error.code == FBPayDeviceLinkedToOtherUserCode) [weakSelf askTransferIfNeeded];
            // 登录时可能还没有钱包实例号，刷新后再补一次。
            FBDemoPaySyncPushTopics(NO);
        });
    }];
}

/// 获取列表时第一次注册这只手表，和英飞凌一样在注册被拒时询问。取消后可在添卡时再转移。
- (void)askTransferIfNeeded {
    NSString *name = [FBBluetoothManager.sharedInstance getConnectedPeripheral].name;
    if (!name.length || [name isEqualToString:self.transferAskedName]) return;
    if (self.navigationController.topViewController != self || self.presentedViewController) return;
    self.transferAskedName = name;
    WeakSelf(self);
    self.transferAlert = FBDemoPayAskTransfer(self, ^(BOOL confirmed) {
        if (!confirmed) return;
        // 弹窗期间换了手表，不能转移另一只。
        if (![[FBBluetoothManager.sharedInstance getConnectedPeripheral].name isEqualToString:name]) return;
        [NSObject showLoading:LWLocalizbleString(@"Loading...")];
        [FBPayCommand.sharedInstance fbPayTransferDeviceWithBlock:^(NSError * _Nullable error) {
            GCD_MAIN_QUEUE(^{
                [NSObject dismiss];
                if (error) {
                    [NSObject showHUDText:error.localizedDescription];
                    return;
                }
                [weakSelf refreshCardsIfNeeded];
            });
        }];
    });
}

- (void)replaceCards:(NSArray<FBPayCard *> *)cards {
    self.cards = [cards mutableCopy] ?: NSMutableArray.array;
    NSString *deviceName = [FBBluetoothManager.sharedInstance getConnectedPeripheral].name;
    FBDemoPaySaveCards(self.cards, deviceName);
    [self refreshEmpty];
}

- (void)refreshEmpty {
    self.emptyLabel.hidden = ![FBPayCommand fbPayHasWalletSession] || self.cards.count > 0;
    [self.tableView reloadData];
}

- (void)openAdd {
    if (![FBPayCommand fbPayHasWalletSession]) {
        [self refreshLoginGate];
        return;
    }
    if (self.cards.count >= 6) {
        [UIAlertObject presentAlertTitle:LWLocalizbleString(@"Prompt") message:LWLocalizbleString(@"Card limit reached. Delete one and try again.") cancel:nil sure:LWLocalizbleString(@"Done") block:^(AlertClickType clickType) {}];
        return;
    }
    if (![self checkWatchConnected]) return;
    for (UIViewController *controller in self.navigationController.viewControllers) {
        if ([controller isKindOfClass:FBDemoPayAddController.class]) return;
    }
    FBDemoPayAddController *add = [[FBDemoPayAddController alloc] initWithCards:self.cards];
    [self.navigationController pushViewController:add animated:YES];
}

- (BOOL)checkWatchConnected {
    if ([FBBluetoothManager.sharedInstance IsTheDeviceConnected]) return YES;
    [UIAlertObject presentAlertTitle:LWLocalizbleString(@"Prompt") message:LWLocalizbleString(@"Connect the watch before adding a card.") cancel:LWLocalizbleString(@"Cancel") sure:LWLocalizbleString(@"Connect") block:^(AlertClickType clickType) {
        if (clickType != AlertClickType_Sure) return;
        [FBBluetoothManager.sharedInstance tryLastConnection];
        [NSObject showHUDText:LWLocalizbleString(@"Connecting")];
    }];
    return NO;
}

- (void)openPendingCard:(FBPayCard *)card {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:card.maskedPan message:LWLocalizbleString(@"This card has not been verified yet.") preferredStyle:UIAlertControllerStyleAlert];
    WeakSelf(self);
    [alert addAction:[UIAlertAction actionWithTitle:LWLocalizbleString(@"Continue Verification") style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        [weakSelf continuePendingCard:card];
    }]];
    [alert addAction:[UIAlertAction actionWithTitle:LWLocalizbleString(@"Manage Card") style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        [weakSelf openDetail:card];
    }]];
    [alert addAction:[UIAlertAction actionWithTitle:LWLocalizbleString(@"Cancel") style:UIAlertActionStyleCancel handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)continuePendingCard:(FBPayCard *)card {
    if (![self checkWatchConnected]) return;
    NSInteger usable = 0;
    for (FBPayCard *item in self.cards) {
        if (!FBDemoPayIsPending(item)) usable++;
    }
    if (usable >= 6) {
        [UIAlertObject presentAlertTitle:LWLocalizbleString(@"Prompt") message:LWLocalizbleString(@"Card limit reached. Delete one and try again.") cancel:nil sure:LWLocalizbleString(@"Done") block:^(AlertClickType clickType) {}];
        return;
    }
    if (self.navigationController.topViewController != self) return;
    FBDemoPayAddController *add = [[FBDemoPayAddController alloc] initWithPendingCard:card cards:self.cards];
    [self.navigationController pushViewController:add animated:YES];
}

- (void)openDetail:(FBPayCard *)card {
    FBDemoPayDetailController *detail = [[FBDemoPayDetailController alloc] initWithCard:card cards:self.cards];
    self.detailController = detail;
    [self.navigationController pushViewController:detail animated:YES];
}

- (void)confirmUnlink {
    WeakSelf(self);
    [UIAlertObject presentAlertTitle:LWLocalizbleString(@"Prompt") message:LWLocalizbleString(@"Unlink this watch? Adding a card again will link it.") cancel:LWLocalizbleString(@"Cancel") sure:LWLocalizbleString(@"Unlink Device") block:^(AlertClickType clickType) {
        if (clickType == AlertClickType_Sure) [weakSelf unlinkDevice];
    }];
}

- (void)unlinkDevice {
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPayUnlinkDeviceWithBlock:^(NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            [NSObject dismiss];
            if (error) {
                [NSObject showHUDText:error.localizedDescription];
                return;
            }
            [weakSelf replaceCards:@[]];
            [NSObject showHUDText:LWLocalizbleString(@"Device unlinked")];
        });
    }];
}

- (void)confirmClearCards {
    if (![FBPayCommand fbPayHasWalletSession]) {
        [self refreshLoginGate];
        return;
    }
    WeakSelf(self);
    [UIAlertObject presentAlertTitle:LWLocalizbleString(@"Prompt") message:LWLocalizbleString(@"Clear all bank cards on this watch?") cancel:LWLocalizbleString(@"Cancel") sure:LWLocalizbleString(@"Clear All Cards") block:^(AlertClickType clickType) {
        if (clickType == AlertClickType_Sure) [weakSelf clearCards];
    }];
}

- (void)clearCards {
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPayClearCardsWithBlock:^(NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            [NSObject dismiss];
            if (error) {
                [NSObject showHUDText:error.localizedDescription];
                return;
            }
            [weakSelf replaceCards:@[]];
            [NSObject showHUDText:LWLocalizbleString(@"All cards cleared")];
        });
    }];
}

- (void)confirmDeletePassword {
    if (![FBPayCommand fbPayHasWalletSession]) {
        [self refreshLoginGate];
        return;
    }
    WeakSelf(self);
    [UIAlertObject presentAlertTitle:LWLocalizbleString(@"Prompt") message:LWLocalizbleString(@"Delete the payment password on this watch?") cancel:LWLocalizbleString(@"Cancel") sure:LWLocalizbleString(@"Delete Payment Password") block:^(AlertClickType clickType) {
        if (clickType == AlertClickType_Sure) [weakSelf deletePassword];
    }];
}

- (void)deletePassword {
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    [FBPayCommand.sharedInstance fbPayDeletePinWithBlock:^(NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            [NSObject dismiss];
            [NSObject showHUDText:error.localizedDescription ?: LWLocalizbleString(@"Password deleted")];
        });
    }];
}

- (void)askPassword {
    if (![FBPayCommand fbPayHasWalletSession]) {
        [self refreshLoginGate];
        return;
    }
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:LWLocalizbleString(@"Set Payment Password") message:LWLocalizbleString(@"Enter a 4-digit password. Do not use four identical digits, or four strictly increasing or decreasing digits. The watch will save it.") preferredStyle:UIAlertControllerStyleAlert];
    [alert addTextFieldWithConfigurationHandler:^(UITextField * _Nonnull textField) {
        textField.keyboardType = UIKeyboardTypeNumberPad;
        textField.placeholder = LWLocalizbleString(@"Enter a 4-digit password");
    }];
    [alert addAction:[UIAlertAction actionWithTitle:LWLocalizbleString(@"Cancel") style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:LWLocalizbleString(@"Save") style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        NSString *pin = alert.textFields.firstObject.text ?: @"";
        if (pin.length != 4) {
            [NSObject showHUDText:LWLocalizbleString(@"Enter a 4-digit password")];
            return;
        }
        [NSObject showLoading:LWLocalizbleString(@"Loading...")];
        [FBPayCommand.sharedInstance fbPayNotifyPin:pin block:^(NSError * _Nullable error) {
            GCD_MAIN_QUEUE(^{
                [NSObject dismiss];
                [NSObject showHUDText:error.localizedDescription ?: LWLocalizbleString(@"Password saved")];
            });
        }];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView { return self.cards.count; }
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section { return 1; }
- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section { return 8; }
- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section { return 8; }
- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section { return UIView.new; }
- (UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section { return UIView.new; }

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    FBDemoPayListCell *cell = [tableView dequeueReusableCellWithIdentifier:@"card" forIndexPath:indexPath];
    [cell applyCard:self.cards[indexPath.section]];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    FBPayCard *card = self.cards[indexPath.section];
    if (FBDemoPayNeedsVerification(card)) {
        [self openPendingCard:card];
    } else {
        [self openDetail:card];
    }
}

@end
