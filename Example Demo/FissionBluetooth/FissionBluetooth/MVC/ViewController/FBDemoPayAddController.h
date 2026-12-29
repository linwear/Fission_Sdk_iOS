//
//  FBDemoPayAddController.h
//  FissionBluetooth
//

#import "LWBaseViewController.h"
#import <Fission_Sdk_iOS/FBPayCard.h>

NS_ASSUME_NONNULL_BEGIN

@interface FBDemoPayAddController : LWBaseViewController
- (instancetype)initWithCards:(NSArray<FBPayCard *> *)cards;
/// 继续验证一张没验证完的卡，直接从选择验证方式开始。
- (instancetype)initWithPendingCard:(FBPayCard *)card cards:(NSArray<FBPayCard *> *)cards;
@end

NS_ASSUME_NONNULL_END
