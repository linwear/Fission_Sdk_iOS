//
//  FBTestUIBaseSportsCell.m
//  FissionBluetooth
//
//  Created by 裂变智能 on 2023-05-29.
//

#import "FBTestUIBaseSportsCell.h"

@interface FBTestUIBaseSportsCell ()

@property (nonatomic, strong) UILabel *titleLab;

@property (nonatomic, strong) UILabel *detailLab;

@property (nonatomic, retain) UIImageView *iconImage;

@property (nonatomic, strong) UIView *line;

@end

@implementation FBTestUIBaseSportsCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.selectedBackgroundView = UIView.new;
        self.selectedBackgroundView.backgroundColor = UIColorTestGreen;
        
        UIImageView *iconImage = [[UIImageView alloc] initWithImage:UIImageMake(@"ic_sports_location")];
        iconImage.contentMode = UIViewContentModeScaleAspectFit;
        [self.contentView addSubview:iconImage];
        [iconImage mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-20);
            make.centerY.equalTo(self.contentView);
            make.width.height.mas_equalTo(25);
        }];
        self.iconImage = iconImage;
        
        UILabel *titleLab = [[UILabel alloc] qmui_initWithFont:[NSObject BahnschriftFont:15] textColor:UIColorBlack];
        titleLab.numberOfLines = 0;
        [self.contentView addSubview:titleLab];
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(20);
            make.right.equalTo(iconImage.mas_left).offset(-20);
            make.top.mas_equalTo(20);
        }];
        self.titleLab = titleLab;
        
        UILabel *detailLab = [[UILabel alloc] qmui_initWithFont:[NSObject BahnschriftFont:15] textColor:UIColorGray];
        detailLab.numberOfLines = 0;
        [self.contentView addSubview:detailLab];
        [detailLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(titleLab);
            make.top.equalTo(titleLab.mas_bottom).offset(10);
            make.bottom.mas_equalTo(-20);
        }];
        self.detailLab = detailLab;
        
        UIView *line = UIView.new;
        line.backgroundColor = UIColorGrayLighten;
        [self.contentView addSubview:line];
        [line mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(detailLab);
            make.right.equalTo(iconImage);
            make.bottom.equalTo(self.contentView);
            make.height.mas_equalTo(0.7);
        }];
        self.line = line;
    }
    return self;
}

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (void)refreshModel:(RLMSportsModel *)sportsModel hiddenLine:(BOOL)isHidden {
    
    self.iconImage.hidden = !sportsModel.locations.count; // // 如果有轨迹数据，显示icon标识
     
    NSString *string = nil;
    if ([FBLoadDataObject isCalorie:sportsModel]) { // 卡路里运动
        string = [NSString stringWithFormat:@"%@  %ldkcal", [Tools HMS:sportsModel.duration], sportsModel.calorie];
    } else { // 步数运动
        string = [NSString stringWithFormat:@"%@  %@%ld %ldkcal  %@", [Tools HMS:sportsModel.duration], LWLocalizbleString(@"Step"), sportsModel.step, sportsModel.calorie, [Tools distanceConvert:sportsModel.distance space:NO]];
    }
    
    self.titleLab.text = [NSString stringWithFormat:@"%@\n%@", [FBLoadDataObject sportName:sportsModel.MotionMode], string];
    
    self.detailLab.text = [NSString stringWithFormat:@"%@", [NSDate timeStamp:sportsModel.begin dateFormat:FBDateFormatYMDHm]];
    
    self.line.hidden = isHidden;
    
}

@end
