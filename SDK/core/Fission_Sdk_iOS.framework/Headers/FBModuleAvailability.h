//
//  FBModuleAvailability.h
//  Fission_Sdk_iOS
//

#ifndef FBModuleAvailability_h
#define FBModuleAvailability_h

#import <Foundation/Foundation.h>

/*
 FISSION_SDK_HAS_xxx 是编译时判断，只表示编译当前代码时能否找到对应的库。
 SDK 以二进制发布，宿主安装了哪些模块要在运行时用下面的 FBSDKIsXxxAvailable() 判断。
 */

#ifndef FISSION_SDK_HAS_RTK_OTA
#if __has_include(<RTKOTASDK/RTKOTASDK.h>)
#define FISSION_SDK_HAS_RTK_OTA 1
#else
#define FISSION_SDK_HAS_RTK_OTA 0
#endif
#endif

#ifndef FISSION_SDK_HAS_RTK_COMPRESSION
#if __has_include(<rtk_rle.h>)
#define FISSION_SDK_HAS_RTK_COMPRESSION 1
#else
#define FISSION_SDK_HAS_RTK_COMPRESSION 0
#endif
#endif

#ifndef FISSION_SDK_HAS_RTK_AUDIO
#if __has_include(<RTKAudioStreaming/RTKAudioStreaming-Swift.h>) || __has_include(<RTKAudioStreaming/RTKAudioStreaming.h>)
#define FISSION_SDK_HAS_RTK_AUDIO 1
#else
#define FISSION_SDK_HAS_RTK_AUDIO 0
#endif
#endif

#ifndef FISSION_SDK_HAS_HS_SCOMPRESS
#if __has_include(<SCompressLib/SCompressLib-Swift.h>) || __has_include(<SCompressLib/SCompressLib.h>)
#define FISSION_SDK_HAS_HS_SCOMPRESS 1
#else
#define FISSION_SDK_HAS_HS_SCOMPRESS 0
#endif
#endif

#ifndef FISSION_SDK_HAS_HS_OPUS
#if __has_include(<opus/opus.h>)
#define FISSION_SDK_HAS_HS_OPUS 1
#else
#define FISSION_SDK_HAS_HS_OPUS 0
#endif
#endif

#ifndef FISSION_SDK_HAS_HS_FFMPEG
#if __has_include(<ffmpegkit/FFmpegKit.h>)
#define FISSION_SDK_HAS_HS_FFMPEG 1
#else
#define FISSION_SDK_HAS_HS_FFMPEG 0
#endif
#endif

#ifndef FISSION_SDK_HAS_PAY
#if __has_include(<SecoraWalletSDK/SecoraWalletSDK-Swift.h>) || __has_include(<SecoraWearableSDK/SecoraWearableSDK-Swift.h>)
#define FISSION_SDK_HAS_PAY 1
#else
#define FISSION_SDK_HAS_PAY 0
#endif
#endif

#ifndef FISSION_SDK_HAS_HS_SLM
#if __has_include(<slm_remote_iOS/slm_remote_iOS.h>)
#define FISSION_SDK_HAS_HS_SLM 1
#else
#define FISSION_SDK_HAS_HS_SLM 0
#endif
#endif

/// 运行时判断：宿主是否安装了 RTK 模块（瑞昱原厂 OTA）
static inline BOOL FBSDKIsRTKOTAAvailable(void) {
    return NSClassFromString(@"RTKDFUUpgradeGATT") != nil;
}

/// 运行时判断：宿主是否安装了 RTK 模块（瑞昱音频流服务）
static inline BOOL FBSDKIsRTKAudioAvailable(void) {
    return NSClassFromString(@"RTKProfileConnectionManager") != nil
        && NSClassFromString(@"RTKRealChatConnection.RealChatPeripheralConnection") != nil;
}

/// 运行时判断：宿主是否安装了 HS 模块（FFmpeg 音视频处理）
static inline BOOL FBSDKIsFFmpegAvailable(void) {
    return NSClassFromString(@"FFmpegKit") != nil;
}

static inline BOOL FBSDKIsHSCompressAvailable(void) {
    return FISSION_SDK_HAS_HS_SCOMPRESS != 0;
}

/// 运行时判断：宿主是否安装了 Pay 模块
static inline BOOL FBSDKIsPayAvailable(void) {
    return NSClassFromString(@"SecoraWalletSDK.AuthManager") != nil
        && NSClassFromString(@"SecoraWearableSDK.CommandAPDU") != nil
        && NSClassFromString(@"SecoraBleSDK.BluetoothManager") != nil;
}

#endif /* FBModuleAvailability_h */