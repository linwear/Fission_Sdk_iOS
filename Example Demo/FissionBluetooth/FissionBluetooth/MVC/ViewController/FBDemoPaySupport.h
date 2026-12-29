//
//  FBDemoPaySupport.h
//  FissionBluetooth
//

#import <UIKit/UIKit.h>
#import <Fission_Sdk_iOS/FBPayCard.h>

NS_ASSUME_NONNULL_BEGIN

extern NSString *const FBDemoPayStoreKey;
extern BOOL FBDemoPaySignedIn;
/// 支付账号被强制退出，本地会话已清除。
extern NSString *const FBDemoPaySignedOutNotification;

/// 订阅支付推送的 topic。renew 为 YES 时已订阅过的也重新订阅，用于登录后和 FCM token 更新后。
void FBDemoPaySyncPushTopics(BOOL renew);
/// 退出登录后取消订阅。
void FBDemoPayClearPushTopics(void);

NSString *FBDemoPayStoreKeyForDevice(NSString * _Nullable deviceName);
NSArray<FBPayCard *> *FBDemoPayStoredCards(NSString * _Nullable deviceName);
void FBDemoPaySaveCards(NSArray<FBPayCard *> *cards, NSString * _Nullable deviceName);
NSArray<FBPayCard *> *FBDemoPayMergeDisplay(NSArray<FBPayCard *> *cards, NSArray<FBPayCard *> *cached);

UIColor *FBDemoPayColor(FB_PAYBANKTYPE bank);
NSString *FBDemoPayBankName(FB_PAYBANKTYPE bank);
UIButton *FBDemoPayActionButton(NSString *title, id target, SEL action);
/// 手表关联着其他支付账号时询问是否转移。只负责弹窗，返回弹窗对象。
UIAlertController *FBDemoPayAskTransfer(UIViewController *controller, void (^answer)(BOOL confirmed));
void FBDemoPayAssignSlots(NSArray<FBPayCard *> *cards);
NSDictionary *FBDemoPayDictionary(FBPayCard *card);
FBPayCard *FBDemoPayCard(NSDictionary *raw);
FBPayCard *FBDemoPayCloneCard(FBPayCard *card);
/// 还没有开通完成的卡，不能设为默认卡，可以删除。
BOOL FBDemoPayIsPending(FBPayCard *card);
/// 还没有完成持卡人验证的卡，可以继续验证。
BOOL FBDemoPayNeedsVerification(FBPayCard *card);
/// 同一卡号可能有多条记录，有参考号时按参考号比较。
BOOL FBDemoPaySameCard(FBPayCard *left, FBPayCard *right);

NS_ASSUME_NONNULL_END
