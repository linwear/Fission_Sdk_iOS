//
//  FBDemoPayDetailController.h
//  FissionBluetooth
//

#import "LWBaseViewController.h"
#import <Fission_Sdk_iOS/FBPayCard.h>

NS_ASSUME_NONNULL_BEGIN

@interface FBDemoPayDetailController : LWBaseViewController
- (instancetype)initWithCard:(FBPayCard *)card cards:(NSArray<FBPayCard *> *)cards;
/// 列表在手表或账户侧变化后刷新本页。这张卡已不在列表时返回上一页。
- (void)updateCards:(NSArray<FBPayCard *> *)cards;
@end

NS_ASSUME_NONNULL_END
