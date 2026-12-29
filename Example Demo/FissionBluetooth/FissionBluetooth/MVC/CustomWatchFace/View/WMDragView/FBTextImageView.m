//
//  FBTextImageView.m
//  FissionBluetooth
//
//  Created by 裂变智能 on 2023-07-12.
//

#import "FBTextImageView.h"

@implementation FBTextImageView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.imageView = UIImageView.new;
        self.imageView.contentMode = UIViewContentModeScaleAspectFit;
        [self addSubview:self.imageView];
        [self.imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self);
        }];
        
        self.titleLable = UILabel.new;
        [self addSubview:self.titleLable];
        [self.titleLable mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self);
        }];
    }
    return self;
}

- (void)setImagePosition:(FBTextImagePosition)imagePosition {
    _imagePosition = imagePosition;
    
    self.titleLable.hidden = NO;
    self.titleLable.textAlignment = NSTextAlignmentCenter;
    
    if (imagePosition == FBTextImageFill) {
        self.titleLable.hidden = YES;
        [self.imageView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self);
        }];
    }
    else if (imagePosition == FBTextImagePositionTop) {
        [self.imageView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.right.top.equalTo(self);
            make.height.equalTo(self).multipliedBy(0.5);
        }];
        [self.titleLable mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(self);
            make.top.equalTo(self.imageView.mas_bottom);
        }];
    }
    else if (imagePosition == FBTextImagePositionBottom) {
        [self.titleLable mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.right.top.equalTo(self);
            make.height.equalTo(self).multipliedBy(0.5);
        }];
        [self.imageView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(self);
            make.top.equalTo(self.titleLable.mas_bottom);
        }];
    }
    else if (imagePosition == FBTextImagePositionLeft) {
        [self.imageView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.top.bottom.equalTo(self);
            make.width.equalTo(self).multipliedBy(0.35);
        }];
        [self.titleLable mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.right.top.bottom.equalTo(self);
            make.left.equalTo(self.imageView.mas_right);
        }];
        self.titleLable.textAlignment = NSTextAlignmentLeft;
    }
    else if (imagePosition == FBTextImagePositionRight) {
        [self.imageView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.right.top.bottom.equalTo(self);
            make.width.equalTo(self).multipliedBy(0.35);
        }];
        [self.titleLable mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.top.bottom.equalTo(self);
            make.right.equalTo(self.imageView.mas_left);
        }];
        self.titleLable.textAlignment = NSTextAlignmentRight;
    }
}

/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/

@end
