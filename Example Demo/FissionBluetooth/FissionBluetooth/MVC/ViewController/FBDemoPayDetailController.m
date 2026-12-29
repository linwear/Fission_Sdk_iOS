//
//  FBDemoPayDetailController.m
//  FissionBluetooth
//

#import "FBDemoPayDetailController.h"
#import "FBDemoPaySupport.h"

@interface FBDemoPayDetailController ()
@property (nonatomic, strong) FBPayCard *card;
@property (nonatomic, copy) NSArray<FBPayCard *> *cards;
@property (nonatomic, strong) UITextField *nameField;
@property (nonatomic, strong) UISwitch *defaultSwitch;
@property (nonatomic, strong) UIView *preview;
@property (nonatomic, strong) UILabel *frozenLabel;
@end

@implementation FBDemoPayDetailController

- (instancetype)initWithCard:(FBPayCard *)card cards:(NSArray<FBPayCard *> *)cards {
    if (self = [super init]) {
        _card = FBDemoPayCloneCard(card);
        _cards = [cards copy] ?: @[];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = LWLocalizbleString(@"Manage Card");
    self.view.backgroundColor = COLOR_HEX(0xF4F6FA, 1);
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemTrash target:self action:@selector(confirmDelete)];

    UIButton *saveButton = FBDemoPayActionButton(LWLocalizbleString(@"Save"), self, @selector(saveCard));
    [self.view addSubview:saveButton];
    [saveButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.leading.mas_equalTo(48);
        make.trailing.mas_equalTo(-48);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-16);
        make.height.mas_equalTo(48);
    }];

    self.preview = UIView.new;
    self.preview.backgroundColor = FBDemoPayColor(self.card.bankType);
    self.preview.layer.cornerRadius = 16;
    UILabel *pan = UILabel.new;
    pan.text = self.card.maskedPan;
    pan.textColor = UIColor.whiteColor;
    pan.font = FONTBOLD(18);
    UILabel *meta = UILabel.new;
    meta.textColor = [UIColor.whiteColor colorWithAlphaComponent:0.9];
    meta.font = FONT(14);
    meta.text = [NSString stringWithFormat:@"%@  %02ld/%02ld", FBDemoPayBankName(self.card.bankType), (long)self.card.expiryMonth, (long)self.card.expiryYear];
    self.frozenLabel = UILabel.new;
    self.frozenLabel.text = LWLocalizbleString(@"Frozen");
    self.frozenLabel.textColor = UIColor.whiteColor;
    self.frozenLabel.font = FONT(12);
    self.frozenLabel.textAlignment = NSTextAlignmentCenter;
    self.frozenLabel.backgroundColor = [UIColor.whiteColor colorWithAlphaComponent:0.22];
    self.frozenLabel.layer.cornerRadius = 10;
    self.frozenLabel.clipsToBounds = YES;
    [self.preview addSubview:pan];
    [self.preview addSubview:meta];
    [self.preview addSubview:self.frozenLabel];
    [self.frozenLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-14);
        make.top.mas_equalTo(18);
        make.width.mas_equalTo(68);
        make.height.mas_equalTo(24);
    }];
    [pan mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(18);
        make.right.mas_equalTo(-88);
        make.top.mas_equalTo(24);
    }];
    [meta mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(pan);
        make.top.equalTo(pan.mas_bottom).offset(10);
    }];
    [self.view addSubview:self.preview];
    [self.preview mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(16);
        make.right.mas_equalTo(-16);
        make.top.mas_equalTo(FBNavigationBarHeight + 20);
        make.height.mas_equalTo(104);
    }];
    [self refreshFrozen];

    self.nameField = UITextField.new;
    self.nameField.backgroundColor = UIColor.whiteColor;
    self.nameField.layer.cornerRadius = 12;
    self.nameField.font = FONT(16);
    self.nameField.text = self.card.nickname;
    self.nameField.placeholder = LWLocalizbleString(@"Nickname");
    self.nameField.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 14, 44)];
    self.nameField.leftViewMode = UITextFieldViewModeAlways;
    self.nameField.clearButtonMode = UITextFieldViewModeWhileEditing;
    [self.view addSubview:self.nameField];
    [self.nameField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.preview);
        make.top.equalTo(self.preview.mas_bottom).offset(16);
        make.height.mas_equalTo(48);
    }];

    UIView *row = UIView.new;
    row.backgroundColor = UIColor.whiteColor;
    row.layer.cornerRadius = 12;
    UILabel *label = UILabel.new;
    label.text = LWLocalizbleString(@"Set as Default");
    label.font = FONT(16);
    self.defaultSwitch = UISwitch.new;
    self.defaultSwitch.on = self.card.isDefault;
    self.defaultSwitch.enabled = !FBDemoPayIsPending(self.card);
    [row addSubview:label];
    [row addSubview:self.defaultSwitch];
    [label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(14);
        make.centerY.equalTo(row);
    }];
    [self.defaultSwitch mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-14);
        make.centerY.equalTo(row);
    }];
    [self.view addSubview:row];
    [row mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.preview);
        make.top.equalTo(self.nameField.mas_bottom).offset(16);
        make.height.mas_equalTo(52);
    }];
}

- (void)updateCards:(NSArray<FBPayCard *> *)cards {
    self.cards = cards ?: @[];
    FBPayCard *latest = nil;
    for (FBPayCard *item in self.cards) {
        BOOL sameRef = self.card.referenceNumber.length && [item.referenceNumber isEqualToString:self.card.referenceNumber];
        BOOL samePan = !self.card.referenceNumber.length && [item.maskedPan isEqualToString:self.card.maskedPan];
        if (sameRef || samePan) {
            latest = FBDemoPayCloneCard(item);
            break;
        }
    }
    if (!latest) {
        // 这张卡已在手表或账户侧删除。
        [self closeIfVisible];
        return;
    }
    // 只覆盖真正变化的字段，保留用户还没保存的输入。
    if (latest.isDefault != self.card.isDefault) [self.defaultSwitch setOn:latest.isDefault animated:YES];
    if ([self.nameField.text ?: @"" isEqualToString:self.card.nickname ?: @""]) self.nameField.text = latest.nickname;
    self.card = latest;
    self.defaultSwitch.enabled = !FBDemoPayIsPending(latest);
    [self refreshFrozen];
}

- (void)refreshFrozen {
    self.preview.alpha = self.card.isFrozen ? 0.6 : 1;
    self.frozenLabel.hidden = !self.card.isFrozen;
}

- (void)closeIfVisible {
    if (self.navigationController.topViewController == self) [self.navigationController popViewControllerAnimated:YES];
}

- (void)saveCard {
    self.card.nickname = [self.nameField.text stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    self.card.isDefault = self.defaultSwitch.on;
    NSMutableArray<FBPayCard *> *next = NSMutableArray.array;
    for (FBPayCard *item in self.cards) {
        FBPayCard *copy = FBDemoPaySameCard(item, self.card) ? self.card : FBDemoPayCloneCard(item);
        if (self.card.isDefault) copy.isDefault = copy == self.card;
        [next addObject:copy];
    }
    if (!self.card.isDefault) {
        BOOL hasDefault = NO;
        for (FBPayCard *item in next) {
            if (item.isDefault) hasDefault = YES;
        }
        if (!hasDefault) {
            // 优先换成另一张可用的卡，没有才留在这张。
            FBPayCard *fallback = nil;
            for (FBPayCard *item in next) {
                if (FBDemoPayIsPending(item)) continue;
                if (!fallback || fallback == self.card) fallback = item;
            }
            fallback.isDefault = YES;
            if (fallback && fallback == self.card) self.defaultSwitch.on = YES;
        }
    }
    FBDemoPayAssignSlots(next);
    [self syncCards:next pop:YES];
}

- (void)confirmDelete {
    WeakSelf(self);
    [UIAlertObject presentAlertTitle:LWLocalizbleString(@"Prompt") message:LWLocalizbleString(@"Remove this bank card?") cancel:LWLocalizbleString(@"Cancel") sure:LWLocalizbleString(@"Delete") block:^(AlertClickType clickType) {
        if (clickType == AlertClickType_Sure) [weakSelf deleteCard];
    }];
}

- (void)deleteCard {
    NSMutableArray<FBPayCard *> *next = NSMutableArray.array;
    for (FBPayCard *item in self.cards) {
        if (FBDemoPaySameCard(item, self.card)) continue;
        [next addObject:FBDemoPayCloneCard(item)];
    }
    if (self.card.isDefault) {
        for (FBPayCard *item in next) {
            if (FBDemoPayIsPending(item)) continue;
            item.isDefault = YES;
            break;
        }
    }
    FBDemoPayAssignSlots(next);
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPayDeleteCard:self.card block:^(NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            if (error) {
                [NSObject dismiss];
                [NSObject showHUDText:error.localizedDescription];
                return;
            }
            [weakSelf syncCards:next pop:YES];
        });
    }];
}

- (void)syncCards:(NSArray<FBPayCard *> *)cards pop:(BOOL)pop {
    [NSObject showLoading:LWLocalizbleString(@"Loading...")];
    WeakSelf(self);
    [FBPayCommand.sharedInstance fbPaySyncCards:cards block:^(NSError * _Nullable error) {
        GCD_MAIN_QUEUE(^{
            [NSObject dismiss];
            if (error) {
                [NSObject showHUDText:error.localizedDescription];
            } else if (pop) {
                [weakSelf closeIfVisible];
            }
        });
    }];
}

@end
