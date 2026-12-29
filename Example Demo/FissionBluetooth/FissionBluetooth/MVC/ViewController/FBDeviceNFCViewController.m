//
//  FBDeviceNFCViewController.m
//  FissionBluetooth
//

#import "FBDeviceNFCViewController.h"

typedef NS_ENUM(NSInteger, FBDemoNFCAddKind) {
    FBDemoNFCAddKindSimulate = 0,
    FBDemoNFCAddKindBlank = 1,
};

typedef NS_ENUM(NSInteger, FBDemoNFCAddState) {
    FBDemoNFCAddStateReady = 0,
    FBDemoNFCAddStateReading,
    FBDemoNFCAddStateFailed,
    FBDemoNFCAddStateSuccess,
};

static UIColor *FBDemoNFCColor(NSInteger index) {
    NSArray<UIColor *> *colors = @[
        COLOR_HEX(0x2F6BFF, 1),
        COLOR_HEX(0x1AA6A6, 1),
        COLOR_HEX(0xF08A24, 1),
        COLOR_HEX(0x7A4DDB, 1),
        COLOR_HEX(0x2E9B57, 1),
        COLOR_HEX(0x243044, 1),
    ];
    if (index < 0) index = 0;
    return colors[index % colors.count];
}

static UIButton *FBDemoNFCActionButton(NSString *title, id target, SEL action) {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    button.backgroundColor = BlueColor;
    button.layer.cornerRadius = 24;
    button.titleLabel.font = FONTBOLD(16);
    [button setTitle:title forState:UIControlStateNormal];
    [button setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    [button addTarget:target action:action forControlEvents:UIControlEventTouchUpInside];
    return button;
}

@interface FBDemoNFCItem : NSObject
@property (nonatomic, strong) FBNFCCardModel *card;
@property (nonatomic, assign) BOOL inUse;
@end

@implementation FBDemoNFCItem
@end

@interface FBDemoNFCListCell : UITableViewCell
- (void)applyItem:(FBDemoNFCItem *)item;
@end

@interface FBDemoNFCChoiceCell : UITableViewCell
- (void)applyTitle:(NSString *)title detail:(NSString *)detail symbol:(NSString *)symbol;
@end

@interface FBDemoNFCAddListController : LWBaseViewController
@end

@interface FBDemoNFCAddController : LWBaseViewController
- (instancetype)initWithKind:(FBDemoNFCAddKind)kind;
@end

@interface FBDemoNFCDetailController : LWBaseViewController
- (instancetype)initWithItem:(FBDemoNFCItem *)item;
@end

#pragma mark - 卡包

@interface FBDeviceNFCViewController () <UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UILabel *emptyLabel;
@property (nonatomic, copy) NSArray<FBDemoNFCItem *> *items;
@end

@implementation FBDeviceNFCViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = LWLocalizbleString(@"Card Wallet");
    self.view.backgroundColor = COLOR_HEX(0xF4F6FA, 1);
    self.items = @[];

    UIButton *addButton = FBDemoNFCActionButton(LWLocalizbleString(@"Add Card"), self, @selector(openAddList));
    [self.view addSubview:addButton];
    [addButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.leading.mas_equalTo(48);
        make.trailing.mas_equalTo(-48);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-16);
        make.height.mas_equalTo(48);
    }];

    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
    tableView.delegate = self;
    tableView.dataSource = self;
    tableView.backgroundColor = UIColor.clearColor;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.rowHeight = UITableViewAutomaticDimension;
    tableView.estimatedRowHeight = 108;
    [tableView registerClass:FBDemoNFCListCell.class forCellReuseIdentifier:@"card"];
    [self.view addSubview:tableView];
    [tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.top.mas_equalTo(FBNavigationBarHeight);
        make.bottom.equalTo(addButton.mas_top).offset(-12);
    }];
    self.tableView = tableView;

    UILabel *emptyLabel = UILabel.new;
    emptyLabel.text = LWLocalizbleString(@"No Cards Yet");
    emptyLabel.textColor = COLOR_HEX(0x8A93A6, 1);
    emptyLabel.font = FONT(16);
    emptyLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:emptyLabel];
    [emptyLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(tableView);
    }];
    self.emptyLabel = emptyLabel;
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [self reloadCards];
}

- (void)openAddList {
    [self.navigationController pushViewController:FBDemoNFCAddListController.new animated:YES];
}

- (void)reloadCards {
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    WeakSelf(self);
    [FBBgCommand.sharedInstance fbGetAllNFCCardsWithBlock:^(FB_RET_CMD status, float progress, NSArray<FBNFCCardModel *> * _Nullable responseObject, NSError * _Nullable error) {
        if (!(error || status == FB_DATATRANSMISSIONDONE)) return;
        GCD_MAIN_QUEUE(^{
            if (error) {
                [NSObject dismiss];
                [NSObject showHUDText:error.localizedDescription];
                weakSelf.items = @[];
                [weakSelf refreshEmpty];
                return;
            }
            [weakSelf markInUse:responseObject ?: @[]];
        });
    }];
}

- (void)markInUse:(NSArray<FBNFCCardModel *> *)cards {
    WeakSelf(self);
    [FBBgCommand.sharedInstance fbGetNFCActivatedCardWithBlock:^(FB_RET_CMD status, float progress, FBNFCCardModel * _Nullable responseObject, NSError * _Nullable error) {
        if (!(error || status == FB_DATATRANSMISSIONDONE)) return;
        GCD_MAIN_QUEUE(^{
            [NSObject dismiss];
            if (error) [NSObject showHUDText:error.localizedDescription];
            NSMutableArray<FBDemoNFCItem *> *items = NSMutableArray.array;
            for (FBNFCCardModel *card in cards) {
                FBDemoNFCItem *item = FBDemoNFCItem.new;
                item.card = card;
                item.inUse = responseObject.uid.length && [responseObject.uid isEqualToString:card.uid];
                [items addObject:item];
            }
            weakSelf.items = items;
            [weakSelf refreshEmpty];
        });
    }];
}

- (void)refreshEmpty {
    self.emptyLabel.hidden = self.items.count > 0;
    [self.tableView reloadData];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.items.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 1;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 8;
}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    return 8;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    return UIView.new;
}

- (UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section {
    return UIView.new;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    FBDemoNFCListCell *cell = [tableView dequeueReusableCellWithIdentifier:@"card" forIndexPath:indexPath];
    [cell applyItem:self.items[indexPath.section]];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    FBDemoNFCDetailController *detail = [[FBDemoNFCDetailController alloc] initWithItem:self.items[indexPath.section]];
    [self.navigationController pushViewController:detail animated:YES];
}

@end

@implementation FBDemoNFCListCell {
    UIView *_cardView;
    UILabel *_nameLabel;
    UILabel *_kindLabel;
    UILabel *_badgeLabel;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.backgroundColor = UIColor.clearColor;
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        _cardView = UIView.new;
        _cardView.layer.cornerRadius = 16;
        [self.contentView addSubview:_cardView];
        [_cardView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.contentView).insets(UIEdgeInsetsMake(0, 16, 0, 16));
            make.height.mas_equalTo(96);
        }];
        _nameLabel = UILabel.new;
        _nameLabel.font = FONTBOLD(18);
        _nameLabel.textColor = UIColor.whiteColor;
        _kindLabel = UILabel.new;
        _kindLabel.font = FONT(13);
        _kindLabel.textColor = [UIColor.whiteColor colorWithAlphaComponent:0.85];
        _kindLabel.text = LWLocalizbleString(@"Access Card");
        _badgeLabel = UILabel.new;
        _badgeLabel.font = FONT(12);
        _badgeLabel.textColor = UIColor.whiteColor;
        _badgeLabel.text = LWLocalizbleString(@"In Use");
        _badgeLabel.backgroundColor = [UIColor.whiteColor colorWithAlphaComponent:0.22];
        _badgeLabel.layer.cornerRadius = 10;
        _badgeLabel.clipsToBounds = YES;
        _badgeLabel.textAlignment = NSTextAlignmentCenter;
        [_cardView addSubview:_nameLabel];
        [_cardView addSubview:_kindLabel];
        [_cardView addSubview:_badgeLabel];
        [_nameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(18);
            make.right.mas_equalTo(-90);
            make.top.mas_equalTo(22);
        }];
        [_kindLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(_nameLabel);
            make.top.equalTo(_nameLabel.mas_bottom).offset(8);
        }];
        [_badgeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-14);
            make.centerY.equalTo(_cardView);
            make.width.mas_equalTo(64);
            make.height.mas_equalTo(24);
        }];
    }
    return self;
}

- (void)applyItem:(FBDemoNFCItem *)item {
    _cardView.backgroundColor = FBDemoNFCColor(item.card.bgImgId);
    _nameLabel.text = item.card.name.length ? item.card.name : LWLocalizbleString(@"Access Card");
    _badgeLabel.hidden = !item.inUse;
}

@end

#pragma mark - 选择添加方式

@implementation FBDemoNFCAddListController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = LWLocalizbleString(@"Add Card");
    self.view.backgroundColor = COLOR_HEX(0xF4F6FA, 1);

    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
    tableView.delegate = (id<UITableViewDelegate>)self;
    tableView.dataSource = (id<UITableViewDataSource>)self;
    tableView.backgroundColor = UIColor.clearColor;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.rowHeight = UITableViewAutomaticDimension;
    tableView.estimatedRowHeight = 88;
    [tableView registerClass:FBDemoNFCChoiceCell.class forCellReuseIdentifier:@"choice"];
    [self.view addSubview:tableView];
    [tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.view);
        make.top.mas_equalTo(FBNavigationBarHeight);
    }];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView { return 2; }
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section { return 1; }
- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section { return 8; }
- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section { return 8; }
- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section { return UIView.new; }
- (UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section { return UIView.new; }

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    FBDemoNFCChoiceCell *cell = [tableView dequeueReusableCellWithIdentifier:@"choice" forIndexPath:indexPath];
    if (indexPath.section == FBDemoNFCAddKindSimulate) {
        [cell applyTitle:LWLocalizbleString(@"Simulate Access Card") detail:LWLocalizbleString(@"Copy a physical access card onto the watch") symbol:@"wave.3.right"];
    } else {
        [cell applyTitle:LWLocalizbleString(@"Add Blank Card") detail:LWLocalizbleString(@"Activate it at the property office") symbol:@"rectangle.dashed"];
    }
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    FBDemoNFCAddController *add = [[FBDemoNFCAddController alloc] initWithKind:(FBDemoNFCAddKind)indexPath.section];
    [self.navigationController pushViewController:add animated:YES];
}

@end

@implementation FBDemoNFCChoiceCell {
    UIImageView *_iconView;
    UILabel *_titleLabel;
    UILabel *_detailLabel;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.backgroundColor = UIColor.clearColor;
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        UIView *card = UIView.new;
        card.backgroundColor = UIColor.whiteColor;
        card.layer.cornerRadius = 16;
        [self.contentView addSubview:card];
        [card mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.contentView).insets(UIEdgeInsetsMake(0, 16, 0, 16));
        }];
        _iconView = UIImageView.new;
        _iconView.tintColor = BlueColor;
        _iconView.contentMode = UIViewContentModeScaleAspectFit;
        _titleLabel = UILabel.new;
        _titleLabel.font = FONTBOLD(17);
        _titleLabel.textColor = COLOR_HEX(0x1C2430, 1);
        _detailLabel = UILabel.new;
        _detailLabel.font = FONT(13);
        _detailLabel.textColor = COLOR_HEX(0x8A93A6, 1);
        _detailLabel.numberOfLines = 0;
        [card addSubview:_iconView];
        [card addSubview:_titleLabel];
        [card addSubview:_detailLabel];
        [_iconView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(16);
            make.centerY.equalTo(card);
            make.width.height.mas_equalTo(36);
        }];
        [_titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(_iconView.mas_right).offset(14);
            make.right.mas_equalTo(-16);
            make.top.mas_equalTo(18);
        }];
        [_detailLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(_titleLabel);
            make.top.equalTo(_titleLabel.mas_bottom).offset(6);
            make.bottom.mas_equalTo(-18);
        }];
    }
    return self;
}

- (void)applyTitle:(NSString *)title detail:(NSString *)detail symbol:(NSString *)symbol {
    _titleLabel.text = title;
    _detailLabel.text = detail;
    _iconView.image = [UIImage systemImageNamed:symbol];
}

@end

#pragma mark - 添加过程

@interface FBDemoNFCAddController ()
@property (nonatomic, assign) FBDemoNFCAddKind kind;
@property (nonatomic, assign) FBDemoNFCAddState state;
@property (nonatomic, strong) UIImageView *iconView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *detailLabel;
@property (nonatomic, strong) UIButton *actionButton;
@end

@implementation FBDemoNFCAddController

- (instancetype)initWithKind:(FBDemoNFCAddKind)kind {
    if (self = [super init]) {
        _kind = kind;
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = LWLocalizbleString(@"Add Card");
    self.view.backgroundColor = COLOR_HEX(0xF4F6FA, 1);

    self.actionButton = FBDemoNFCActionButton(LWLocalizbleString(@"Retry"), self, @selector(actionTapped));
    self.actionButton.hidden = YES;
    [self.view addSubview:self.actionButton];
    [self.actionButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.leading.mas_equalTo(48);
        make.trailing.mas_equalTo(-48);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-16);
        make.height.mas_equalTo(48);
    }];

    self.iconView = UIImageView.new;
    self.iconView.tintColor = BlueColor;
    self.iconView.contentMode = UIViewContentModeScaleAspectFit;
    self.titleLabel = UILabel.new;
    self.titleLabel.font = FONTBOLD(22);
    self.titleLabel.textColor = COLOR_HEX(0x1C2430, 1);
    self.titleLabel.textAlignment = NSTextAlignmentCenter;
    self.titleLabel.numberOfLines = 0;
    self.detailLabel = UILabel.new;
    self.detailLabel.font = FONT(15);
    self.detailLabel.textColor = COLOR_HEX(0x8A93A6, 1);
    self.detailLabel.textAlignment = NSTextAlignmentCenter;
    self.detailLabel.numberOfLines = 0;
    [self.view addSubview:self.iconView];
    [self.view addSubview:self.titleLabel];
    [self.view addSubview:self.detailLabel];
    [self.iconView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.top.mas_equalTo(FBNavigationBarHeight + 72);
        make.width.height.mas_equalTo(72);
    }];
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(32);
        make.right.mas_equalTo(-32);
        make.top.equalTo(self.iconView.mas_bottom).offset(28);
    }];
    [self.detailLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.titleLabel);
        make.top.equalTo(self.titleLabel.mas_bottom).offset(12);
    }];

    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(functionChanged:) name:FISSION_SDK_FUNCTIONSTATUSCHANGE object:nil];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(connectionChanged:) name:FISSION_SDK_CONNECTBINGSTATE object:nil];
    [self start];
}

- (void)dealloc {
    [NSNotificationCenter.defaultCenter removeObserver:self];
}

- (void)start {
    if (self.kind == FBDemoNFCAddKindBlank) {
        [self showState:FBDemoNFCAddStateReady];
        [self createBlankCard];
    } else {
        [self enterReader];
    }
}

- (void)actionTapped {
    if (self.state == FBDemoNFCAddStateSuccess) {
        [self returnToWallet];
    } else {
        [self start];
    }
}

- (void)showState:(FBDemoNFCAddState)state {
    self.state = state;
    NSString *symbol = @"wave.3.right";
    NSString *title = LWLocalizbleString(@"Hold the card against the watch");
    NSString *detail = LWLocalizbleString(@"Keep it still until reading finishes");
    BOOL showButton = NO;
    NSString *buttonTitle = LWLocalizbleString(@"Retry");
    self.iconView.tintColor = BlueColor;
    if (self.kind == FBDemoNFCAddKindBlank && state == FBDemoNFCAddStateReady) {
        symbol = @"rectangle.dashed";
        title = LWLocalizbleString(@"Creating a blank card");
        detail = LWLocalizbleString(@"Please wait");
    } else if (state == FBDemoNFCAddStateReading) {
        symbol = @"dot.radiowaves.left.and.right";
        title = LWLocalizbleString(@"Reading the card");
        detail = LWLocalizbleString(@"Do not move the card");
    } else if (state == FBDemoNFCAddStateFailed) {
        symbol = @"exclamationmark.circle";
        title = self.kind == FBDemoNFCAddKindBlank ? LWLocalizbleString(@"Could not add the card") : LWLocalizbleString(@"The card was not read");
        detail = self.kind == FBDemoNFCAddKindBlank ? @"" : LWLocalizbleString(@"Hold the card again and retry");
        showButton = YES;
        self.iconView.tintColor = COLOR_HEX(0xE25B5B, 1);
    } else if (state == FBDemoNFCAddStateSuccess) {
        symbol = @"checkmark.circle";
        title = self.kind == FBDemoNFCAddKindBlank ? LWLocalizbleString(@"Blank card added") : LWLocalizbleString(@"Card added to the watch");
        detail = self.kind == FBDemoNFCAddKindBlank ? LWLocalizbleString(@"Write the card at the property office before use") : @"";
        showButton = YES;
        buttonTitle = LWLocalizbleString(@"Done");
        self.iconView.tintColor = GreenColor;
    }
    UIImageSymbolConfiguration *config = [UIImageSymbolConfiguration configurationWithPointSize:64 weight:UIImageSymbolWeightRegular];
    self.iconView.image = [UIImage systemImageNamed:symbol withConfiguration:config];
    self.titleLabel.text = title;
    self.detailLabel.text = detail;
    self.actionButton.hidden = !showButton;
    [self.actionButton setTitle:buttonTitle forState:UIControlStateNormal];
}

- (void)enterReader {
    [self showState:FBDemoNFCAddStateReady];
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    WeakSelf(self);
    [FBBgCommand.sharedInstance fbSetNFCCardReaderModeWithBlock:^(NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            [NSObject dismiss];
            if (error) {
                [NSObject showHUDText:error.localizedDescription];
                [weakSelf showState:FBDemoNFCAddStateFailed];
            } else {
                [weakSelf showState:FBDemoNFCAddStateReady];
            }
        });
    }];
}

- (void)createBlankCard {
    FBNFCCardModel *card = FBNFCCardModel.new;
    card.type = FB_NFCTYPE_ACCESSCARD;
    card.uid = [NSString stringWithFormat:@"%lX", (long)NSDate.date.timeIntervalSince1970];
    card.atqa = 4;
    card.sak = 8;
    card.name = LWLocalizbleString(@"Blank Card");
    card.bgImgId = 0;
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    WeakSelf(self);
    [FBBgCommand.sharedInstance fbCreateNFCBlankCard:card withBlock:^(NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            [NSObject dismiss];
            if (error) {
                [NSObject showHUDText:error.localizedDescription];
                [weakSelf showState:FBDemoNFCAddStateFailed];
                if (error.code == FB_NFC_ERROR_07) {
                    [UIAlertObject presentAlertTitle:LWLocalizbleString(@"Prompt") message:LWLocalizbleString(@"Card limit reached. Delete one and try again.") cancel:nil sure:LWLocalizbleString(@"Done") block:^(AlertClickType clickType) {}];
                }
            } else {
                [weakSelf showState:FBDemoNFCAddStateSuccess];
            }
        });
    }];
}

- (void)functionChanged:(NSNotification *)note {
    if (![note.object isKindOfClass:FBWatchFunctionChangeNoticeModel.class]) return;
    EM_FUNC_SWITCH mode = ((FBWatchFunctionChangeNoticeModel *)note.object).functionMode;
    if (mode == FS_NFC_REQUEST_NOTIFY) {
        [self crackAndWriteKey];
    } else if (mode == FS_NFC_R_START_NOTIFY) {
        [self showState:FBDemoNFCAddStateReading];
    } else if (mode == FS_NFC_R_FAILURE_NOTIFY) {
        [self showState:FBDemoNFCAddStateFailed];
    } else if (mode == FS_NFC_R_SUCCESS_NOTIFY) {
        [self showState:FBDemoNFCAddStateSuccess];
    }
}

- (void)connectionChanged:(NSNotification *)note {
    if ([note.object integerValue] == CONNECTBINGSTATE_DISCONNECT && self.state != FBDemoNFCAddStateSuccess) {
        [self showState:FBDemoNFCAddStateFailed];
    }
}

- (void)crackAndWriteKey {
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    WeakSelf(self);
    [FBBgCommand.sharedInstance fbReadNFCBasicKeyDataWithBlock:^(FB_RET_CMD status, float progress, NSData * _Nullable responseObject, NSError * _Nullable error) {
        if (error) {
            GCD_MAIN_QUEUE(^{
                [NSObject dismiss];
                [NSObject showHUDText:error.localizedDescription];
                [weakSelf showState:FBDemoNFCAddStateFailed];
            });
        } else if (status == FB_DATATRANSMISSIONDONE) {
            [FBCustomDataTools nfcCrackingInputData:responseObject callback:^(NSData * _Nonnull outputData) {
                [FBBgCommand.sharedInstance fbSetNFCKeyData:outputData withBlock:^(NSError * _Nullable writeError) {
                    GCD_MAIN_QUEUE(^{
                        [NSObject dismiss];
                        if (writeError) {
                            [NSObject showHUDText:writeError.localizedDescription];
                            [weakSelf showState:FBDemoNFCAddStateFailed];
                        } else {
                            [weakSelf showState:FBDemoNFCAddStateSuccess];
                        }
                    });
                }];
            }];
        }
    }];
}

- (void)returnToWallet {
    for (UIViewController *controller in self.navigationController.viewControllers) {
        if ([controller isKindOfClass:FBDeviceNFCViewController.class]) {
            [self.navigationController popToViewController:controller animated:YES];
            return;
        }
    }
    [self.navigationController popViewControllerAnimated:YES];
}

@end

#pragma mark - 管理卡片

@interface FBDemoNFCDetailController ()
@property (nonatomic, strong) FBNFCCardModel *card;
@property (nonatomic, assign) BOOL wasInUse;
@property (nonatomic, assign) BOOL inUse;
@property (nonatomic, strong) UITextField *nameField;
@property (nonatomic, strong) UISwitch *useSwitch;
@property (nonatomic, strong) UIStackView *colorRow;
@end

@implementation FBDemoNFCDetailController

- (instancetype)initWithItem:(FBDemoNFCItem *)item {
    if (self = [super init]) {
        _card = item.card;
        _wasInUse = item.inUse;
        _inUse = item.inUse;
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = LWLocalizbleString(@"Manage Card");
    self.view.backgroundColor = COLOR_HEX(0xF4F6FA, 1);
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemTrash target:self action:@selector(confirmDelete)];

    UIButton *saveButton = FBDemoNFCActionButton(LWLocalizbleString(@"Save"), self, @selector(saveCard));
    [self.view addSubview:saveButton];
    [saveButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.leading.mas_equalTo(48);
        make.trailing.mas_equalTo(-48);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-16);
        make.height.mas_equalTo(48);
    }];

    UIScrollView *scrollView = UIScrollView.new;
    [self.view addSubview:scrollView];
    [scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.top.mas_equalTo(FBNavigationBarHeight);
        make.bottom.equalTo(saveButton.mas_top).offset(-12);
    }];
    UIStackView *stack = [[UIStackView alloc] init];
    stack.axis = UILayoutConstraintAxisVertical;
    stack.spacing = 16;
    [scrollView addSubview:stack];
    [stack mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(scrollView).insets(UIEdgeInsetsMake(20, 16, 20, 16));
        make.width.equalTo(scrollView).offset(-32);
    }];

    UIView *preview = UIView.new;
    preview.backgroundColor = FBDemoNFCColor(self.card.bgImgId);
    preview.layer.cornerRadius = 16;
    preview.tag = 700;
    [preview mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(96);
    }];
    [stack addArrangedSubview:preview];

    self.nameField = UITextField.new;
    self.nameField.backgroundColor = UIColor.whiteColor;
    self.nameField.layer.cornerRadius = 12;
    self.nameField.font = FONT(16);
    self.nameField.text = self.card.name;
    self.nameField.placeholder = LWLocalizbleString(@"Card Name");
    self.nameField.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 14, 44)];
    self.nameField.leftViewMode = UITextFieldViewModeAlways;
    self.nameField.clearButtonMode = UITextFieldViewModeWhileEditing;
    [self.nameField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(48);
    }];
    [stack addArrangedSubview:self.nameField];

    UILabel *colorTitle = UILabel.new;
    colorTitle.text = LWLocalizbleString(@"Card Color");
    colorTitle.font = FONT(14);
    colorTitle.textColor = COLOR_HEX(0x8A93A6, 1);
    [stack addArrangedSubview:colorTitle];

    self.colorRow = [[UIStackView alloc] init];
    self.colorRow.axis = UILayoutConstraintAxisHorizontal;
    self.colorRow.distribution = UIStackViewDistributionFillEqually;
    self.colorRow.spacing = 10;
    for (NSInteger index = 0; index < 6; index++) {
        UIButton *dot = [UIButton buttonWithType:UIButtonTypeCustom];
        dot.tag = index;
        dot.backgroundColor = FBDemoNFCColor(index);
        dot.layer.cornerRadius = 18;
        [dot addTarget:self action:@selector(selectColor:) forControlEvents:UIControlEventTouchUpInside];
        [dot mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(36);
        }];
        [self.colorRow addArrangedSubview:dot];
    }
    [stack addArrangedSubview:self.colorRow];
    [self refreshColorSelection];

    UIView *useRow = UIView.new;
    useRow.backgroundColor = UIColor.whiteColor;
    useRow.layer.cornerRadius = 12;
    UILabel *useLabel = UILabel.new;
    useLabel.text = LWLocalizbleString(@"Use This Card");
    useLabel.font = FONT(16);
    self.useSwitch = UISwitch.new;
    self.useSwitch.on = self.inUse;
    [self.useSwitch addTarget:self action:@selector(useChanged) forControlEvents:UIControlEventValueChanged];
    [useRow addSubview:useLabel];
    [useRow addSubview:self.useSwitch];
    [useLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(14);
        make.centerY.equalTo(useRow);
    }];
    [self.useSwitch mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-14);
        make.centerY.equalTo(useRow);
    }];
    [useRow mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(52);
    }];
    [stack addArrangedSubview:useRow];
}

- (void)selectColor:(UIButton *)button {
    self.card.bgImgId = button.tag;
    UIView *preview = [self.view viewWithTag:700];
    preview.backgroundColor = FBDemoNFCColor(self.card.bgImgId);
    [self refreshColorSelection];
}

- (void)refreshColorSelection {
    for (UIButton *dot in self.colorRow.arrangedSubviews) {
        BOOL selected = dot.tag == self.card.bgImgId;
        dot.layer.borderWidth = selected ? 3 : 0;
        dot.layer.borderColor = UIColor.whiteColor.CGColor;
        dot.transform = selected ? CGAffineTransformMakeScale(1.08, 1.08) : CGAffineTransformIdentity;
    }
}

- (void)useChanged {
    self.inUse = self.useSwitch.on;
}

- (void)saveCard {
    NSString *name = [self.nameField.text stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    if (!name.length) {
        [NSObject showHUDText:LWLocalizbleString(@"Enter a card name")];
        return;
    }
    self.card.name = name;
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    WeakSelf(self);
    [FBBgCommand.sharedInstance fbModifyNFCCard:self.card withBlock:^(NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            if (error) {
                [NSObject dismiss];
                [NSObject showHUDText:error.localizedDescription];
                return;
            }
            if (weakSelf.wasInUse == weakSelf.inUse) {
                [NSObject dismiss];
                [weakSelf.navigationController popViewControllerAnimated:YES];
                return;
            }
            [weakSelf updateUse];
        });
    }];
}

- (void)updateUse {
    WeakSelf(self);
    void (^done)(NSError *) = ^(NSError *error) {
        GCD_MAIN_QUEUE(^{
            [NSObject dismiss];
            if (error) {
                [NSObject showHUDText:error.localizedDescription];
            } else {
                [weakSelf.navigationController popViewControllerAnimated:YES];
            }
        });
    };
    if (self.inUse) {
        [FBBgCommand.sharedInstance fbActivateNFCCard:self.card.uid withBlock:done];
    } else {
        [FBBgCommand.sharedInstance fbDisableNFCCardWithBlock:done];
    }
}

- (void)confirmDelete {
    WeakSelf(self);
    [UIAlertObject presentAlertTitle:LWLocalizbleString(@"Prompt") message:LWLocalizbleString(@"Delete this card?") cancel:LWLocalizbleString(@"Cancel") sure:LWLocalizbleString(@"Delete") block:^(AlertClickType clickType) {
        if (clickType == AlertClickType_Sure) [weakSelf deleteCard];
    }];
}

- (void)deleteCard {
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    WeakSelf(self);
    [FBBgCommand.sharedInstance fbDeleteNFCCard:self.card.uid withBlock:^(NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            [NSObject dismiss];
            if (error) {
                [NSObject showHUDText:error.localizedDescription];
            } else {
                [weakSelf.navigationController popViewControllerAnimated:YES];
            }
        });
    }];
}

@end
