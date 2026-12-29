//
//  FBPayCommand.h
//  Fission_Sdk_iOS
//
//  Created by LINWEAR on 2026-11-24.
//

#import <Foundation/Foundation.h>
#import "FBPayCardUIConfig.h"

NS_ASSUME_NONNULL_BEGIN

/** 安全单元还没有支付密码。先调 fbPayNotifyPin:block: 设密，再重新添卡｜No payment PIN on the secure element yet. Set one with fbPayNotifyPin:block:, then start adding the card again */
FOUNDATION_EXPORT NSInteger const FBPayPasscodeRequiredCode;
/** 支付密码已被锁死｜The payment PIN is blocked */
FOUNDATION_EXPORT NSInteger const FBPayPasscodeBlockedCode;
/** 手表还关联着其他支付账号。用户确认后调 fbPayTransferDeviceWithBlock:，再重新刷新或添卡｜The watch is still linked to another payment account. After the user confirms, call fbPayTransferDeviceWithBlock:, then refresh or add the card again */
FOUNDATION_EXPORT NSInteger const FBPayDeviceLinkedToOtherUserCode;
/** 本机没有这张卡的验证方式，不能继续验证，只能删除后重新添加｜This phone has no verification methods for the card, so verification cannot continue. Delete the card and add it again */
FOUNDATION_EXPORT NSInteger const FBPayVerificationUnavailableCode;

/**
 Secora 支付入口。接口按调用顺序排列｜Secora payment entry point. APIs are listed in calling order

 【使用前准备｜Before you start】
 a. 把英飞凌提供的 config.plist 加入 App target。地址、OEM、分组和型号都从这里读取｜Add config.plist from Infineon to the app target. URLs, OEM, group and model are read from it
 b. 英飞凌要求 App 集成 Firebase（FirebaseCore、FirebaseMessaging）。SDK 不会初始化 Firebase，以下由 App 完成｜Infineon requires the app to integrate Firebase (FirebaseCore and FirebaseMessaging). The SDK does not initialize it. The app must:
    - 把 GoogleService-Info.plist 加入 App target，其中的 BUNDLE_ID 要和 App 一致。文件从 Firebase 控制台或英飞凌 PORTAL 获取｜Add GoogleService-Info.plist to the app target. Its BUNDLE_ID must match the app. Get the file from the Firebase console or the Infineon PORTAL team
    - 在 Firebase 控制台上传 APNs 密钥，工程开启 Push Notifications，以及 Background Modes 里的 Remote notifications｜Upload the APNs key in the Firebase console. Enable Push Notifications, and Remote notifications under Background Modes
    - App 启动时调 [FIRApp configure] 和 registerForRemoteNotifications，拿到 device token 后赋给 [FIRMessaging messaging].APNSToken｜At launch call [FIRApp configure] and registerForRemoteNotifications, then set the device token on [FIRMessaging messaging].APNSToken
    - 登录前用 [[FIRMessaging messaging] tokenWithCompletion:] 取 FCM token，登录时传入｜Get the FCM token with [[FIRMessaging messaging] tokenWithCompletion:] and pass it when signing in
    - 收到的推送原样转给 fbPayForwardRemoteNotificationToSecora:completion:。开卡、交易记录、云端删卡和解除关联都要用到推送｜Forward received notifications unchanged to fbPayForwardRemoteNotificationToSecora:completion:. Card provisioning, transaction history, and card deletion or device detach from the cloud all use them
    - 登录后用 [[FIRMessaging messaging] subscribeToTopic:] 订阅 fbPayPushTopics 返回的 topic，否则可能收不到解除关联和强制退出的推送｜After signing in, subscribe to the topics from fbPayPushTopics with [[FIRMessaging messaging] subscribeToTopic:]. Without them, device detach and forced sign-out notifications may not arrive
 c. 在 Info.plist 的 CFBundleURLTypes 注册 URL Scheme，用于银行验证后回到 App。有多个时，SDK 使用第一个｜Register a URL scheme in CFBundleURLTypes in Info.plist so that the app can be reopened after bank verification. If there are several, the SDK uses the first one
 d. 调用支付接口前，先确认 FBAllConfigObject.firmwareConfig.supportInfineonWalletPayment 为 YES｜Before calling the payment APIs, confirm that FBAllConfigObject.firmwareConfig.supportInfineonWalletPayment is YES

 【调用顺序｜Calling order】
 1. 监听与系统回调：App 启动后尽早注册监听，并接好推送和 URL 回调｜Observers and system callbacks: register the observers early after launch, and connect the notification and URL callbacks
 2. 登录：fbPayHasWalletSession 为 NO 时，fbPayPrepareLogin → App 拉起 Apple、Google 或 Cognito 登录 → 取 FCM token → fbPayLogin → 订阅 fbPayPushTopics｜Sign in: when fbPayHasWalletSession is NO, fbPayPrepareLogin → the app shows Apple, Google or Cognito sign-in → get the FCM token → fbPayLogin → subscribe to fbPayPushTopics
 3. 卡片列表：登录并连上手表后调 fbPayRefreshCards，每次重新连接后也要调｜Card list: call fbPayRefreshCards once signed in and connected to the watch, and again after every reconnection
 4. 支付密码：添卡前必须先设置｜Payment PIN: must be set before adding a card
 5. 添卡：fbPayBeginAddCard → fbPayCaptureCardEntry → fbPayPrepareCardTerms → fbPayContinueCardAfterTerms →（需要验证时 fbPaySelectAuthenticationMethod → fbPayResumeProvision）→ fbPayFinishAddCard。中途结束调 fbPayStopAddCard｜Add a card: the same chain, with the two steps in brackets only when verification is needed. Call fbPayStopAddCard to end early
 6. 卡片管理：同步修改、删除、清空｜Manage cards: sync changes, delete, clear
 7. 解除关联与退出：需要解除关联时，先 fbPayUnlinkDevice 再 fbPayLogout，退出后取消订阅 topic。只断开蓝牙不会解除关联｜Unlink and sign out: to unlink, call fbPayUnlinkDevice before fbPayLogout. Unsubscribe from the topics after signing out. Disconnecting Bluetooth does not unlink the watch
 */
@interface FBPayCommand : NSObject

+ (FBPayCommand *)sharedInstance;


#pragma mark - 1. 监听与系统回调｜Observers and system callbacks
/** 卡片列表变化，包括手表发起的删卡、清空和设默认卡。传 nil 取消监听｜The card list changed, including deletes, clears and default changes started on the watch. Pass nil to stop observing */
- (void)fbPayOnCardsChanged:(nullable FBPayCardsChangedBlock)block;

/**
 手表请求添卡，收到后调 fbPayBeginAddCardWithBlock: 进入添卡流程，不能添卡时调 fbPayStopAddCardCancelled:block:。传 nil 取消监听｜The watch asks to add a card. Call fbPayBeginAddCardWithBlock: to start, or fbPayStopAddCardCancelled:block: if a card cannot be added now. Pass nil to stop observing
 */
- (void)fbPayOnWatchAddCard:(nullable FBPayWatchAddCardBlock)block;

/** 手表发起删卡、清空或设默认卡时回调，用来显示和关闭加载提示。收到手表指令就回调开始；如果要等前面的支付任务，轮到执行时会再回调一次开始。结束只回调一次，在 fbPayOnCardsChanged: 之前。传 nil 取消监听｜Called for a delete, clear or default change started on the watch, to show and hide a loading indicator. The start is reported as soon as the watch command arrives, and once more when it runs if it had to wait for an earlier payment task. The end is reported once, before fbPayOnCardsChanged:. Pass nil to stop observing */
- (void)fbPayOnWatchOperation:(nullable FBPayWatchOperationBlock)block;

/**
 本机支付账号被强制退出，例如登录的设备数超过上限。只在推送针对本机时回调。传 nil 取消监听｜This phone was signed out of the payment account remotely, for example because too many devices are signed in. Called only when the notification targets this phone. Pass nil to stop observing
 收到后调 fbPayLogoutWithBlock:，再提示用户重新登录。这时即使退出返回错误，本地会话也会清除。App 可能在后台被推送唤醒，要在启动时就注册｜Call fbPayLogoutWithBlock:, then ask the user to sign in again. The local session is cleared even if that call returns an error. Register at launch, because the notification may wake the app in the background
 */
- (void)fbPayOnDeviceLogout:(nullable FBPayDeviceLogoutBlock)block;

/**
 把远端推送交给 Secora，在 application:didReceiveRemoteNotification:fetchCompletionHandler: 里调用。Firebase 的接入见类说明｜Forward a remote notification to Secora. Call it in application:didReceiveRemoteNotification:fetchCompletionHandler:. See the class description for the Firebase setup
 删卡和解除关联会接着拉取删除脚本并在手表上执行。和本机手表无关的解除关联推送会忽略。handled 为 YES 表示本地卡片、设备或登录状态有变化｜Card deletion and device detach also fetch the delete scripts and run them on the watch. Detach notifications for watches not on this phone are ignored. handled is YES when local card, device or sign-in state changed
 */
+ (void)fbPayForwardRemoteNotificationToSecora:(NSDictionary *)userInfo
                                     completion:(void (^ _Nullable)(BOOL handled))completion;

/** 银行应用或网页通过 URL Scheme 回到 App 时调用。返回 YES 表示这是添卡验证回调｜Call when a bank app or web page returns to the app through its URL scheme. Returns YES if the URL is a card verification callback */
+ (BOOL)fbPayHandleIssuerCallbackURL:(NSURL *)url;


#pragma mark - 2. 登录｜Sign in
/** 本地是否还有钱包会话。退出登录后为 NO｜Whether a wallet session is still stored locally. NO after signing out */
+ (BOOL)fbPayHasWalletSession;

/**
 登录前的准备，每次拉起登录界面之前调用｜Prepare for sign-in. Call every time before showing the sign-in screen
 nonce 不为空时必须写进登录请求：Apple 写 ASAuthorizationAppleIDRequest.nonce，Google 写 Sign-In nonce，Cognito 写 clientMetadata.nonce。设备证明关闭时 nonce 为空｜When nonce is not nil, put it in the sign-in request: ASAuthorizationAppleIDRequest.nonce for Apple, the Sign-In nonce for Google, clientMetadata.nonce for Cognito. It is nil when device attestation is off
 */
- (void)fbPayPrepareLoginWithBlock:(void (^)(NSString * _Nullable nonce, NSError * _Nullable error))block;

/**
 用 identity token（JWT）登录，不要传 access token｜Sign in with an identity token (JWT), not an access token
 fcmToken 必传，从 Firebase 获取，不是 APNs 的 device token。email 有则传入｜fcmToken is required. It comes from Firebase and is not the APNs device token. Pass email if available
 */
- (void)fbPayLoginWithIdToken:(NSString *)idToken fcmToken:(NSString *)fcmToken email:(nullable NSString *)email block:(FBPayResultBlock)block;

/**
 要用 Firebase 订阅的 topic，没有登录时为空｜Firebase topics to subscribe to. Empty when not signed in
 登录成功后和每次 FCM token 更新后订阅。退出后这里返回空，App 要记住订阅过的 topic，退出后取消订阅｜Subscribe after signing in and whenever the FCM token changes. This is empty after signing out, so the app must remember the topics it subscribed to and unsubscribe from them then
 */
+ (NSArray<NSString *> *)fbPayPushTopics;


#pragma mark - 3. 卡片列表｜Card list
/** 当前手表在本地卡库里的卡，同步返回，不访问网络和手表｜Cards of the current watch in the local card store. Returns immediately without using the network or the watch */
+ (NSArray<FBPayCard *> *)fbPayLocalCards;

/** 以账户里的卡为准刷新列表，并整表同步给手表。结果通过 fbPayOnCardsChanged: 返回。手表关联着其他账号时返回 FBPayDeviceLinkedToOtherUserCode｜Refresh from the account, which is the source of truth, and sync the full list to the watch. Cards are delivered through fbPayOnCardsChanged:. Returns FBPayDeviceLinkedToOtherUserCode when the watch is linked to another account */
- (void)fbPayRefreshCardsWithBlock:(FBPayResultBlock)block;


#pragma mark - 4. 支付密码｜Payment PIN
/** 设置 4 位支付密码：先写入安全单元，再通知手表。需要先登录。四位相同或连续递增、递减的弱密码会被拒绝｜Set the 4-digit payment PIN: write it to the secure element, then notify the watch. Sign-in required. Weak PINs with four identical digits, or four strictly increasing or decreasing digits, are rejected */
- (void)fbPayNotifyPin:(NSString *)pin block:(FBPayResultBlock)block;

/** 删除支付密码，不删除银行卡。需要先登录｜Delete the payment PIN. Cards are kept. Sign-in required */
- (void)fbPayDeletePinWithBlock:(FBPayResultBlock)block;


#pragma mark - 5. 添卡｜Add a card
/** 5.1 开始添卡：注册设备、检查支付密码。App 手动添卡时通知手表进入添卡页并等它回复，手表发起的不再通知。没有支付密码时返回 FBPayPasscodeRequiredCode，手表关联着其他账号时返回 FBPayDeviceLinkedToOtherUserCode。这两种情况处理后重新调用本接口，用户放弃则调 fbPayStopAddCardCancelled:block:｜Start: register the device and check the payment PIN. When started from the app, the watch is told to open its add-card page and must reply. When started from the watch, it is not told again. Returns FBPayPasscodeRequiredCode when no PIN is set, or FBPayDeviceLinkedToOtherUserCode when the watch is linked to another account. Resolve either one and call this again, or call fbPayStopAddCardCancelled:block: if the user gives up */
- (void)fbPayBeginAddCardWithBlock:(FBPayResultBlock)block;

/**
 刷新卡片或开始添卡返回 FBPayDeviceLinkedToOtherUserCode 时使用：把手表从其他支付账号转到当前账号｜Use when refreshing cards or starting to add a card returns FBPayDeviceLinkedToOtherUserCode: move the watch from another payment account to the current one
 会删除原账号在这只手表上的全部卡片和支付密码，不能恢复，必须先让用户确认。成功后重新刷新卡片或添卡，添卡前要重新设置支付密码｜Deletes all cards of the other account on this watch and the payment PIN. This cannot be undone, so ask the user first. After success, refresh or add the card again. A new PIN is needed before adding a card
 */
- (void)fbPayTransferDeviceWithBlock:(FBPayResultBlock)block;

/**
 继续验证一张没有完成验证的卡，不用重新录卡。代替 5.1 到 5.4，成功后接 5.5、5.6、5.7｜Continue verifying a card whose verification was never completed, without entering it again. Replaces 5.1 to 5.4; on success go on with 5.5, 5.6 and 5.7
 card 的 status 为 Pending 且 cardDecision 不是 APPROVED 时可用。authMethods 格式同 5.4。5.7 的 cards 里用这张卡替换原来那张，不要重复加入｜Use it when status is Pending and cardDecision is not APPROVED. authMethods has the same format as in 5.4. In 5.7, replace the existing entry with this card instead of adding it twice
 验证方式保存在当时添卡的手机上，找不到时返回 FBPayVerificationUnavailableCode，此时没有通知手表。其他错误和放弃时的处理同 5.1，中途退出不会删除这张卡｜The methods are stored on the phone that added the card. Returns FBPayVerificationUnavailableCode when they are missing; the watch has not been told in that case. Handle other errors and quitting as in 5.1. Quitting does not delete the card
 */
- (void)fbPayContinuePendingCard:(FBPayCard *)card block:(void (^)(NSArray<NSDictionary<NSString *, NSString *> *> * _Nullable authMethods, NSError * _Nullable error))block;

/** 5.2 打开录卡界面，只录卡不开通。configuration 传 nil 使用默认界面｜Show the card entry screen. It only collects the card. Pass nil for the default appearance */
- (void)fbPayCaptureCardEntryFromViewController:(UIViewController *)viewController configuration:(nullable FBPayCardUIConfig *)configuration block:(FBPayCardEntryBlock)block;

/** 5.3 检查资格、在手表上安装，再取条款。scheme 用录卡返回的卡组织。terms 为空时直接进入下一步｜Check eligibility, install on the watch and fetch the terms. Use the scheme from card entry. Go straight to the next step when terms is nil */
- (void)fbPayPrepareCardTermsWithScheme:(NSString *)scheme block:(void (^)(NSString * _Nullable terms, NSError * _Nullable error))block;

/**
 5.4 用户接受条款后开通｜Provision the card after the user accepts the terms
 直接开通成功返回 card，其中只有 referenceNumber。需要额外验证时返回 authMethods，此时 card 和 error 都为空｜Returns card on success, with only referenceNumber set. Returns authMethods when extra verification is needed; card and error are then nil
 authMethods 每项含 id、key、type、value、action，action 为 otp、browser、issuer 或 phone｜Each entry has id, key, type, value and action. action is otp, browser, issuer or phone
 */
- (void)fbPayContinueCardAfterTermsWithBlock:(void (^)(FBPayCard * _Nullable card, NSArray<NSDictionary<NSString *, NSString *> *> * _Nullable authMethods, NSError * _Nullable error))block;

/** 5.5 选择一种验证方式。otp 会发送验证码。其他方式在 action 里返回 url，由 App 打开｜Choose a verification method. otp sends a code. Other methods return a url in action for the app to open */
- (void)fbPaySelectAuthenticationMethod:(NSDictionary<NSString *, NSString *> *)method
                                  block:(void (^)(NSDictionary * _Nullable action, NSError * _Nullable error))block;

/** 5.6 验证后继续开通。otp 传验证码；其他方式传 nil，在打开 url 后调用｜Resume provisioning after verification. Pass the code for otp. Pass nil for other methods, after opening the url */
- (void)fbPayResumeProvisionWithCode:(nullable NSString *)code card:(FBPayCard *)card block:(FBPayCardEntryBlock)block;

/** 5.7 完成添卡。cards 传包含新卡的完整列表，同步给手表后通知添卡成功。默认卡由 App 用 isDefault 指定，没有指定时保留账户现有的默认卡，SDK 不会自动选｜Finish. Pass the full list including the new card. It is synced to the watch before the watch is told the card was added. The app chooses the default card with isDefault. If none is marked, the current default in the account is kept; the SDK never picks one */
- (void)fbPayFinishAddCardWithCards:(NSArray<FBPayCard *> *)cards block:(FBPayResultBlock)block;

/** 中途结束添卡。用户主动退出传 YES，添卡失败传 NO。正在等待的验证会立即结束，并回调取消错误｜End adding a card early. Pass YES when the user quits, NO when adding failed. A verification still in progress ends at once with a cancellation error */
- (void)fbPayStopAddCardCancelled:(BOOL)cancelled block:(FBPayResultBlock)block;


#pragma mark - 6. 卡片管理｜Manage cards
/** 修改昵称、默认卡、冻结状态或顺序后，传完整列表同步给手表｜Sync the full list to the watch after changing a nickname, the default card, freeze state or the order */
- (void)fbPaySyncCards:(NSArray<FBPayCard *> *)cards block:(FBPayResultBlock)block;

/** 删除一张卡：先删云端和安全单元，再删手表上的卡，手表确认后回调成功。card 没有 referenceNumber 时不做处理，直接返回成功｜Delete one card from the cloud and secure element, then from the watch. Succeeds once the watch confirms. Does nothing and succeeds when card has no referenceNumber */
- (void)fbPayDeleteCard:(FBPayCard *)card block:(FBPayResultBlock)block;

/** 清除这只手表上的全部卡片，保留设备关联｜Delete all cards on this watch. The watch stays linked */
- (void)fbPayClearCardsWithBlock:(FBPayResultBlock)block;


#pragma mark - 7. 解除关联与退出｜Unlink and sign out
/** 解除手表与支付账号的关联，并执行云端返回的删除脚本。再次添卡时会重新注册｜Unlink the watch from the payment account and run the delete scripts returned by the cloud. The watch is registered again the next time a card is added */
- (void)fbPayUnlinkDeviceWithBlock:(FBPayResultBlock)block;

/** 退出支付账号｜Sign out of the payment account */
- (void)fbPayLogoutWithBlock:(FBPayResultBlock)block;

@end

NS_ASSUME_NONNULL_END
