//
//  FBPayCardUIConfig.h
//  Fission_Sdk_iOS
//
//  Created by LINWEAR on 2026-12-14.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/** 输入框颜色。四个颜色都要填。 */
@interface FBPayCardUIFieldColors : NSObject
@property (nonatomic, strong, nullable) UIColor *borderColor;
@property (nonatomic, strong, nullable) UIColor *placeholderColor;
@property (nonatomic, strong, nullable) UIColor *labelColor;
@property (nonatomic, strong, nullable) UIColor *errorColor;
@end

/** 按钮颜色。三个颜色都要填。 */
@interface FBPayCardUIButtonColors : NSObject
@property (nonatomic, strong, nullable) UIColor *fillColor;
@property (nonatomic, strong, nullable) UIColor *titleColor;
@property (nonatomic, strong, nullable) UIColor *borderColor;
@end

/** 录卡页颜色。字段、背景和两个按钮都要填。 */
@interface FBPayCardUIColorConfig : NSObject
@property (nonatomic, strong, nullable) FBPayCardUIFieldColors *fields;
@property (nonatomic, strong, nullable) UIColor *backgroundColor;
@property (nonatomic, strong, nullable) FBPayCardUIButtonColors *primaryButton;
@property (nonatomic, strong, nullable) FBPayCardUIButtonColors *secondaryButton;
@end

/** 录卡页文案。除了 CVV 和标题，其余都要填。CVV 默认是 CVV / ***。标题为空则用 SDK 默认标题。 */
@interface FBPayCardUIInputConfig : NSObject
@property (nonatomic, copy, nullable) NSString *cardNumberText;
@property (nonatomic, copy, nullable) NSString *cardHolderNameText;
@property (nonatomic, copy, nullable) NSString *cardHolderNameHint;
@property (nonatomic, copy, nullable) NSString *cardExpiryText;
@property (nonatomic, copy, nullable) NSString *cardExpiryHint;
@property (nonatomic, copy, nullable) NSString *addCardButtonText;
@property (nonatomic, copy, nullable) NSString *cancelButtonText;
@property (nonatomic, copy) NSString *cvvText;
@property (nonatomic, copy) NSString *cvvHint;
@property (nonatomic, copy, nullable) NSString *screenTitle;
@end

/** 字段校验文案。六个都要填。 */
@interface FBPayCardUIFieldValidation : NSObject
@property (nonatomic, copy, nullable) NSString *cardNumberRequired;
@property (nonatomic, copy, nullable) NSString *cardholderNameRequired;
@property (nonatomic, copy, nullable) NSString *expiryDateRequired;
@property (nonatomic, copy, nullable) NSString *cvvRequired;
@property (nonatomic, copy, nullable) NSString *invalidCvv;
@property (nonatomic, copy, nullable) NSString *invalidExpiry;
@end

/** 错误提示。四条文案都要填。字段校验可以不填，不填则用 SDK 默认。 */
@interface FBPayCardUIErrorConfig : NSObject
@property (nonatomic, copy, nullable) NSString *promptTitle;
@property (nonatomic, copy, nullable) NSString *luhnCheckMessage;
@property (nonatomic, copy, nullable) NSString *unsupportedCardMessage;
@property (nonatomic, copy, nullable) NSString *buttonText;
@property (nonatomic, strong, nullable) FBPayCardUIFieldValidation *fieldValidation;
@end

/** 录卡页配置。颜色、文案、错误提示都可以单独不填。 */
@interface FBPayCardUIConfig : NSObject
@property (nonatomic, strong, nullable) FBPayCardUIColorConfig *colors;
@property (nonatomic, strong, nullable) FBPayCardUIInputConfig *input;
@property (nonatomic, strong, nullable) FBPayCardUIErrorConfig *errors;
@end

NS_ASSUME_NONNULL_END
