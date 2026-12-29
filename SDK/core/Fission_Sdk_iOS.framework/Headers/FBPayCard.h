//
//  FBPayCard.h
//  Fission_Sdk_iOS
//
//  Created by LINWEAR on 2026-11-24.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/**
 支付卡片｜Payment card
 */
@interface FBPayCard : NSObject

/**
 槽位，1到6，由手机按列表顺序分配｜Slot, 1 to 6, assigned by the phone in list order
 */
@property (nonatomic, assign) NSInteger slot;

/**
 脱敏卡号，不能为空。手表最多显示19字节（UTF-8），超出时 SDK 自动截断并保留结尾，逗号会去掉｜Masked card number, required. The watch takes up to 19 UTF-8 bytes; the SDK trims longer text from the start, keeping the end, and removes commas
 */
@property (nonatomic, copy) NSString *maskedPan;

/**
 昵称。手表最多显示20字节（UTF-8，约6个汉字），超出时 SDK 下发前自动截断，App 里仍是完整昵称｜Nickname. The watch takes up to 20 UTF-8 bytes; the SDK trims longer text before sending. The app keeps the full nickname
 */
@property (nonatomic, copy, nullable) NSString *nickname;

/**
 卡组织｜Card network
 */
@property (nonatomic, assign) FB_PAYBANKTYPE bankType;

/**
 有效期月份，1到12｜Expiry month, 1 to 12
 */
@property (nonatomic, assign) NSInteger expiryMonth;

/**
 有效期年份，0到99。28表示2028年｜Expiry year, 0 to 99. 28 means 2028
 */
@property (nonatomic, assign) NSInteger expiryYear;

/**
 是否默认卡。同一时刻最多一张｜Whether this is the default card. At most one card at a time
 */
@property (nonatomic, assign) BOOL isDefault;

/**
 是否冻结。冻结后手表置灰且不能支付。账户状态为 Suspended 时为 YES｜Whether the card is frozen. A frozen card is greyed out on the watch and cannot pay. YES when the account status is Suspended
 */
@property (nonatomic, assign) BOOL isFrozen;

/**
 英飞凌返回的卡片状态，例如 Active、Suspended、Pending。Pending 表示还没有开通完成，不能支付，不会设为默认卡，也不下发到手表，可以删除｜Card status returned by Infineon, such as Active, Suspended or Pending. A Pending card is not fully provisioned: it cannot pay, is never the default and is not sent to the watch. It can be deleted
 */
@property (nonatomic, copy, nullable) NSString *status;

/**
 英飞凌返回的开通结论，例如 APPROVED、REQUIRE_ADDITIONAL_AUTHENTICATION。status 是 Pending 且这里不是 APPROVED 时，持卡人还没有完成验证，可以调 fbPayContinuePendingCard:block: 继续。不下发到手表｜Provisioning decision returned by Infineon, such as APPROVED or REQUIRE_ADDITIONAL_AUTHENTICATION. When status is Pending and this is not APPROVED, the cardholder has not been verified yet; continue with fbPayContinuePendingCard:block:. Not sent to the watch
 */
@property (nonatomic, copy, nullable) NSString *cardDecision;

/**
 安全单元参考号。不下发到手表｜Secure element reference number. Not sent to the watch
 */
@property (nonatomic, copy, nullable) NSString *referenceNumber;

/**
 卡组织类型，例如 MDES、VTS。不下发到手表｜Card scheme, such as MDES or VTS. Not sent to the watch
 */
@property (nonatomic, copy, nullable) NSString *scheme;

@end

NS_ASSUME_NONNULL_END
