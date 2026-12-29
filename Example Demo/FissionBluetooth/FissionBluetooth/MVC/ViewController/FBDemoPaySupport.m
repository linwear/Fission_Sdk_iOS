//
//  FBDemoPaySupport.m
//  FissionBluetooth
//

#import "FBDemoPaySupport.h"
#import <FirebaseCore/FirebaseCore.h>
#import <FirebaseMessaging/FirebaseMessaging.h>

NSString *const FBDemoPayStoreKey = @"FBDemoPayCards";
BOOL FBDemoPaySignedIn = NO;
NSString *const FBDemoPaySignedOutNotification = @"FBDemoPaySignedOutNotification";
static NSString *const FBDemoPayTopicsKey = @"FBDemoPayPushTopics";

static void FBDemoPayMarkTopic(NSString *topic, BOOL subscribed) {
    NSMutableArray<NSString *> *topics = [[NSUserDefaults.standardUserDefaults stringArrayForKey:FBDemoPayTopicsKey] ?: @[] mutableCopy];
    [topics removeObject:topic];
    if (subscribed) [topics addObject:topic];
    [NSUserDefaults.standardUserDefaults setObject:topics forKey:FBDemoPayTopicsKey];
}

static void FBDemoPayUnsubscribe(NSString *topic) {
    FBDemoPayMarkTopic(topic, NO);
    [[FIRMessaging messaging] unsubscribeFromTopic:topic completion:^(NSError * _Nullable error) {
        FBLog(@"[FBPay] unsubscribe %@ %@", topic, error.localizedDescription ?: @"ok");
    }];
}

void FBDemoPaySyncPushTopics(BOOL renew) {
    if (![FIRApp defaultApp]) return;
    NSArray<NSString *> *wanted = [FBPayCommand fbPayPushTopics];
    if (!wanted.count) return;
    NSArray<NSString *> *saved = [NSUserDefaults.standardUserDefaults stringArrayForKey:FBDemoPayTopicsKey] ?: @[];
    for (NSString *topic in saved) {
        if (![wanted containsObject:topic]) FBDemoPayUnsubscribe(topic);
    }
    for (NSString *topic in wanted) {
        if (!renew && [saved containsObject:topic]) continue;
        // 先记下再订阅，还没返回就退出登录时也能取消。失败时去掉记录，下次再订阅。
        FBDemoPayMarkTopic(topic, YES);
        [[FIRMessaging messaging] subscribeToTopic:topic completion:^(NSError * _Nullable error) {
            FBLog(@"[FBPay] subscribe %@ %@", topic, error.localizedDescription ?: @"ok");
            if (!error) return;
            GCD_MAIN_QUEUE(^{
                FBDemoPayMarkTopic(topic, NO);
            });
        }];
    }
}

void FBDemoPayClearPushTopics(void) {
    if (![FIRApp defaultApp]) return;
    for (NSString *topic in [NSUserDefaults.standardUserDefaults stringArrayForKey:FBDemoPayTopicsKey]) {
        FBDemoPayUnsubscribe(topic);
    }
}

UIColor *FBDemoPayColor(FB_PAYBANKTYPE bank) {
    if (bank == FB_PAYBANKTYPE_VISA) return COLOR_HEX(0x1A4FD8, 1);
    if (bank == FB_PAYBANKTYPE_MASTERCARD) return COLOR_HEX(0xE36A12, 1);
    return COLOR_HEX(0x243044, 1);
}

NSString *FBDemoPayBankName(FB_PAYBANKTYPE bank) {
    if (bank == FB_PAYBANKTYPE_VISA) return @"Visa";
    if (bank == FB_PAYBANKTYPE_MASTERCARD) return @"Mastercard";
    return LWLocalizbleString(@"Bank Card");
}

UIButton *FBDemoPayActionButton(NSString *title, id target, SEL action) {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    button.backgroundColor = BlueColor;
    button.layer.cornerRadius = 24;
    button.titleLabel.font = FONTBOLD(16);
    [button setTitle:title forState:UIControlStateNormal];
    [button setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    [button addTarget:target action:action forControlEvents:UIControlEventTouchUpInside];
    return button;
}

UIAlertController *FBDemoPayAskTransfer(UIViewController *controller, void (^answer)(BOOL confirmed)) {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:LWLocalizbleString(@"Prompt") message:LWLocalizbleString(@"This watch is linked to another payment account. Moving it here deletes that account's cards and the payment password on this watch. Continue?") preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:LWLocalizbleString(@"Cancel") style:UIAlertActionStyleCancel handler:^(UIAlertAction * _Nonnull action) {
        answer(NO);
    }]];
    [alert addAction:[UIAlertAction actionWithTitle:LWLocalizbleString(@"Move Watch") style:UIAlertActionStyleDestructive handler:^(UIAlertAction * _Nonnull action) {
        answer(YES);
    }]];
    [controller presentViewController:alert animated:YES completion:nil];
    return alert;
}

void FBDemoPayAssignSlots(NSArray<FBPayCard *> *cards) {
    NSInteger slot = 1;
    for (FBPayCard *card in cards) {
        card.slot = slot++;
    }
}

NSDictionary *FBDemoPayDictionary(FBPayCard *card) {
    return @{
        @"maskedPan": card.maskedPan ?: @"",
        @"nickname": card.nickname ?: @"",
        @"bankType": @(card.bankType),
        @"expiryMonth": @(card.expiryMonth),
        @"expiryYear": @(card.expiryYear),
        @"isDefault": @(card.isDefault),
        @"isFrozen": @(card.isFrozen),
        @"slot": @(card.slot),
        @"referenceNumber": card.referenceNumber ?: @"",
        @"scheme": card.scheme ?: @"",
        @"status": card.status ?: @"",
        @"cardDecision": card.cardDecision ?: @"",
    };
}

FBPayCard *FBDemoPayCard(NSDictionary *raw) {
    FBPayCard *card = FBPayCard.new;
    card.maskedPan = raw[@"maskedPan"] ?: @"";
    card.nickname = raw[@"nickname"];
    card.bankType = [raw[@"bankType"] integerValue];
    card.expiryMonth = [raw[@"expiryMonth"] integerValue];
    card.expiryYear = [raw[@"expiryYear"] integerValue];
    card.isDefault = [raw[@"isDefault"] boolValue];
    card.isFrozen = [raw[@"isFrozen"] boolValue];
    card.slot = [raw[@"slot"] integerValue];
    card.referenceNumber = raw[@"referenceNumber"];
    card.scheme = raw[@"scheme"];
    card.status = raw[@"status"];
    card.cardDecision = raw[@"cardDecision"];
    return card;
}

BOOL FBDemoPayIsPending(FBPayCard *card) {
    return card.status.length && [card.status caseInsensitiveCompare:@"Pending"] == NSOrderedSame;
}

BOOL FBDemoPayNeedsVerification(FBPayCard *card) {
    if (!FBDemoPayIsPending(card)) return NO;
    return !card.cardDecision.length || [card.cardDecision caseInsensitiveCompare:@"APPROVED"] != NSOrderedSame;
}

BOOL FBDemoPaySameCard(FBPayCard *left, FBPayCard *right) {
    if (left.referenceNumber.length && right.referenceNumber.length) return [left.referenceNumber isEqualToString:right.referenceNumber];
    return [left.maskedPan isEqualToString:right.maskedPan];
}

FBPayCard *FBDemoPayCloneCard(FBPayCard *card) {
    return card ? FBDemoPayCard(FBDemoPayDictionary(card)) : nil;
}

NSString *FBDemoPayStoreKeyForDevice(NSString *deviceName) {
    NSString *name = [deviceName stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    if (!name.length) return FBDemoPayStoreKey;
    return [FBDemoPayStoreKey stringByAppendingFormat:@"_%@", name];
}

NSArray<FBPayCard *> *FBDemoPayCardsFromStore(NSArray *stored) {
    NSMutableArray<FBPayCard *> *cards = NSMutableArray.array;
    for (NSDictionary *raw in stored) {
        if ([raw isKindOfClass:NSDictionary.class]) [cards addObject:FBDemoPayCard(raw)];
    }
    return cards;
}

NSArray<FBPayCard *> *FBDemoPayStoredCards(NSString *deviceName) {
    NSArray *stored = [NSUserDefaults.standardUserDefaults arrayForKey:FBDemoPayStoreKeyForDevice(deviceName)];
    NSArray<FBPayCard *> *cards = FBDemoPayCardsFromStore(stored);
    if (cards.count) return cards;
    return FBDemoPayCardsFromStore([NSUserDefaults.standardUserDefaults arrayForKey:FBDemoPayStoreKey]);
}

void FBDemoPaySaveCards(NSArray<FBPayCard *> *cards, NSString *deviceName) {
    NSMutableArray *raw = NSMutableArray.array;
    for (FBPayCard *card in cards) {
        [raw addObject:FBDemoPayDictionary(card)];
    }
    [NSUserDefaults.standardUserDefaults setObject:raw forKey:FBDemoPayStoreKeyForDevice(deviceName)];
}

NSArray<FBPayCard *> *FBDemoPayMergeDisplay(NSArray<FBPayCard *> *cards, NSArray<FBPayCard *> *cached) {
    NSMutableArray<FBPayCard *> *merged = NSMutableArray.array;
    for (FBPayCard *card in cards) {
        FBPayCard *copy = FBDemoPayCloneCard(card);
        for (FBPayCard *old in cached) {
            BOOL sameRef = copy.referenceNumber.length && [copy.referenceNumber isEqualToString:old.referenceNumber];
            BOOL samePan = copy.maskedPan.length && [copy.maskedPan isEqualToString:old.maskedPan];
            NSString *copySuffix = copy.maskedPan.length >= 4 ? [copy.maskedPan substringFromIndex:copy.maskedPan.length - 4] : copy.maskedPan;
            NSString *oldSuffix = old.maskedPan.length >= 4 ? [old.maskedPan substringFromIndex:old.maskedPan.length - 4] : old.maskedPan;
            BOOL sameSuffix = copySuffix.length == 4 && [copySuffix isEqualToString:oldSuffix];
            if (!sameRef && !samePan && !sameSuffix) continue;
            if (!copy.nickname.length) copy.nickname = old.nickname;
            if (copy.expiryMonth < 1 || copy.expiryMonth > 12) {
                copy.expiryMonth = old.expiryMonth;
                copy.expiryYear = old.expiryYear;
            }
            break;
        }
        [merged addObject:copy];
    }
    FBDemoPayAssignSlots(merged);
    return merged;
}
