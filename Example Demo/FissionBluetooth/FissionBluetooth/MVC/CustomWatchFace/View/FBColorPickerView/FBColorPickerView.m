//
//  FBColorPickerView.m
//  FissionBluetooth
//
//  Created by 裂变智能 on 2023/5/24.
//

#import "FBColorPickerView.h"
#import "FBColorSliderView.h"

#define indicatorWidth      20.0
#define indicatorHeight     10.0

@interface FBColorPickerView ()

@property (nonatomic, strong) UIView *indicatorView;
@property (nonatomic, strong) UIView *indicatorline;

@end

@implementation FBColorPickerView

- (instancetype)initWithFrame:(CGRect)frame block:(FBColorPickerViewBlock)block {
    if (self = [super initWithFrame:frame]) {
        WeakSelf(self);
        
        // 颜色滑块
        FBColorSliderView *colorSliderView = [[FBColorSliderView alloc] initWithFrame:CGRectZero block:^(UIColor * _Nonnull color, CGFloat x) {
            
            weakSelf.indicatorline.backgroundColor = color.qmui_inverseColor;
            [weakSelf.indicatorView mas_updateConstraints:^(MASConstraintMaker *make) {
                make.left.mas_equalTo(x);
            }];
            
            if (block) {
                block(color);
            }
        }];
        [self addSubview:colorSliderView];
        [colorSliderView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(indicatorWidth / 2);
            make.right.mas_equalTo(-indicatorWidth / 2);
            make.top.equalTo(self);
            make.bottom.mas_equalTo(-indicatorHeight);
        }];
        
        UIView *indicatorView = UIView.new;
        indicatorView.backgroundColor = UIColor.clearColor;
        [self addSubview:indicatorView];
        [indicatorView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(0);
            make.top.bottom.equalTo(self);
            make.width.mas_equalTo(indicatorWidth);
        }];
        
        UIImageView *indicatorImage = UIImageView.new;
        indicatorImage.image = [UIImage qmui_imageWithShape:QMUIImageShapeTriangle size:CGSizeMake(indicatorWidth, indicatorHeight) tintColor:UIColor.blackColor];
        [indicatorView addSubview:indicatorImage];
        [indicatorImage mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.bottom.equalTo(indicatorView);
            make.size.mas_equalTo(CGSizeMake(indicatorWidth, indicatorHeight));
        }];
        
        UIView *line = UIView.new;
        line.backgroundColor = UIColor.blackColor;
        [indicatorView addSubview:line];
        [line mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.top.equalTo(indicatorView);
            make.bottom.equalTo(indicatorImage.mas_top);
            make.width.mas_equalTo(3);
        }];
        
        self.indicatorline = line;
        self.indicatorView = indicatorView;
    }
    return self;
}

/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/

@end
