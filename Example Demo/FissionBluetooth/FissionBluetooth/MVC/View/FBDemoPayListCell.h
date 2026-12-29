//
//  FBDemoPayListCell.h
//  FissionBluetooth
//

#import <UIKit/UIKit.h>
#import <Fission_Sdk_iOS/FBPayCard.h>

NS_ASSUME_NONNULL_BEGIN

@interface FBDemoPayListCell : UITableViewCell
- (void)applyCard:(FBPayCard *)card;
@end

NS_ASSUME_NONNULL_END
