//
//  CPicZipApi.hpp
//  SCompressLib
//
//  Created by l30037444 on 2023/10/26.
//
//  Pure C ABI boundary between the Swift wrapper and the C++ compression core.
//  Keeping this interface free of C++ / Swift-interop types (swift::Array, the
//  generated -Swift.h, C++ classes) decouples the core from Swift/Xcode
//  toolchain changes: upgrading the toolchain should only require a rebuild,
//  not source changes here.
//

#ifndef CPicZipApi_hpp
#define CPicZipApi_hpp

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

// Parameters for a compression request. Every channel buffer must contain
// exactly channelLen bytes, and channelLen must equal width * height.
typedef struct SCompressCParam {
    int id;
    int width;
    int height;
    int stride;
    int pixelFormat; // 0-- RGB888, 1-- ARGB8888, 2-- RGB565
    int tileWidth;   // TILE: 4-- 4x4, 6-- 6x4, 8-- 8x4, 16-- 16x4
    int modeAlpha;   // 0-- A_BYPASS, 1-- A_MERGE, 2-- A_SEPARATE, 3-- A_CONST, 4-- A_BINARY
    int modeRgb;     // 0-- RGB_BYPASS, 1-- RGB_ASTC, 2-- RGB_TABLE, 3-- RGB_CONST, 4-- RGB_BINARY
    int cmpMode;
    const uint8_t *redChannel;
    const uint8_t *greenChannel;
    const uint8_t *blueChannel;
    const uint8_t *alphaChannel;
    int channelLen;  // length of each channel buffer; must equal width * height
} SCompressCParam;

// Invoked once per produced bitstream. data/len is the compressed payload
// (image header + bitstream). The buffer is only valid during the call — the
// callback must copy anything it needs to keep.
typedef void (*SCompressResultCb)(void *ctx, int id, int state,
                                  int tileWidth,
                                  const uint8_t *data, int len);

// Invoked once with the reconstructed channels. Buffers are only valid during
// the call. channelLen == width * height.
typedef void (*SDecompressResultCb)(void *ctx, int id, int state,
                                    int width, int height, int format,
                                    const uint8_t *red, const uint8_t *green,
                                    const uint8_t *blue, const uint8_t *alpha,
                                    int channelLen);

// Both return 0 on success, non-zero on failure (invalid args / core failure).
int SCompress_Compress(const SCompressCParam *param,
                       SCompressResultCb cb, void *ctx);
int SCompress_Decompress(int id, const uint8_t *fileBuffer, int buffLen,
                         SDecompressResultCb cb, void *ctx);

#ifdef __cplusplus
}
#endif

#endif /* CPicZipApi_hpp */
