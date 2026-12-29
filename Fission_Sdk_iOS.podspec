Pod::Spec.new do |spec|
  spec.name         = 'Fission_Sdk_iOS'
  spec.version      = '4.0.0'
  spec.summary      = 'Fission智能手表SDK for iOS'
  spec.description  = 'Fission 智能手表 iOS 框架，负责与手表设备通信等功能的封装｜iOS framework for Fission smart watch communication.'
  spec.homepage     = "https://github.com/linwear/Fission_Sdk_iOS/tree/#{spec.version}"
  spec.license      = 'MIT'
  spec.author       = { 'wsr1949' => '921903719@qq.com' }
  spec.platform     = :ios, '16.0'
  spec.source       = { :git => 'https://github.com/linwear/Fission_Sdk_iOS.git', :tag => spec.version.to_s }

  spec.default_subspecs = 'Core', 'RTK', 'HS'
  spec.pod_target_xcconfig = { 'OTHER_LDFLAGS' => '$(inherited) -ObjC' }

  spec.subspec 'Core' do |s|
    s.frameworks           = 'Foundation', 'CoreBluetooth'
    s.vendored_frameworks  = 'SDK/core/Fission_Sdk_iOS.framework'
    s.dependency             'Protobuf', '~> 3.29'
  end

  spec.subspec 'RTK' do |s|
    s.dependency             'Fission_Sdk_iOS/Core'
    s.dependency             'Fission_Sdk_iOS/RTK_libs'
  end

  spec.subspec 'HS' do |s|
    s.dependency             'Fission_Sdk_iOS/Core'
    s.dependency             'Fission_Sdk_iOS/HS_libs'
  end

  spec.subspec 'Pay' do |s|
    s.dependency             'Fission_Sdk_iOS/Core'
    s.dependency             'Fission_Sdk_iOS/Pay_libs'
  end

  spec.subspec 'RTK_libs' do |s|
    s.vendored_frameworks  = 'SDK/rtk/RTKOTASDK.xcframework',
                             'SDK/rtk/RTKLEFoundation.xcframework',
                             'SDK/rtk/RTKRealChatConnection.xcframework',
                             'SDK/rtk/RTKAudioStreaming.xcframework',
                             'SDK/rtk/libRTKCompression.xcframework'
  end

  spec.subspec 'HS_libs' do |s|
    s.vendored_frameworks  = 'SDK/hs/SCompressLib.framework',
                             'SDK/hs/opus.framework',
                             'SDK/hs/FFmpeg/libavutil.xcframework',
                             'SDK/hs/FFmpeg/libswresample.xcframework',
                             'SDK/hs/FFmpeg/libswscale.xcframework',
                             'SDK/hs/FFmpeg/libavcodec.xcframework',
                             'SDK/hs/FFmpeg/libavformat.xcframework',
                             'SDK/hs/FFmpeg/libavfilter.xcframework',
                             'SDK/hs/FFmpeg/libavdevice.xcframework',
                             'SDK/hs/FFmpeg/ffmpegkit.xcframework',
                             'SDK/hs/slm_remote_iOS.framework'
  end

  spec.subspec 'Pay_libs' do |s|
    s.vendored_frameworks  = 'SDK/pay/SecoraWalletSDK.framework',
                             'SDK/pay/SecoraWearableSDK.framework',
                             'SDK/pay/SecoraBleSDK.framework',
                             'SDK/pay/SecoraNfcSDK.framework',
                             'SDK/pay/iWearable.framework'
  end
end
