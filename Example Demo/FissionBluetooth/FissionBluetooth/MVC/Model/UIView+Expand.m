//
//  UIView+Expand.m
//  FissionBluetooth
//
//  Created by LINWEAR on 2025-01-21.
//

#import "UIView+Expand.h"

@implementation UIView (Expand)

- (CGFloat)left { return self.frame.origin.x; }
- (void)setLeft:(CGFloat)left {
    CGRect frame = self.frame;
    frame.origin.x = left;
    self.frame = frame;
}
- (CGFloat)top { return self.frame.origin.y; }
- (void)setTop:(CGFloat)top {
    CGRect frame = self.frame;
    frame.origin.y = top;
    self.frame = frame;
}
- (CGFloat)right { return CGRectGetMaxX(self.frame); }
- (void)setRight:(CGFloat)right {
    CGRect frame = self.frame;
    frame.origin.x = right - frame.size.width;
    self.frame = frame;
}
- (CGFloat)bottom { return CGRectGetMaxY(self.frame); }
- (void)setBottom:(CGFloat)bottom {
    CGRect frame = self.frame;
    frame.origin.y = bottom - frame.size.height;
    self.frame = frame;
}
- (CGFloat)centerX { return self.center.x; }
- (void)setCenterX:(CGFloat)centerX {
    self.center = CGPointMake(centerX, self.center.y);
}
- (CGFloat)centerY { return self.center.y; }
- (void)setCenterY:(CGFloat)centerY {
    self.center = CGPointMake(self.center.x, centerY);
}
- (CGFloat)width { return self.frame.size.width; }
- (void)setWidth:(CGFloat)width {
    CGRect frame = self.frame;
    frame.size.width = width;
    self.frame = frame;
}
- (CGFloat)height { return self.frame.size.height; }
- (void)setHeight:(CGFloat)height {
    CGRect frame = self.frame;
    frame.size.height = height;
    self.frame = frame;
}
- (CGPoint)origin { return self.frame.origin; }
- (void)setOrigin:(CGPoint)origin {
    CGRect frame = self.frame;
    frame.origin = origin;
    self.frame = frame;
}
- (CGSize)size { return self.frame.size; }
- (void)setSize:(CGSize)size {
    CGRect frame = self.frame;
    frame.size = size;
    self.frame = frame;
}

- (void)cornerRadius:(CGFloat)r {
    [self setRoundedCornersWithCorners:LWCornerAll cornerRadius:r];
}

/**
 设置指定圆角

 @param corners 要圆角化的角，可以使用 UIRectCorner 枚举来指定，例如 UIRectCornerBottomLeft | UIRectCornerBottomRight
 @param cornerRadius 圆角的半径大小
 */
- (void)setRoundedCornersWithCorners:(LWCorner)corners
                        cornerRadius:(CGFloat)cornerRadius {
    
    CACornerMask maskedCorners;
    if (corners == LWCornerTop) {
        maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner;
    }
    else if (corners == LWCornerBottom) {
        maskedCorners = kCALayerMinXMaxYCorner | kCALayerMaxXMaxYCorner;
    }
    else if (corners == LWCornerLeft) {
        maskedCorners = kCALayerMinXMinYCorner | kCALayerMinXMaxYCorner;
    }
    else if (corners == LWCornerRight) {
        maskedCorners = kCALayerMaxXMinYCorner | kCALayerMaxXMaxYCorner;
    }
    else if (corners == LWCornerIgnoreLeftBottom) {
        maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner | kCALayerMaxXMaxYCorner;
    }
    else if (corners == LWCornerIgnoreRightBottom) {
        maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner | kCALayerMinXMaxYCorner;
    }
    else { // all
        maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner | kCALayerMinXMaxYCorner | kCALayerMaxXMaxYCorner;
    }
    // iOS11+有效
    self.layer.cornerRadius = cornerRadius;
    self.layer.maskedCorners = maskedCorners;
}

@end
