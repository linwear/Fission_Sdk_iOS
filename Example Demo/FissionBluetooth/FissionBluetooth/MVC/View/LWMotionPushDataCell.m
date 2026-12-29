//
//  LWMotionPushDataCell.m
//  LinWear
//
//  Created by 裂变智能 on 2023/2/27.
//  Copyright © 2023 lw. All rights reserved.
//

#import "LWMotionPushDataCell.h"
#import "LWMotionPushCollectionView.h"

@interface LWMotionPushDataCell ()

@property (nonatomic, strong) UIView *bgView;

@property (nonatomic, strong) UILabel *titleLab;

@property (nonatomic, strong) UIButton *morebut;

@property (nonatomic, strong) LWMotionPushCollectionView *collectionView;

@property (nonatomic, strong) UIView *line;

@property (nonatomic, copy) LWMotionPushSelectBlock block;

@end

@implementation LWMotionPushDataCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.backgroundColor = UIColorClear;
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        
        UIView *bgView = UIView.new;
        bgView.backgroundColor = UIColorWhite;
        [self.contentView addSubview:bgView];
        [bgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.contentView).insets(UIEdgeInsetsMake(0, 10, 0, 10));
        }];
        self.bgView = bgView;
        
        UILabel *titleLab = [[UILabel alloc] qmui_initWithFont:[UIFont systemFontOfSize:16] textColor:UIColorBlack];
        titleLab.numberOfLines = 0;
        [bgView addSubview:titleLab];
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(20);
            make.top.equalTo(bgView);
            make.right.mas_equalTo(-60);
            make.height.mas_equalTo(60);
        }];
        self.titleLab = titleLab;
        
        UIButton *morebut = [UIButton buttonWithType:UIButtonTypeCustom];
        [morebut setImage:UIImageMake(@"ic_list_bot") forState:UIControlStateNormal];
        [morebut setImage:UIImageMake(@"ic_list_top") forState:UIControlStateSelected];
        [bgView addSubview:morebut];
        [morebut mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(titleLab.mas_right);
            make.top.equalTo(titleLab);
            make.right.equalTo(bgView);
            make.height.mas_equalTo(60);
        }];
        self.morebut = morebut;
        [self.morebut addTarget:self action:@selector(morebutClick) forControlEvents:UIControlEventTouchUpInside];

        WeakSelf(self);
        LWMotionPushCollectionView *collectionView = [[LWMotionPushCollectionView alloc] initWithIcon:UIImageMake(@"ic_dial_selected") add:NO block:^(LWMotionPushClickType clickType, id  _Nonnull result) {
            if (weakSelf.block) {
                weakSelf.block(clickType, (LWMotionPushModel *)result);
            }
        }];
        [bgView addSubview:collectionView];
        [collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(bgView);
            make.top.equalTo(titleLab.mas_bottom);
        }];
        self.collectionView = collectionView;

        UIView *line = UIView.new;
        line.backgroundColor = UIColorGrayLighten;
        [bgView addSubview:line];
        [line mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(20);
            make.right.mas_equalTo(-20);
            make.bottom.equalTo(bgView);
            make.height.mas_equalTo(1);
        }];
        self.line = line;
    }
    return self;
}

- (void)morebutClick {
    if (self.block) {
        self.block(LWHeadTitleClick, @(!self.morebut.selected));
    }
}

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (void)reload:(LWMotionPushClassifyModel *)model isLast:(BOOL)isLastIndex block:(nonnull LWMotionPushSelectBlock)block {
    
    self.block = block;
    
    self.titleLab.text = model.sportClassifyName;
    self.morebut.selected = model.isShow;
    self.line.hidden = isLastIndex;

    self.collectionView.sportList = [NSMutableArray arrayWithArray:model.sportList.count ? model.sportList : @[]];
}

@end
