//
//  FBDemoPayListCell.m
//  FissionBluetooth
//

#import "FBDemoPayListCell.h"
#import "FBDemoPaySupport.h"

@implementation FBDemoPayListCell {
    UIView *_cardView;
    UILabel *_nameLabel;
    UILabel *_panLabel;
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
            make.height.mas_equalTo(104);
        }];
        _nameLabel = UILabel.new;
        _nameLabel.font = FONTBOLD(18);
        _nameLabel.textColor = UIColor.whiteColor;
        _panLabel = UILabel.new;
        _panLabel.font = FONT(15);
        _panLabel.textColor = [UIColor.whiteColor colorWithAlphaComponent:0.9];
        _badgeLabel = UILabel.new;
        _badgeLabel.font = FONT(12);
        _badgeLabel.textColor = UIColor.whiteColor;
        _badgeLabel.text = LWLocalizbleString(@"Default");
        _badgeLabel.textAlignment = NSTextAlignmentCenter;
        _badgeLabel.backgroundColor = [UIColor.whiteColor colorWithAlphaComponent:0.22];
        _badgeLabel.layer.cornerRadius = 10;
        _badgeLabel.clipsToBounds = YES;
        [_cardView addSubview:_nameLabel];
        [_cardView addSubview:_panLabel];
        [_cardView addSubview:_badgeLabel];
        [_nameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(18);
            make.right.mas_equalTo(-88);
            make.top.mas_equalTo(22);
        }];
        [_panLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(_nameLabel);
            make.top.equalTo(_nameLabel.mas_bottom).offset(10);
        }];
        [_badgeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-14);
            make.top.mas_equalTo(18);
            make.width.mas_equalTo(68);
            make.height.mas_equalTo(24);
        }];
    }
    return self;
}

- (void)applyCard:(FBPayCard *)card {
    _cardView.backgroundColor = FBDemoPayColor(card.bankType);
    _nameLabel.text = card.nickname.length ? card.nickname : FBDemoPayBankName(card.bankType);
    _panLabel.text = card.maskedPan;
    // 没开通完的卡直接显示英飞凌返回的状态。冻结卡置灰，和手表一致。
    BOOL pending = FBDemoPayIsPending(card);
    BOOL frozen = !pending && card.isFrozen;
    if (pending) _badgeLabel.text = card.status;
    else if (frozen) _badgeLabel.text = LWLocalizbleString(@"Frozen");
    else _badgeLabel.text = LWLocalizbleString(@"Default");
    _badgeLabel.hidden = !pending && !frozen && !card.isDefault;
    _cardView.alpha = (pending || frozen) ? 0.6 : 1;
}

@end
