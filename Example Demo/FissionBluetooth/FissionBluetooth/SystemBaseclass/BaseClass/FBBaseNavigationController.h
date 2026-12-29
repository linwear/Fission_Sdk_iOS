//
//  FBBaseNavigationController.h
//  FissionBluetooth
//
//  Created by 裂变智能 on 2023/1/5.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface FBBaseNavigationController : QMUINavigationController

@end

@interface FBBaseNavigationHeight : NSObject

+ (instancetype)sharedInstance;

@property (nonatomic, assign) CGFloat height;

@end

NS_ASSUME_NONNULL_END
