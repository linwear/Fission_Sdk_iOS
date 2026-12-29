//
//  FBDemoPayLoginController.h
//  FissionBluetooth
//

#import "LWBaseViewController.h"

NS_ASSUME_NONNULL_BEGIN

@interface FBDemoPayLoginController : LWBaseViewController
@property (nonatomic, copy, nullable) void (^signedIn)(void);
@end

NS_ASSUME_NONNULL_END
