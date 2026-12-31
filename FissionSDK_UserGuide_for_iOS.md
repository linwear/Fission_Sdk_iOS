# Fission Smart Wearable Products SDK Instructions (iOS)

[简体中文](iOS版FissionSDK用户指南.md)｜English

Applies to: Fission_Sdk_iOS **4.0.0** (Build **20261229001**)

> Preface: The SDK expects you to understand the basic concepts of BLE (Bluetooth Low Energy) and to be proficient with Apple's Bluetooth framework CoreBluetooth.

> Declarations and comments in the code blocks come from the SDK headers, with comments written as "中文｜English". If this document and the headers differ, the headers prevail.

**Contents**

- [Update Record](#update-record)
- [Environmental Requirements](#environmental-requirements)
- [Import SDK](#import-sdk)
  - [Check whether a module is integrated](#check-whether-a-module-is-integrated)
- [Set Bluetooth background mode](#set-bluetooth-background-mode)
- [Set privacy permissions](#set-privacy-permissions)
- [Get started, import the header file](#get-started-import-the-header-file)
- [Fixed Process Description](#fixed-process-description)
- [Bluetooth manager API（FBBluetoothManager）](#bluetooth-manager-apifbbluetoothmanager)
  <details><summary>Show 21 items</summary>

  - [Properties](#properties)
  - [SDK version number](#sdk-version-number)
  - [SDK Build version number](#sdk-build-version-number)
  - [Bluetooth status change callback method](#bluetooth-status-change-callback-method)
  - [Device found callback method](#device-found-callback-method)
  - [Callback method for device connection success / failure](#callback-method-for-device-connection-success--failure)
  - [Device disconnection callback method](#device-disconnection-callback-method)
  - [Bluetooth system error callback method](#bluetooth-system-error-callback-method)
  - [Get Bluetooth status](#get-bluetooth-status)
  - [Start scanning device](#start-scanning-device)
  - [Stop scanning peripherals](#stop-scanning-peripherals)
  - [Connect to a device](#connect-to-a-device)
  - [Disconnect the device and choose whether to clear the connection history](#disconnect-the-device-and-choose-whether-to-clear-the-connection-history)
  - [Gets the currently connected device](#gets-the-currently-connected-device)
  - [Gets the name of the currently connected device](#gets-the-name-of-the-currently-connected-device)
  - [Gets the MAC address of the currently connected device](#gets-the-mac-address-of-the-currently-connected-device)
  - [Whether the device is connected](#whether-the-device-is-connected)
  - [Whether the device is initialized (commands can be sent after initialization)](#whether-the-device-is-initialized-commands-can-be-sent-after-initialization)
  - [Try to restore the last connection (managed by the SDK, normally no need to call it)](#try-to-restore-the-last-connection-managed-by-the-sdk-normally-no-need-to-call-it)
  - [Get whether the command queue is currently idle](#get-whether-the-command-queue-is-currently-idle)
  - [Callback when the command queue is idle](#callback-when-the-command-queue-is-idle)

  </details>

- [Device capability flags（FBFirmwareVersionObject）](#device-capability-flagsfbfirmwareversionobject)
- [Basic control and query API（FBAtCommand）](#basic-control-and-query-apifbatcommand)
  <details><summary>Show 78 items</summary>

  - [Get device power information](#get-device-power-information)
  - [Get device version information](#get-device-version-information)
  - [Get protocol version information](#get-protocol-version-information)
  - [Get the device MTU value](#get-the-device-mtu-value)
  - [Reply device MTU value](#reply-device-mtu-value)
  - [Set the current system type](#set-the-current-system-type)
  - [Get UTC time](#get-utc-time)
  - [Get the time zone](#get-the-time-zone)
  - [Synchronize UTC time](#synchronize-utc-time)
  - [Set time zone](#set-time-zone)
  - [Set system time (Synchronize UTC time + Set time zone)](#set-system-time-synchronize-utc-time--set-time-zone)
  - [Set the time display mode](#set-the-time-display-mode)
  - [Set language](#set-language)
  - [Set distance unit](#set-distance-unit)
  - [Set the vibration reminder switch](#set-the-vibration-reminder-switch)
  - [Set the switch to turn on the screen by raising your wrist](#set-the-switch-to-turn-on-the-screen-by-raising-your-wrist)
  - [Enter/exit camera mode](#enterexit-camera-mode)
  - [Turn on/off data stream](#turn-onoff-data-stream)
  - [Set the heart rate switch](#set-the-heart-rate-switch)
  - [Switch low-speed/high-speed connection](#switch-low-speedhigh-speed-connection)
  - [Receive the callback when the device takes a photo](#receive-the-callback-when-the-device-takes-a-photo)
  - [Find the device from the phone](#find-the-device-from-the-phone)
  - [Receive the callback that the device is confirmed to be found](#receive-the-callback-that-the-device-is-confirmed-to-be-found)
  - [Confirm that the phone is found](#confirm-that-the-phone-is-found)
  - [Receive the callback that the device is looking for the phone](#receive-the-callback-that-the-device-is-looking-for-the-phone)
  - [Receive the callback that the device stops looking for the phone](#receive-the-callback-that-the-device-stops-looking-for-the-phone)
  - [Receive the callback of successful Bluetooth pairing](#receive-the-callback-of-successful-bluetooth-pairing)
  - [Reboot the device](#reboot-the-device)
  - [Restore factory settings](#restore-factory-settings)
  - [Soft shutdown](#soft-shutdown)
  - [Start OTA upgrade mode](#start-ota-upgrade-mode)
  - [Security confirmation](#security-confirmation)
  - [Start/Exit Self-Test Mode](#startexit-self-test-mode)
  - [Clear user information](#clear-user-information)
  - [Clear activity data](#clear-activity-data)
  - [Set the device to actively disconnect](#set-the-device-to-actively-disconnect)
  - [Interface jump test](#interface-jump-test)
  - [Set female physiological state](#set-female-physiological-state)
  - [Get unused reminder/alarm clock ID](#get-unused-reminderalarm-clock-id)
  - [Enable/exit sprint mode](#enableexit-sprint-mode)
  - [Listen for device location requests](#listen-for-device-location-requests)
  - [OTA type notification](#ota-type-notification)
  - [Enter/Exit production mode](#enterexit-production-mode)
  - [Listen for function status changes on the device](#listen-for-function-status-changes-on-the-device)
  - [Set temperature unit](#set-temperature-unit)
  - [Get the screen-on duration](#get-the-screen-on-duration)
  - [Set the screen-on duration](#set-the-screen-on-duration)
  - [Switch to the specified watch face](#switch-to-the-specified-watch-face)
  - [Set vibration feedback](#set-vibration-feedback)
  - [Get the current binding status of the device](#get-the-current-binding-status-of-the-device)
  - [Request to bind the device](#request-to-bind-the-device)
  - [Request to unbind the device](#request-to-unbind-the-device)
  - [Get resting heart rate for the day](#get-resting-heart-rate-for-the-day)
  - [Get the specified prompt function](#get-the-specified-prompt-function)
  - [Set the specified prompt function](#set-the-specified-prompt-function)
  - [Get the current exercise state](#get-the-current-exercise-state)
  - [Synchronize the GPS motion status from the app to the device](#synchronize-the-gps-motion-status-from-the-app-to-the-device)
  - [Listen for GPS motion status changes on the device](#listen-for-gps-motion-status-changes-on-the-device)
  - [Timed heart rate detection switch setting](#timed-heart-rate-detection-switch-setting)
  - [Timed blood oxygen detection switch setting](#timed-blood-oxygen-detection-switch-setting)
  - [Timed blood pressure detection switch setting](#timed-blood-pressure-detection-switch-setting)
  - [Timed mental stress detection switch setting](#timed-mental-stress-detection-switch-setting)
  - [Timed blood glucose detection switch setting](#timed-blood-glucose-detection-switch-setting)
  - [Timed blood component detection switch setting](#timed-blood-component-detection-switch-setting)
  - [Get call audio switch status](#get-call-audio-switch-status)
  - [Set call audio switch status](#set-call-audio-switch-status)
  - [Get the status of the multimedia audio switch](#get-the-status-of-the-multimedia-audio-switch)
  - [Set the status of the multimedia audio switch](#set-the-status-of-the-multimedia-audio-switch)
  - [Get unused schedule information ID](#get-unused-schedule-information-id)
  - [Set volume gain compensation](#set-volume-gain-compensation)
  - [GPS sports parameter settings (compatible with double-precision sports positioning records)](#gps-sports-parameter-settings-compatible-with-double-precision-sports-positioning-records)
  - [Set the offline voice wake-up switch](#set-the-offline-voice-wake-up-switch)
  - [Set the flashlight switch](#set-the-flashlight-switch)
  - [Get the built-in dial switch mask](#get-the-built-in-dial-switch-mask)
  - [Set the built-in dial switch mask](#set-the-built-in-dial-switch-mask)
  - [Start/close a game](#startclose-a-game)
  - [Barometric pressure calibration](#barometric-pressure-calibration)
  - [Set the device to vibrate once](#set-the-device-to-vibrate-once)

  </details>

- [Record and report synchronization API（FBBgCommand）](#record-and-report-synchronization-apifbbgcommand)
  <details><summary>Show 96 items</summary>

  - [Get device hardware information](#get-device-hardware-information)
  - [Get real-time measurement data of the day](#get-real-time-measurement-data-of-the-day)
  - [Get real-time statistics report of current sleep](#get-real-time-statistics-report-of-current-sleep)
  - [Get the current real-time sleep state record](#get-the-current-real-time-sleep-state-record)
  - [Get daily activity statistics report](#get-daily-activity-statistics-report)
  - [Get the hourly activity statistics report](#get-the-hourly-activity-statistics-report)
  - [Get sleep statistics report](#get-sleep-statistics-report)
  - [Get sleep status record](#get-sleep-status-record)
  - [Get the list of device motion types](#get-the-list-of-device-motion-types)
  - [Get list of exercise records](#get-list-of-exercise-records)
  - [Get sports statistics report](#get-sports-statistics-report)
  - [Get heart rate records](#get-heart-rate-records)
  - [Get pedometer records](#get-pedometer-records)
  - [Get blood oxygen records](#get-blood-oxygen-records)
  - [Get blood pressure records](#get-blood-pressure-records)
  - [Get exercise details record](#get-exercise-details-record)
  - [Get sports statistics report + sports details record](#get-sports-statistics-report--sports-details-record)
  - [Get motion location records](#get-motion-location-records)
  - [Get exercise high-frequency heart rate records (1 time per second)](#get-exercise-high-frequency-heart-rate-records-1-time-per-second)
  - [Get stress records](#get-stress-records)
  - [Get manual measurement data records](#get-manual-measurement-data-records)
  - [Get air pressure records](#get-air-pressure-records)
  - [Get blood component records](#get-blood-component-records)
  - [Get blood glucose record](#get-blood-glucose-record)
  - [Get specified records and reports](#get-specified-records-and-reports)
  - [Get personal user information](#get-personal-user-information)
  - [Set personal user information](#set-personal-user-information)
  - [Get reminder/alarm information](#get-reminderalarm-information)
  - [Set reminder/alarm information](#set-reminderalarm-information)
  - [Get message push switch information](#get-message-push-switch-information)
  - [Set message push switch information](#set-message-push-switch-information)
  - [Get sedentary reminder information](#get-sedentary-reminder-information)
  - [Set sedentary reminder information](#set-sedentary-reminder-information)
  - [Get heart rate level judgment information](#get-heart-rate-level-judgment-information)
  - [Set heart rate level judgment information](#set-heart-rate-level-judgment-information)
  - [Get drinking water reminder information](#get-drinking-water-reminder-information)
  - [Set drinking water reminder information](#set-drinking-water-reminder-information)
  - [Get Do Not Disturb information](#get-do-not-disturb-information)
  - [Set Do Not Disturb information](#set-do-not-disturb-information)
  - [Get heart rate detection information](#get-heart-rate-detection-information)
  - [Set heart rate detection information](#set-heart-rate-detection-information)
  - [Get wrist-raise screen-on information](#get-wrist-raise-screen-on-information)
  - [Set wrist-raise screen-on information](#set-wrist-raise-screen-on-information)
  - [Get sports target information](#get-sports-target-information)
  - [Set sports target information](#set-sports-target-information)
  - [Set today's weather details](#set-todays-weather-details)
  - [Set future weather forecast information](#set-future-weather-forecast-information)
  - [Push the phone location from the app](#push-the-phone-location-from-the-app)
  - [Get female physiological cycle information](#get-female-physiological-cycle-information)
  - [Set female physiological cycle information](#set-female-physiological-cycle-information)
  - [Get abnormal heart rate reminder information](#get-abnormal-heart-rate-reminder-information)
  - [Set abnormal heart rate reminder information](#set-abnormal-heart-rate-reminder-information)
  - [GPS sports interconnection data interaction](#gps-sports-interconnection-data-interaction)
  - [Get contact information (favorite/emergency contacts)](#get-contact-information-favoriteemergency-contacts)
  - [Set contact information (favorite/emergency contacts)](#set-contact-information-favoriteemergency-contacts)
  - [Read off-chip flash data (unexpected restart information, for firmware analysis)](#read-off-chip-flash-data-unexpected-restart-information-for-firmware-analysis)
  - [Request device logs (event-tracking data read from the OTA cache, 60K in total)](#request-device-logs-event-tracking-data-read-from-the-ota-cache-60k-in-total)
  - [Read file data at the specified paths](#read-file-data-at-the-specified-paths)
  - [Get system function switch information](#get-system-function-switch-information)
  - [Set system function switch information](#set-system-function-switch-information)
  - [Push basic AGPS location information (latitude, longitude, UTC)](#push-basic-agps-location-information-latitude-longitude-utc)
  - [Get schedule information](#get-schedule-information)
  - [Set schedule information](#set-schedule-information)
  - [Get system space usage information](#get-system-space-usage-information)
  - [Get list file information](#get-list-file-information)
  - [Delete list file information](#delete-list-file-information)
  - [Read file data (resumable)](#read-file-data-resumable)
  - [Modify the specified file name](#modify-the-specified-file-name)
  - [Get the currently used ringtone information](#get-the-currently-used-ringtone-information)
  - [Set the currently used ringtone information](#set-the-currently-used-ringtone-information)
  - [Get offline voice information](#get-offline-voice-information)
  - [Set device authorization code](#set-device-authorization-code)
  - [Open the payment QR code screen of the AiShan channel Agent on the watch](#open-the-payment-qr-code-screen-of-the-aishan-channel-agent-on-the-watch)
  - [Get snore monitor information](#get-snore-monitor-information)
  - [Set snore monitor information](#set-snore-monitor-information)
  - [Get snore monitor vibration records](#get-snore-monitor-vibration-records)
  - [Get all NFC cards](#get-all-nfc-cards)
  - [Get the activated NFC card](#get-the-activated-nfc-card)
  - [Create NFC clone card](#create-nfc-clone-card)
  - [Set NFC clone card information](#set-nfc-clone-card-information)
  - [Activate NFC card](#activate-nfc-card)
  - [Modify NFC card](#modify-nfc-card)
  - [Create NFC Blank Card](#create-nfc-blank-card)
  - [Disable current NFC card](#disable-current-nfc-card)
  - [Delete all NFC cards](#delete-all-nfc-cards)
  - [Delete NFC card](#delete-nfc-card)
  - [Read NFC card data](#read-nfc-card-data)
  - [Set the watch to NFC card reader mode](#set-the-watch-to-nfc-card-reader-mode)
  - [Read the basic NFC key data (to be cracked remotely)](#read-the-basic-nfc-key-data-to-be-cracked-remotely)
  - [Set the NFC key data (already cracked remotely)](#set-the-nfc-key-data-already-cracked-remotely)
  - [Get blood pressure private mode](#get-blood-pressure-private-mode)
  - [Set blood pressure private mode](#set-blood-pressure-private-mode)
  - [Get blood composition private mode](#get-blood-composition-private-mode)
  - [Set blood composition private mode](#set-blood-composition-private-mode)
  - [Get blood sugar private mode](#get-blood-sugar-private-mode)
  - [Set blood sugar private mode](#set-blood-sugar-private-mode)

  </details>

- [Streaming data API（FBAtCommand）](#streaming-data-apifbatcommand)
  - [Receive the real-time data stream](#receive-the-real-time-data-stream)
  - [Receive the real-time game data stream](#receive-the-real-time-game-data-stream)
- [OTA tool API（FBBluetoothOTA）](#ota-tool-apifbbluetoothota)
  - [Properties](#properties-1)
  - [Start OTA data synchronization with the given OTAType](#start-ota-data-synchronization-with-the-given-otatype)
- [Data processing tool API（FBCustomDataTools）](#data-processing-tool-apifbcustomdatatools)
  <details><summary>Show 13 items</summary>

  - [Generate custom dial bin file data](#generate-custom-dial-bin-file-data)
  - [Transcode a video, create a GIF and extract the first frame](#transcode-a-video-create-a-gif-and-extract-the-first-frame)
  - [Convert PCM audio to MP3](#convert-pcm-audio-to-mp3)
  - [Re-encode a TXT e-book as UTF-8](#re-encode-a-txt-e-book-as-utf-8)
  - [Check whether a multi-item custom dial has enough space](#check-whether-a-multi-item-custom-dial-has-enough-space)
  - [Number of controls in a single item](#number-of-controls-in-a-single-item)
  - [Number of controls in all items](#number-of-controls-in-all-items)
  - [Generate multi-item custom dial bin file data](#generate-multi-item-custom-dial-bin-file-data)
  - [Compress and merge the bin files of multiple motion types into one](#compress-and-merge-the-bin-files-of-multiple-motion-types-into-one)
  - [Generate AGPS ephemeris bin file data (merge multiple ephemeris bin files into one)](#generate-agps-ephemeris-bin-file-data-merge-multiple-ephemeris-bin-files-into-one)
  - [Add file information to an OTA file (HiSilicon chips only)](#add-file-information-to-an-ota-file-hisilicon-chips-only)
  - [Process an image](#process-an-image)
  - [NFC cracking](#nfc-cracking)

  </details>

- [Payment card API（FBPayCommand）](#payment-card-apifbpaycommand)
  <details><summary>Show 10 items</summary>

  - [Before you start](#before-you-start)
  - [Calling order](#calling-order)
  - [Error codes](#error-codes)
  - [1. Observers and system callbacks](#1-observers-and-system-callbacks)
  - [2. Sign in](#2-sign-in)
  - [3. Card list](#3-card-list)
  - [4. Payment PIN](#4-payment-pin)
  - [5. Add a card](#5-add-a-card)
  - [6. Manage cards](#6-manage-cards)
  - [7. Unlink and sign out](#7-unlink-and-sign-out)

  </details>

- [Baidu/AI API（FBBaiduCloudKit）](#baiduai-apifbbaiducloudkit)
  <details><summary>Show 7 items</summary>

  - [Properties](#properties-2)
  - [Request to open the JS Baidu navigation app](#request-to-open-the-js-baidu-navigation-app)
  - [Request to synchronize JS Baidu navigation data](#request-to-synchronize-js-baidu-navigation-data)
  - [Device recording PCM data callback](#device-recording-pcm-data-callback)
  - [Device action type callback](#device-action-type-callback)
  - [Notify the watch of app foreground/background and network changes](#notify-the-watch-of-app-foregroundbackground-and-network-changes)
  - [Request to synchronize data to the device](#request-to-synchronize-data-to-the-device)

  </details>

- [Error code enumeration definition FB_RET_CMD](#error-code-enumeration-definition-fb_ret_cmd)
- [Motion mode enumeration definition FB_MOTIONMODE](#motion-mode-enumeration-definition-fb_motionmode)

## Update Record

| Version | Release Date | Update Content | Note |
| :--- | :--- | :--- | :--- |
| V4.0.0 | 2026-12-29 | 1. Requires iOS 16.0 or later<br>2. Modular integration: Core, RTK, HS and Pay can be installed separately, see "Import SDK"<br>3. Added the payment card module, see FBPayCommand / FBPayCard<br>4. FBFirmwareVersionObject new flag: whether Infineon wallet payment is supported, supportInfineonWalletPayment | Build 20261229001 |
| V3.3.7 | 2026-04-22 | 1. Sleep status record, added resting heart rate (some devices only), see FBSleepStatusRecordModel<br>2. Fixed altitude parsing |  |
| V3.3.6 | 2026-04-03 | 1. Compatible with RTK OTA upgrade |  |
| V3.3.5 | 2026-02-05 | 1. Generating a custom dial now returns FBCustomDialResult instead of NSData<br>2. Swift5 |  |
| V3.3.4 | 2025-12-10 | 1. Vibrate the device once, with a vibration level (FBAtCommand) fbSetDeviceVibrateOnceWithLevel:withBlock:<br>2. Snore monitor vibration records, added wearing status and vibration level (FBSnoreRecordModel)<br>3. Invalid snore monitor records are filtered out |  |
| V3.3.3 | 2025-10-13 | 1. Vibrate the device once (FBAtCommand) fbSetDeviceVibrateOnceWithBlock: |  |
| V3.3.2 | 2025-09-13 | 1. Added the blood oxygen value to snore monitor vibration records |  |
| V3.3.1 | 2025-09-05 | 1. Removed some dependent libraries |  |
| V3.3.0 | 2025-08-14 | 1. FB_OTANOTIFICATION new types:<br>&emsp;FB_OTANotification_DynamicClockDial_0<br>&emsp;FB_OTANotification_DynamicClockDial_1<br>&emsp;FB_OTANotification_CustomClockDial_AI<br>&emsp;FB_OTANotification_WeChatAvatar_Image<br>&emsp;FB_OTANotification_WeChat_Voice<br>2. FBFirmwareVersionObject new flags:<br>&emsp;Whether the AiShan meeting minutes QR code payment prompt is supported<br>&emsp;Whether AI dials and album dials are distinguished<br>&emsp;Whether message bit expansion is supported<br>&emsp;Whether NFC is supported<br>&emsp;Whether air pressure is supported<br>&emsp;Whether WeChat is supported<br>&emsp;Whether blood components are supported<br>&emsp;Whether blood sugar is supported<br>&emsp;Whether the daily blood component detection switch is supported<br>&emsp;Whether the daily blood sugar detection switch is supported<br>&emsp;Whether blood component private mode is supported<br>&emsp;Whether blood sugar private mode is supported<br>&emsp;Whether blood pressure private mode is supported<br>3. FBMessageModel new message type switches<br>&emsp;Postal<br>&emsp;Drive<br>&emsp;Prime Video<br>&emsp;Slack<br>&emsp;Spotify<br>&emsp;Uber<br>&emsp;Wynk Music<br>&emsp;Yahoo Mail<br>4. 8773 custom dial image resources scale automatically<br>5. EM_FUNC_SWITCH new types:<br>&emsp;FS_NFC_REQUEST_NOTIFY(54)<br>&emsp;FS_AIR_PRESSURE_REQUEST(56)<br>&emsp;FS_NFC_R_START_NOTIFY(57)<br>&emsp;FS_NFC_R_FAILURE_NOTIFY(58)<br>&emsp;FS_NFC_R_SUCCESS_NOTIFY(59)<br>&emsp;FS_TIMING_BG_WARN(60)<br>&emsp;FS_TIMING_BC_WARN(61)<br>6. Added NFC protocols (FBBgCommand) NFC...<br>7. Added the NFC cracking algorithm (FBCustomDataTools) nfcCrackingInputData:callback:, depends on slm_remote_iOS.framework<br>8. Added the barometric pressure calibration protocol (FBAtCommand) fbAirPressureCalibration:withBlock:<br>9. Added blood glucose protocols (FBBgCommand) BloodGlucose...<br>10. Added blood component protocols (FBBgCommand) BloodComponent...<br>11. Added WeChat reply support (FBBaiduCloudKit) requestWeChatAuthenticationWithMac:, call it once after each successful connection for authentication, the rest is managed by the SDK, depends on ChatEmpowerSDK.framework, Starscream.framework, SILKDecoder.framework<br>12. Added the timed blood glucose detection switch protocol (FBAtCommand) fbTimingBloodGlucoseDetectionSwitchData:withBlock:<br>13. Added the timed blood component detection switch protocol (FBAtCommand) fbTimingBloodComponentDetectionSwitchData:withBlock:<br>14. Added the dependency on Google Protocol Buffers for data serialization and deserialization |  |
| V3.2.9 | 2025-06-18 | 1. Built with Xcode 16.4 to support Swift 6.1<br>2. The main background of RTK8773 custom dials changed from ARGB8565 to RGB565<br>3. Added opening the payment QR code screen of the AiShan channel Agent on the watch (FBBgCommand) fbBringsPaymentQRCodeWithUserid:withBlock:<br>4. Added getting snore monitor information (FBBgCommand) fbGetSnoreWithBlock:<br>5. Added setting snore monitor information (FBBgCommand) fbSetSnoreWithModel:withBlock:<br>6. Added getting snore monitor vibration records (FBBgCommand) fbGetSnoreRecordWithBlock: |  |
| V3.2.8 | 2025-05-16 | 1. Added getting the meeting minutes list (FBBgCommand) fbGetListFileInfoWithType:withBlock:<br>2. Added reading files with resumable transfer (FBBgCommand) fbReadFileDataName:resumeOffset:withBlock:<br>3. Added renaming a file (FBBgCommand) fbSetFileDataName:replaceName:withBlock:<br>4. FB_OTANOTIFICATION new types:<br>&emsp;FB_OTANotification_Download_Meeting<br>&emsp;FB_OTANotification_Album_Image<br>&emsp;FB_OTANotification_Avatar_Image<br>5. EM_FUNC_SWITCH new types:<br>&emsp;FS_WEATHER_REQUEST_NOTIFY(53)<br>&emsp;FS_EXIT_GAME_NOTIFY(55)<br>6. Added starting/closing games (FBAtCommand) fbSetGameStart:withGameId:withBlock:<br>7. Added the game data stream (FBAtCommand) fbGameStreamDataHandlerWithBlock:<br>8. Known issues optimized |  |
| V3.2.7 | 2025-03-21 | 1. Added getting and observing the command queue status, see FBBluetoothManager.h<br>2. Added more detailed data to swimming records, see FBSportCaculateModel.h and FBRecordDetailsModel.h<br>3. Improved .txt encoding and decoding (FBCustomDataTools) fbHandleEBookUTF8EncodingWithFilePath:callback:<br>4. EM_FUNC_SWITCH new types:<br>&emsp;FS_DATA_SYNC_NOTIFY(51)<br>5. Added getting offline voice information (FBBgCommand) fbGetOfflineVoiceInfoWithBlock:<br>6. Added getting the built-in dial switch mask (FBAtCommand) fbGetDialSwitchMaskWithBlock:<br>7. Added setting the built-in dial switch mask (FBAtCommand) fbSetDialSwitchMask:withBlock:<br>8. FB_OTANOTIFICATION new types:<br>&emsp;FB_OTANotification_OfflineVoice_Package<br>9. Supported the Realtek (RTK) voice SDK<br>10. Supported decoding opus audio to PCM<br>11. Compatible with Swift 6<br>12. Known issues optimized |  |
| V3.2.6 | 2025-01-17 | 1. ⚠️Fission_Sdk_iOS.framework now requires iOS 13.0 or later<br>2. FBFirmwareVersionObject new flags:<br>&emsp;Whether volume gain compensation is supported<br>&emsp;Whether the JSI channel is supported<br>&emsp;NandFlashID<br>&emsp;NorFlashID<br>&emsp;Whether offline voice is supported<br>3. Added the "Set volume gain compensation" protocol (FBAtCommand) fbSetVolumeGainData:withBlock:<br>4. Ephemeris files can be synchronized as a combined package<br>5. Double-precision latitude and longitude supported<br>6. Realtek 8773 Chat/AI features supported<br>7. Fixed video transcoding failures<br>8. Added "GPS sports parameter settings (compatible with double-precision sports positioning records)" (FBAtCommand) fbSettingsGPSSportsParameterWithBlock:<br>9. Worked around a firmware bug: this value tells whether the JSI channel is really supported (FBBaiduCloudKit.sharedInstance.allowUsingJSI), YES means supported<br>10. Added whether the new JSI channel is used: this value tells whether data really goes through the JSI channel (FBBaiduCloudKit.sharedInstance.usingJSI), YES means the JSI channel is used<br>11. Added the "Set device authorization code" protocol (FBBgCommand) fbSetDeviceAuthCodeWithList:withBlock:<br>12. Added the "Set the offline voice wake-up switch" protocol (FBAtCommand) fbSetOfflineVoiceData:withBlock:<br>13. Added the "Set the flashlight switch" protocol (FBAtCommand) fbSetFlashlightData:withBlock:<br>14. Changed the "Restore factory settings" protocol (FBAtCommand) fbUpResetDeviceDataWithShutdown:withBlock:<br>15. EM_FUNC_SWITCH new types:<br>&emsp;FS_OFFLINEVOICE_AUTH_NOTIFY(48)<br>&emsp;FS_OFFLINEVOICE_WARN_NOTIFY(49)<br>16. Fixed known custom dial issues<br>17. Improved connection timeout handling<br>18. Improved data parsing |  |
| V3.2.5 | 2024-11-06 | 1. Added the "Read data from a file in the specified path" protocol (FBBgCommand) fbReadDataFileWithPaths:withBlock:<br>2. FBFirmwareVersionObject new flags:<br>&emsp;Whether reading system logs is supported<br>&emsp;Whether the combined ephemeris package is supported<br>3. Fixed a known occasional crash<br>4. Other known issues optimized |  |
| V3.2.4 | 2024-09-30 | 1. Added push of message alert tones, incoming call ringtones and alarm ringtones (some watches only: see the supported number of ringtone pushes)<br>2. Modified the "Get list file information" protocol (FBBgCommand) fbGetListFileInfoWithType:withBlock:<br>3. Modified the "Delete list file information" protocol (FBBgCommand) fbDeleteListFileInfoWithType:withList:withBlock:<br>4. Added the "Get the currently used ringtone information" protocol (FBBgCommand) fbGetCurrentRingtoneInfoWithBlock:<br>5. Added the "Set the currently used ringtone information" protocol (FBBgCommand) fbSetCurrentRingtoneInfoWithList:withBlock:<br>6. Updated the types supported by the "function switch status synchronization" protocol<br>7. Other known issues optimized |  |
| V3.2.3 | 2024-09-20 | 1. Added push of e-books, videos, and audio (only supported by some watches: support multimedia space)<br>2. Added "Get e-book list file information" protocol (FBBgCommand) fbGetEBookListFileInforWithBlock:<br>3. Added "Get video list file information" protocol (FBBgCommand) fbGetVideoListFileInforWithBlock:<br>4. Added "Get audio list file information" protocol (FBBgCommand) fbGetAudioListFileInforWithBlock:<br>5. Added "Delete e-book list file information" protocol (FBBgCommand) fbDeleteEBookListFileInfor:withBlock:<br>6. Added "Delete video list file information" protocol (FBBgCommand) fbDeleteVideoListFileInfor:withBlock:<br>7. Added "Delete audio list file information" protocol (FBBgCommand) fbDeleteAudioListFileInfor:withBlock:<br>8. Added "Synchronizing data, please try again later..." error code FB_SYNCHRONIZING_DATA_TRY_AGAIN_LATER<br>9. Modified "Get specified records and reports" protocol to support using different request times and returning total progress (FBBgCommand) fbGetSpecialRecordsAndReportsDataWithType:withBlock:<br>10. Optimized data parsing performance issues |  |
| V3.2.2 | 2024-08-22 | 1. ⚠️The minimum system version requirement of Fission_Sdk_iOS.framework has been raised from iOS10.0+ to iOS12.1+<br>2. ⚠️No longer supports x86_64 (simulator). New Framework library dependencies:<br>&emsp;SCompressLib.framework<br>&emsp;MagicTool.framework<br>&emsp;Starscream.framework<br>&emsp;ffmpegKit-kit @link https://github.com/arthenica/ffmpeg-kit (reference pod 'ffmpeg-kit-ios-full', '~> 6.0' minimum system version requirement 12.1)<br>3. New sports types: 141-151<br>4. FBFirmwareVersionObject new flags:<br>&emsp;Whether to support PATCH version field<br>&emsp;Whether to support schedule function<br>&emsp;Whether to support emergency contact (SOS)<br>&emsp;Whether to support today's weather display city name<br>&emsp;Whether to support JS application<br>&emsp;Support the number of common contacts set<br>&emsp;Support the number of emergency contacts set<br>&emsp;Whether to support today's weather display city name<br>&emsp;Whether to support JS application<br>&emsp;Whether to support multimedia space<br>&emsp;Whether to support video dial<br>5. Added "Get unused schedule information ID" protocol (FBAtCommand) fbGetUnusedScheduleIDWithBlock:<br>6. Added "Get Schedule Information" protocol (FBBgCommand) fbGetScheduleInforWithBlock:<br>7. Added "Set Schedule Information" protocol (FBBgCommand) fbSetSchedulenforWithScheduleModel:withRemoved:withBlock:<br>8. Added "Get Emergency Contact Information" protocol (FBBgCommand) fbGetEmergencyContactListWithBlock:<br>9. Added "Set Emergency Contact Information" protocol (FBBgCommand) fbSetEmergencyContactListWithModel:withBlock:<br>10. Optimize the sorting problem of motion record data<br>11. Optimize the OTA solution of HiSilicon chip<br>12. Add "OTA file adds file information" (FBCustomDataTools) createFileName:withFileData:withOTAType: method, currently this method is only used for HiSilicon chip solution<br>13. Custom dials are compatible with HiSilicon chip solution and support custom video dials (FBCustomDataTools) fbGenerateCustomDialBinFileDataWithDialModel:<br>14. Support Baidu related: speech recognition, text translation, ERNIE Bot, text-generated speech, Baidu navigation (text navigation). See FBBaiduCloudKit class for details<br>15. Support the call encapsulation of system microphone. See FBAudioRecorder class for details. Note that you need to add NSMicrophoneUsageDescription in Info.plist Permissions<br>16. Added "Get system space usage information" protocol (FBBgCommand) fbGetSystemSpaceUsageInforWithBlock:<br>17. Added "Get dial list file information" protocol (FBBgCommand) fbGetDialListFileInforWithBlock:<br>18. Added "Get JS application list file information" protocol (FBBgCommand) fbGetJsAppListFileInforWithBlock:<br>19. Added "Delete dial list file information" protocol (FBBgCommand) fbDeleteDialListFileInfor:withBlock:<br>20. Added "Delete JS application list file information" protocol (FBBgCommand) fbDeleteJsAppListFileInfor:withBlock:<br>21. Support [Alipay] [Ride code] functions, SDK internal processing, no external calls are required<br>22. Added support for Realtek 8773 chip<br>23. Optimize custom dial image anti-aliasing<br>24. Optimize known issues |  |
| V3.2.1 | 2024-01-22 | 1. Added the function of generating AGPS ephemeris bin file data (FBCustomDataTools) fbGenerateAGPSephemerisBinFileDataWithModel:<br>2. Adapt data format analysis compatible with new protocol versions<br>3. FBFirmwareVersionObject new flag:<br>&emsp;Chip manufacturer type (Realtek, HiSilicon)<br>4. Different chip types use different OTA methods (the SDK has made distinctions internally, just pass in the corresponding otaType for FBBluetoothOTA)<br>5. qz compression algorithm adds crc checksum and other optimizations<br>6. Optimize known issues |  |
| V3.2.0 | 2023-12-15 | 1. Positioning record details are added with kilometer/mile mileage points.<br>2. Modify translation<br>3. Optimize known issues |  |
| V3.1.9 | 2023-11-28 | 1. Optimize binding key caching logic |  |
| V3.1.8 | 2023-11-16 | 1. FBMacro.h adjusts the enumeration declaration method<br>2. Optimization of broadcast information<br>3. OTA progress callback optimization<br>4. Time format conversion optimization<br>5. Whether to clear the connection history when disconnecting disconnectPeripheralAndClearHistory:<br>6. Optimization of other known issues |  |
| V3.1.7 | 2023-10-10 | 1. FBFirmwareVersionObject new flag:<br>&emsp;Whether to support resting heart rate<br>&emsp;Whether to support AGPS positioning<br>2. Fix the known error problem of "Get Motion Positioning Record" protocol (FBBgCommand) fbGetMotionLocationRecordDataStartTime: forEndTime: withBlock: |  |
| V3.1.6 | 2023-08-24 | 1. EM_FUNC_SWITCH new type:<br>&emsp;FS_AGPS_LOCATION_REQUEST(35)<br>&emsp;FS_AGPS_DATA_REQUEST(36)<br>2. FB_OTANOTIFICATION New OTA notification type:<br>&emsp;FB_OTANotification_AGPS_Package(30)<br>3. Added "Push AGPS basic location information (latitude and longitude UTC)" protocol (FBBgCommand) fbPushAGPSLocationInformation: withBlock:<br>4. Added "Synchronized AGPS positioning data" protocol (FBBgCommand) fbSynchronizeAGPSPositioningData: withBlock:<br>5. FB_MOTIONMODE new motion type:<br>&emsp;Beach volleyball(140)<br>6. FB_LANGUAGES new language type:<br>&emsp;FB_SDK_ms(29)<br>&emsp;FB_SDK_sk(30)<br>&emsp;FB_SDK_my(31)<br>&emsp;FB_SDK_da(32)<br>7. The SDK supports compiling and running on both real devices and simulators (note: the simulator cannot use Bluetooth) |  |
| V3.1.5 | 2023-07-18 | 1. Fix known errors in the protocol of "Setting/Getting Personal User Information"<br>2. Added the "read off-chip flash space data" protocol, which is used to obtain device unexpected restart information for firmware analysis (FBBgCommand) fbReadOffChipFlashWithAddress: withLength: withBlock:<br>3. FBFirmwareVersionObject added:<br>&emsp;Adaptation number, long integer (supported by some watches)<br>&emsp;Hardfault information space address<br>&emsp;Hardfault information space size<br>&emsp;System parameter space address<br>&emsp;System parameter space size<br>&emsp;Whether to support OTA notification command with adaptation number verification<br>&emsp;Whether to support hardfault information and system parameter reading<br>&emsp;Whether to support dial CRC check<br>4. New types of EM_FUNC_SWITCH:<br>&emsp;FS_TIMING_BP_WARN(33) FS_DEVICE_EXCEPTION_WARN(34)<br>5. Add dial data verification (UTC or CRC)<br>6. The original OTA SDK is updated to v1.4.9 (RTKOTASDK.framework, RTKLEFoundation.framework) Modify the order of multi-package OTA files<br>7. FBTypeRecordModel record generation cycle The parameter name is changed from createTimes to recordingCycle to avoid ambiguity, and the unit is unified as seconds; new parameters<br>8. FBRecordDetailsModel sports details record new parameters KilometerPace for one kilometer (one kilometer pace, unit second) and one mile time (one mile pace, unit second) MilePace, which are only supported by some devices, and are defined according to the parameter record format ( recordDefinition) depends on<br>9. Custom dial anti-aliasing cutting map update<br>10. Optimize record/report sorting and other known issues |  |
| V3.1.4 | 2023-05-18 | 1. Optimize known issues<br>2. Added "custom dial supports anti-aliasing" processing<br>3. New configuration of FBFirmwareVersionObject:<br>&emsp;Whether to support the setting of the system function switch and the command of obtaining big data (0252H / 0352H)<br>&emsp;Whether to support sporadic naps<br>&emsp;Whether to support custom dial anti-aliasing<br>4. Added Nepali language<br>5. Add Ukrainian language<br>6. Reports/records are sorted by timestamp from small to large<br>7. Compatibility with matching numbers in broadcast information |  |
| V3.1.3 | 2023-04-12 | 1. Added the "Device Confirmed Found" protocol (FBAtCommand) fbUpDeviceConfirmedFoundDataWithBlock:<br>2. Added the "Get System Function Switch Information" protocol (FBBgCommand) fbGetSystemFunctionSwitchInformationWithBlock:<br>3. Added the "Set System Function Switch Information" protocol (FBBgCommand) fbSetSystemFunctionSwitchInformation: withBlock:<br>4. New configuration of FBFirmwareVersionObject:<br>&emsp;Whether to support daily heart rate detection switch control<br>&emsp;Whether to support daily blood oxygen detection switch control<br>&emsp;Whether to support daily blood pressure detection switch control<br>&emsp;Whether to support daily mental stress detection switch control<br>5. Added a complete analysis of binary data buried point log<br>6. OTA new error status FB_OTANotification_ERROR_Busy_Sport: The device is in motion, please end the motion and try again...<br>7. Correct the "interface jump test" protocol error (FBAtCommand) fbUpInterfaceJumpTestCode: |  |
| V3.1.2 | 2023-04-03 | 1. Add new image resources, customize the watch face, and use different sizes of cut images for different resolutions |  |
| V3.1.1 | 2023-03-29 | 1. Optimize the internal compression algorithm<br>2. Fix the wrong version of the "Get Device Hardware Information" structure<br>2. Added the "Get Device Binding Status" protocol (FBAtCommand) fbGetBindingStatusRequestWithBlock:<br>3. Add the "Get Current Exercise State" protocol (FBAtCommand) fbGetCurrentExerciseStateStatusWithBlock: |  |
| V3.1.0 | 2023-03-24 | 1. FB_OTANOTIFICATION adds OTA notification type:<br>&emsp;FB_OTANotification_Multi_Dial_Built_in(200)<br>&emsp;FB_OTANotification_Multi_Sport_Built_in(201)<br>2. FBCustomDataTools "Multiple motion type Bin files are compressed and merged into one Bin file" compression algorithm API adjustment (2048 or 4096)<br>3. Added the "Get Device Motion Type List" protocol (FBBgCommand) fbGetListOfDeviceMotionTypesWithBlock:<br>4. Original OTA SDK update: RTKOTASDK.framework |  |
| V3.0.9 | 2023-03-01 | 1. New configuration of FBFirmwareVersionObject:<br>&emsp;Whether pushing multiple sports modes at once is supported?<br>&emsp;Number of sports modes that can be pushed at once, 0 means not supported<br>2. Added one-time push of multiple sports mode protocols<br>3. FB_OTANOTIFICATION adds OTA notification type:<br>&emsp;FB_OTANotification_Multi_Sport(9)<br>4. FBCustomDataTools has added "compress and merge multiple sports types into one Bin file", which can be used in conjunction with "one-time push of multiple sports modes"<br>5. FBBluetoothOTA adds a progress model FBProgressModel, which is compatible with the upgrade progress problem when a bin file contains multiple packages<br>6. Corrected the problem that some areas use winter/summer time, and the time zone cannot be set, resulting in time errors<br>7. The device binding request can be passed to the Mac address, but it is recommended to pass nil, the SDK will manage the binding key for you internally<br>8. Added error code FB_GPS_MOTION_STATE_NONE for GPS motion control, no local motion information<br>9. Optimize the search device and use the data model FBPeripheralModel<br>10. FB_MOTIONMODE adds new motion types:<br>&emsp;French Boxing(139) |  |
| V3.0.8 | 2023-02-11 | 1. The timeout period of the binding request is extended from 30s to 60s<br>2. Added protocol for obtaining device log data |  |
| V3.0.7 | 2023-02-09 | 1. Optimize device search performance<br>2. Optimize data sending interval<br>3. Added the "confirm that the phone is found" protocol (FBAtCommand) fbUpPhoneConfirmedFoundDataWithBlock: |  |
| V3.0.6 | 2023-02-02 | 1. Correct the legality judgment of set abnormal heart rate reminder parameters |  |
| V3.0.5 | 2023-01-30 | 1. Amend the protocol for obtaining blood pressure records<br>2. Added access to high-frequency heart rate records for exercise (1 time per second)<br>3. Added access to mental stress protocol<br>4. Compatible with obtaining manual measurement record protocol<br>5. New configuration of FBFirmwareVersionObject<br>6. Automatically synchronize system time (synchronize UTC time + set time zone), obtain exercise statistics report + record exercise details<br>7. FB_RECORDTYPE new type<br>8. New type of FB_MULTIPLERECORDREPORTS |  |
| V3.0.4 | 2023-01-05 | 1. Added get and set call audio switch protocols<br>2. Add get and set multimedia audio switch protocol<br>3. EM_FUNC_SWITCH new type |  |
| V3.0.3 | 2022-12-30 | 1. Added timing heart rate, timing blood oxygen, timing mental stress detection switch setting protocol<br>2. FBMessageModel new message push type<br>3. FB_MOTIONMODE New motion type |  |
| V3.0.2 | 2022-12-14 | 1. Optimize OTA notification problem<br>2. Added confirmation/cancel command for GPS motion interconnection control |  |
| V3.0.1 | 2022-11-19 | 1. Broadcast information analysis: the adaptation number is compatible<br>2. Added Hindi, Bengali, Urdu, Persian<br>3. New acquisition of mental stress recording protocol, blood pressure protocol is not available for now |  |
| V3.0.0 | 2022-07-15 | 1. Optimize known issues<br>2. Refactor the callback method of block, and fix the abnormal problem of block callback |  |
| V2.0.0 | 2022-04-14 | 1. Optimize known issues<br>2. The data type of the AT command callback is converted from the NSDictionary dictionary to the object model used, see each callback block for details<br>3. Add custom dial compression algorithm protocol |  |
| V1.0.0 | 2020-12-31 | &emsp;Define the SDK infrastructure and functional api interfaces, which are divided into four categories:<br>1. Bluetooth Manager（FBBluetoothManager）<br>2. AT protocol instruction set（FBAtCommand）<br>3. BG protocol instruction set（FBBgCommand）<br>4. OTA manager（FBBluetoothOTA） | First release |

> Method names in older records are the names used at that time. Some have been renamed or removed; refer to the chapters below for the current ones.

## Environmental Requirements

- iOS 16.0 or later
- Real devices only (arm64). Simulators are not supported
- ARC
- Depends on `CoreBluetooth.framework` and `Protobuf` (`~> 3.29`, installed automatically by CocoaPods)

## Import SDK

The SDK consists of the following modules. RTK, HS and Pay all include Core:

| Module | Description | Installed by default |
| :--- | :--- | :---: |
| Core | Base module: Bluetooth connection, AT/BG commands, OTA management | ✅ |
| RTK | Realtek chips: vendor OTA, dial RLE compression, voice | ✅ |
| HS | HiSilicon chips: dial compression, opus; plus FFmpeg audio/video transcoding and NFC cracking | ✅ |
| Pay | Payment cards (Infineon Secora). Requires Firebase, installed by the app, see [Payment card API](#payment-card-apifbpaycommand) |  |

The SDK can only be installed through CocoaPods.

1. Add the following content to the `Podfile`. Core + RTK + HS are installed by default:

```ruby
platform :ios, '16.0'

target 'YourApp' do
  use_frameworks!

  pod 'Fission_Sdk_iOS', :git => 'https://github.com/linwear/Fission_Sdk_iOS.git'
end
```

> ⚠️ `use_frameworks!` is required. The SDK depends on Protobuf as a dynamic framework; otherwise the app fails at launch with `Library not loaded: @rpath/Protobuf.framework/Protobuf`.

To install only the modules you need, replace the `pod` line above with the following:

```ruby
# Core only
pod 'Fission_Sdk_iOS/Core', :git => 'https://github.com/linwear/Fission_Sdk_iOS.git'

# RTK (includes Core)
pod 'Fission_Sdk_iOS/RTK', :git => 'https://github.com/linwear/Fission_Sdk_iOS.git'

# HS (includes Core)
pod 'Fission_Sdk_iOS/HS', :git => 'https://github.com/linwear/Fission_Sdk_iOS.git'
```

For payment cards, also add Pay. The app installs Firebase itself, with CocoaPods or the officially recommended Swift Package Manager:

```ruby
pod 'Fission_Sdk_iOS/Pay', :git => 'https://github.com/linwear/Fission_Sdk_iOS.git'
# Install Firebase with CocoaPods:
pod 'Firebase/Core'
pod 'Firebase/Messaging'
```

Swift Package Manager: in Xcode, `File > Add Package Dependencies`, repository `https://github.com/firebase/firebase-ios-sdk`, then select `FirebaseCore` and `FirebaseMessaging`. See [Add Firebase to your Apple project](https://firebase.google.com/docs/ios/setup).

2. Run `pod install`, then open the generated `.xcworkspace`.

### Check whether a module is integrated

The related features are unavailable when a module is not integrated. Check in advance with the following functions:

```objective-c
// RTK 模块｜RTK module
BOOL FBSDKIsRTKOTAAvailable(void);

// HS 模块｜HS module
BOOL FBSDKIsHSCompressAvailable(void);

// Pay 模块｜Pay module
BOOL FBSDKIsPayAvailable(void);
```

## Set Bluetooth background mode

Enable the following Background Modes:

- `Uses Bluetooth LE accessories`

![Background Modes](Resources/007.png)

## Set privacy permissions

iOS requires the app to provide a text description for the private data it uses, otherwise the app cannot start. Add the following usage descriptions to the info plist:

- `Privacy - Bluetooth Peripheral Usage Description`
- `Privacy - Bluetooth Always Usage Description`
- `Privacy - Microphone Usage Description` (needed when recording on the phone, such as for AI voice)

![Privacy](Resources/008.png)

## Get started, import the header file

The SDK is developed with a mixture of Objective-C and Swift. If your project does not automatically generate a bridging header file (Bridging Header), please create one manually. Bridging Header is not covered further here.

Import the header file in the source code that uses the SDK:

```objective-c
#import <Fission_Sdk_iOS/Fission_Sdk_iOS.h>
```

The SDK mainly provides the following classes:

| Class | Description |
| :--- | :--- |
| [`FBBluetoothManager`](#bluetooth-manager-apifbbluetoothmanager) | Bluetooth manager: scan, connect, disconnect, status callbacks |
| [`FBAtCommand`](#basic-control-and-query-apifbatcommand) | AT command set: basic control and query |
| [`FBBgCommand`](#record-and-report-synchronization-apifbbgcommand) | BG command set: big data such as records and reports |
| [`FBBluetoothOTA`](#ota-tool-apifbbluetoothota) | OTA manager: firmware upgrade, online dial, custom dial, sports push and more, distinguished by the `FB_OTANOTIFICATION` parameter |
| [`FBCustomDataTools`](#data-processing-tool-apifbcustomdatatools) | Data processing tools: generate bin files for dials, sports, ephemeris and more |
| [`FBPayCommand`](#payment-card-apifbpaycommand) | Payment cards (Pay module) |
| [`FBBaiduCloudKit`](#baiduai-apifbbaiducloudkit) | Baidu navigation and AI voice |

**Code example 1, initialize the Bluetooth manager and set the callbacks:**

```objective-c
// 蓝牙状态改变｜Bluetooth state changed
[FBBluetoothManager.sharedInstance fbOnCentralManagerDidUpdateStateWithBlock:^(CBCentralManager *central, CBManagerState state) {
    if (state == CBManagerStatePoweredOn) {
        // 蓝牙已打开，可以开始扫描｜Bluetooth is on, scanning can start
    }
}];

// 扫描到设备｜A device was found
[FBBluetoothManager.sharedInstance fbDiscoverPeripheralsWithBlock:^(FBPeripheralModel *peripheralModel) {
    NSLog(@"%@ %@ %@", peripheralModel.device_Name, peripheralModel.mac_Address, peripheralModel.RSSI);
}];

// 设备连接 成功/失败｜Device connection succeeded/failed
[FBBluetoothManager.sharedInstance fbOnConnectedAtChannelWithBlock:^(CBCentralManager *central, CBPeripheral *peripheral, NSError * _Nullable error) {
    if (error) {
        NSLog(@"%@", error.localizedDescription);
    } else {
        // 连接成功，请求绑定设备｜Connected, request to bind the device
    }
}];

// 设备断开连接｜Device disconnected
[FBBluetoothManager.sharedInstance fbOnDisconnectAtChannelWithBlock:^(CBCentralManager *central, CBPeripheral *peripheral, NSError * _Nullable error) {
    NSLog(@"disconnected %@", error.localizedDescription);
}];

// 蓝牙系统错误｜Bluetooth system error
[FBBluetoothManager.sharedInstance fbBluetoothSystemErrorWithBlock:^(id object1, id object2, NSError * _Nullable error) {
    NSLog(@"%@", error.localizedDescription);
}];
```

**Code example 2, scan for and connect to a device:**

```objective-c
// 开始扫描｜Start scanning
[FBBluetoothManager.sharedInstance scanForPeripherals];

// 连接扫描到的设备｜Connect to a device that was found
[FBBluetoothManager.sharedInstance cancelScan];
[FBBluetoothManager.sharedInstance connectToPeripheral:peripheralModel.peripheral];
```

**Code example 3, request to bind the device:**

```objective-c
[FBAtCommand.sharedInstance fbBindDeviceRequest:nil withBlock:^(NSInteger responseObject, NSError * _Nullable error) {
    if (error) {
        NSLog(@"%@", error.localizedDescription);
    }
    else if (responseObject == 1 || responseObject == 5 || responseObject == 6) {
        // 1同意绑定，5递交秘钥正确，6无需绑定：绑定成功，请求设备硬件信息｜1 agreed, 5 correct key, 6 no binding needed: bound, request the hardware information
    }
    else {
        // 0拒绝绑定，2已被绑定，3确认超时，4递交秘钥错误｜0 refused, 2 already bound, 3 confirmation timeout, 4 wrong key
        [FBBluetoothManager.sharedInstance disconnectPeripheralAndClearHistory:YES];
    }
}];
```

**Code example 4, request the device hardware information:**

```objective-c
[FBBgCommand.sharedInstance fbGetHardwareInformationDataWithBlock:^(FB_RET_CMD status, float progress, FBDeviceInfoModel * _Nullable responseObject, NSError * _Nullable error) {
    if (error) {
        NSLog(@"%@", error.localizedDescription);
    }
    else if (status == FB_INDATATRANSMISSION) {
        NSLog(@"%.f%%", progress * 100);
    }
    else if (status == FB_DATATRANSMISSIONDONE) {
        // 完成，可以调用其他接口，如同步时间｜Done. Other APIs can be called now, such as synchronizing the time
        [FBAtCommand.sharedInstance fbAutomaticallySynchronizeSystemTimeWithBlock:^(NSError * _Nullable error) {
            NSLog(@"%@", error ? error.localizedDescription : @"OK");
        }];
    }
}];
```

**Code example 5, firmware upgrade:**

```objective-c
// 固件升级可能需要多次重启设备，超时时间设置大一些；其他类型使用默认的30秒｜A firmware upgrade may restart the device several times, so use a longer timeout. The default of 30 seconds is fine for other types
FBBluetoothOTA.sharedInstance.sendTimerOut = 150;

[FBBluetoothOTA.sharedInstance fbStartCheckingOTAWithBinFileData:binFile withOTAType:FB_OTANotification_Firmware withBlock:^(FB_RET_CMD status, FBProgressModel * _Nullable progress, FBOTADoneModel * _Nullable responseObject, NSError * _Nullable error) {
    if (error) {
        NSLog(@"%@", error.localizedDescription);
    }
    else if (status == FB_INDATATRANSMISSION) {
        NSLog(@"%ld%%", (long)progress.totalPackageProgress);
    }
    else if (status == FB_DATATRANSMISSIONDONE) {
        NSLog(@"%.2fKB/s %lds", responseObject.velocity, (long)responseObject.totalInterval);
    }
}];
```

**Code example 6, generate and push a custom dial:**

```objective-c
FBCustomDialModel *dialModel = FBCustomDialModel.new;
dialModel.dialBackgroundImage = backgroundImage;
dialModel.dialPreviewImage = previewImage;
dialModel.dialDisplayPosition = FB_DialTimePositionStyleTop;
dialModel.dialFontColor = UIColor.whiteColor;

FBCustomDialResult *result = [FBCustomDataTools.sharedInstance fbGenerateCustomDialBinFileDataWithDialModel:dialModel];
NSData *binFile = result.dialData;

if (FBAllConfigObject.firmwareConfig.chipManufacturer == FB_CHIPMANUFACTURERTYPE_HISI) {
    // 海思芯片需要增加文件信息｜HiSilicon chips need the file information
    NSString *fileName = [NSString stringWithFormat:@"Dial_photo_L%ld_%ld.bin", (long)binFile.length, (long)NSDate.date.timeIntervalSince1970];
    binFile = [FBCustomDataTools createFileName:fileName withFileData:binFile withOTAType:FB_OTANotification_CustomClockDial];
}

[FBBluetoothOTA.sharedInstance fbStartCheckingOTAWithBinFileData:binFile withOTAType:FB_OTANotification_CustomClockDial withBlock:^(FB_RET_CMD status, FBProgressModel * _Nullable progress, FBOTADoneModel * _Nullable responseObject, NSError * _Nullable error) {
    // 处理方式同固件升级｜Handle it in the same way as a firmware upgrade
}];
```

For complete usage, refer to the sample project `Example Demo`.

## Fixed Process Description

```mermaid
flowchart TD
    A[Initiate connection] --> B{Connection result}
    B -- Failed --> X[Handle it according to your business]
    B -- Succeeded --> C[Request to bind the device]
    C --> D{Binding result}
    D -- Failed --> X
    D -- Succeeded --> E[Request the device hardware information]
    E --> F{Request result}
    F -- Failed --> X
    F -- Succeeded --> G[Done: call other APIs as needed, such as synchronizing the time]
```

1. Initiate the connection
2. After connecting, request to bind the device
3. After binding, request the device hardware information
4. After the hardware information is obtained, call other APIs according to your own business needs

> Note: Some underlying SDK functions depend on the [device hardware information]. For the hardware capability information `FBAllConfigObject.firmwareConfig`, see [Device capability flags（`FBFirmwareVersionObject`）](#device-capability-flagsfbfirmwareversionobject).

## Bluetooth manager API（FBBluetoothManager）

Use it through `FBBluetoothManager.sharedInstance`.

### Properties

| Property | Type | Description |
| :--- | :--- | :--- |
| `SDK_Language` | `FB_LANGUAGES` | SDK language settings, following the system language by default |
| `FB_MTU` | `NSInteger` | MTU value, negotiated automatically by the device and the phone after connecting. The initial value is 20 (read-only) |
| `protocolVersion` | `NSInteger` | Current protocol version number (read-only) |
| `isAutoReconnect` | `BOOL` | Whether to reconnect automatically after a disconnection, default YES |
| `connect_readyTimedOut` | `uint8_t` | Timeout for connecting to and initializing the device (in seconds), at least 90, default 90 |
| `sendTimerOut` | `uint8_t` | AT/BG command response timeout (in seconds), at least 10, default 10 |
| `debugging` | `BOOL` | Debug mode (default YES, i.e. output logs). If you need to receive log information, please implement the listening method `[NSNotificationCenter.defaultCenter addObserver:self selector:@selector(logOutput:) name:FBLOGNOTIFICATIONOFOUTPUT object:nil]`. It is recommended to implement listening before initializing `FBBluetoothManager` |
| `allowNotificationKey` | `BOOL` | Whether to allow `CBConnectPeripheralOptionNotifyOnNotificationKey`, default YES |

SDK logs are printed to the console and also posted through the notification `FBLOGNOTIFICATIONOFOUTPUT`, which can be used to save logs.

<a id="fb_languages"></a>

```objective-c
/** 多语种国际化 和 SDK多语言设置｜Multilingual internationalization and SDK Multilingual Settings */
typedef NS_ENUM (NSInteger, FB_LANGUAGES) {
    FB_SDK_zh_Hans  = 0,    //中文简体｜Simplified Chinese
    FB_SDK_en       = 1,    //英文｜English
    FB_SDK_ja       = 2,    //日语｜Japanese
    FB_SDK_fr       = 3,    //法语｜French
    FB_SDK_de       = 4,    //德语｜German
    FB_SDK_es       = 5,    //西班牙语｜Spanish
    FB_SDK_it       = 6,    //意大利语｜Italian
    FB_SDK_pt       = 7,    //葡萄牙语｜Portuguese
    FB_SDK_ru       = 8,    //俄语｜Russian
    FB_SDK_cs       = 9,    //捷克语｜Czech
    FB_SDK_pl       = 10,   //波兰语｜Polish
    FB_SDK_zh_Hant  = 11,   //中文繁体｜Chinese traditional
    FB_SDK_ar       = 12,   //阿拉伯语｜Arabic
    FB_SDK_tr       = 13,   //土耳其语｜Turkish
    FB_SDK_vi       = 14,   //越南语｜Vietnamese
    FB_SDK_ko       = 15,   //韩语｜Korean
    FB_SDK_he       = 16,   //希伯来语｜Hebrew
    FB_SDK_th       = 17,   //泰语｜Thai
    FB_SDK_id       = 18,   //印尼语｜Indonesian
    FB_SDK_nl       = 19,   //荷兰语｜Dutch
    FB_SDK_el       = 20,   //希腊语｜Greek
    FB_SDK_sv       = 21,   //瑞典语｜Swedish
    FB_SDK_ro       = 22,   //罗马尼亚语｜Romanian
    FB_SDK_hi       = 23,   //印地语｜Hindi
    FB_SDK_bn       = 24,   //孟加拉语｜Bangla
    FB_SDK_ur       = 25,   //乌尔都语｜Urdu
    FB_SDK_fa       = 26,   //波斯语｜Persian
    FB_SDK_ne       = 27,   //尼泊尔语｜Nepali
    FB_SDK_uk       = 28,   //乌克兰语｜Ukrainian
    FB_SDK_ms       = 29,   //马来西亚语｜Malaysian
    FB_SDK_sk       = 30,   //斯洛伐克语｜Slovak
    FB_SDK_my       = 31,   //缅甸语｜Burmese
    FB_SDK_da       = 32,   //丹麦语｜Danish
};
```

### SDK version number

```objective-c
+ (NSString *)sdkVersion;
```

### SDK Build version number

```objective-c
+ (NSString *)sdkBuild;
```

### Bluetooth status change callback method

```objective-c
- (void)fbOnCentralManagerDidUpdateStateWithBlock:(FBOnCentralManagerDidUpdateStateBlock)fbBlock;

typedef void (^FBOnCentralManagerDidUpdateStateBlock)(CBCentralManager *central, CBManagerState state);
```

- `state`: Bluetooth status

### Device found callback method

```objective-c
- (void)fbDiscoverPeripheralsWithBlock:(FBDiscoverPeripheralsBlock)fbBlock;

typedef void (^FBDiscoverPeripheralsBlock)(FBPeripheralModel *peripheralModel);
```

- `peripheralModel`: Peripheral information

<a id="fbperipheralmodel"></a>

```objective-c
/** 外围设备信息模型｜Peripheral Information Model */
@interface FBPeripheralModel : NSObject

/** 设备是否已配对｜Whether the device is paired */
@property (nonatomic, assign) BOOL isPair;

/** 设备名称｜Device name */
@property (nonatomic, copy) NSString *device_Name;

/** 设备Mac地址｜Device device Mac address */
@property (nonatomic, copy) NSString *mac_Address;

/** 设备适配号｜Device Adapter Number */
@property (nonatomic, copy) NSString *adapt_Number;

/** 设备版本号｜Device version number */
@property (nonatomic, copy) NSString *version_Number;

/** 设备对象｜Device object */
@property (nonatomic, retain) CBPeripheral *peripheral;

/** 设备广播信息｜Device broadcast information */
@property (nonatomic, retain) NSDictionary *advertisementData;

/** 设备广播信号｜Device broadcast signal */
@property (nonatomic, retain) NSNumber *RSSI;
@end
```

### Callback method for device connection success / failure

```objective-c
- (void)fbOnConnectedAtChannelWithBlock:(FBOnConnectedAtChannelBlock)fbBlock;

typedef void (^FBOnConnectedAtChannelBlock)(CBCentralManager *central, CBPeripheral *peripheral, NSError * _Nullable error);
```

- `peripheral`: Bluetooth device object

### Device disconnection callback method

```objective-c
- (void)fbOnDisconnectAtChannelWithBlock:(FBOnDisconnectAtChannelBlock)fbBlock;

typedef void (^FBOnDisconnectAtChannelBlock)(CBCentralManager *central, CBPeripheral *peripheral, NSError * _Nullable error);
```

- `peripheral`: Bluetooth device object

### Bluetooth system error callback method

```objective-c
- (void)fbBluetoothSystemErrorWithBlock:(FBBluetoothSystemErrorBlock)fbBlock;

typedef void (^FBBluetoothSystemErrorBlock)(id object1, id object2, NSError * _Nullable error);
```

- `object1`: Device object 1
- `object2`: Device object 2

### Get Bluetooth status

```objective-c
- (CBManagerState)getFBCentralManagerDidUpdateState;
```

### Start scanning device

```objective-c
- (void)scanForPeripherals;
```

### Stop scanning peripherals

```objective-c
- (void)cancelScan;
```

### Connect to a device

```objective-c
- (void)connectToPeripheral:(CBPeripheral * _Nonnull)peripheral;
```

- `peripheral`: The device to connect to

### Disconnect the device and choose whether to clear the connection history

NO: keep the connection history. This is only a temporary disconnection; device information, keys and other data are kept, and `tryLastConnection` can be called to restore the connection when needed. YES: clear the connection history, device information, keys and other data, and disconnect completely.

```objective-c
- (void)disconnectPeripheralAndClearHistory:(BOOL)clearHistory;
```

- `clearHistory`: Whether to clear the connection history

### Gets the currently connected device

```objective-c
- (CBPeripheral * _Nullable)getConnectedPeripheral;
```

### Gets the name of the currently connected device

```objective-c
- (NSString * _Nullable)getConnectedDeviceName;
```

### Gets the MAC address of the currently connected device

```objective-c
- (NSString * _Nullable)getConnectedDeviceMacAddress;
```

### Whether the device is connected

```objective-c
- (BOOL)IsTheDeviceConnected;
```

### Whether the device is initialized (commands can be sent after initialization)

```objective-c
- (BOOL)IsTheDeviceReady;
```

### Try to restore the last connection (managed by the SDK, normally no need to call it)

```objective-c
- (void)tryLastConnection;
```

### Get whether the command queue is currently idle

```objective-c
- (BOOL)commandQueueIdle;
```

### Callback when the command queue is idle

```objective-c
- (void)commandQueueIdleWithCallback:(FBCommandQueueIdleBlock)callback;

typedef void (^FBCommandQueueIdleBlock)(void);
```

## Device capability flags（FBFirmwareVersionObject）

Devices support different features. Before calling an API, check whether the device supports it with `FBAllConfigObject.firmwareConfig`. After the first binding, you need to get the device hardware information (`fbGetHardwareInformationDataWithBlock:`); the values are available after it succeeds.

```objective-c
+ (FBFirmwareVersionObject *)firmwareConfig;
```

For `BOOL` flags, YES means supported and NO means not supported.

| Property | Type | Description |
| :--- | :--- | :--- |
| `updateUTC` | `NSInteger` | Last update time, non-zero indicates that the following data values are valid |
| `structVersion` | `NSInteger` | Structure version |
| `chipManufacturer` | `FB_CHIPMANUFACTURERTYPE` | Chip manufacturer |
| `hardwareIdentifier` | `NSString *` | Hardware identifier |
| `mac` | `NSString *` | MAC address |
| `hardWareVersion` | `NSString *` | Hardware version |
| `firmwareVersion` | `NSString *` | Firmware version |
| `UI_Version` | `NSString *` | UI version |
| `protocolVeriosn` | `NSString *` | Protocol version |
| `deviceName` | `NSString *` | Device name |
| `deviceID` | `NSInteger` | Device ID |
| `deviceSN` | `NSString *` | Device SN |
| `deviceIMEI` | `NSString *` | Device IMEI number |
| `firmwareUpdateTime` | `NSString *` | Firmware update date |
| `fitNumber` | `NSString *` | Matching number |
| `QR_code` | `NSInteger` | QR code information |
| `Mac_QR_code_version` | `NSInteger` | Mac QR code version |
| `display_model` | `NSInteger` | Display model |
| `TP_model` | `NSInteger` | TP model |
| `shape` | `NSInteger` | Watch dial shape, 0: rectangle, 1: circle, 2: square |
| `watchDisplayWide` | `NSInteger` | Watch display width |
| `watchDisplayHigh` | `NSInteger` | Watch display height |
| `watchDisplayRadius` | `NSInteger` | Watch display corner radius |
| `dialThumbnailDisplayWide` | `NSInteger` | Dial thumbnail width |
| `dialThumbnailDisplayHigh` | `NSInteger` | Dial thumbnail height |
| `dialThumbnailDisplayRadius` | `NSInteger` | Dial thumbnail corner radius |
| `audioTimeVersion` | `NSString *` | Audio library version |
| `adaptNumber` | `NSInteger` | Adaptation number |
| `hardfaultAddress` | `NSInteger` | Hardfault information space address |
| `hardfaultSize` | `NSInteger` | Hardfault information space size |
| `systemAddress` | `NSInteger` | System parameter space address |
| `systemSize` | `NSInteger` | System parameter space size |
| `nandFlashID` | `NSInteger` | nandFlashID |
| `norFlashID` | `NSInteger` | norFlashID |
| `useTimeZone` | `BOOL` | Whether the time zone is needed. NO: the time zone is not used (set it to 0). It is already added to UTC, so record timestamps are RTC (RTC = UTC + time zone offset in seconds). YES: the time zone is used (it must be set correctly) and all record timestamps are UTC |
| `useCompress` | `BOOL` | Whether the compression algorithm is needed (dial). NO: use ordinary algorithm, YES: use compression algorithm |
| `supportQuickReply` | `BOOL` | Whether quick reply to incoming calls is supported |
| `supportGPS` | `BOOL` | Whether GPS interconnection is supported |
| `support_14days_Weather` | `BOOL` | Whether the weather forecast for the next 14 days is supported (compared with the old version, the old version only supports the weather forecast for the next 5 days) |
| `supportMoreSports` | `BOOL` | Whether pushing more sports is supported |
| `supportMoreWeather` | `BOOL` | Whether more weather types are supported (compared with the old version, add "moderate rain, rainstorm") |
| `supportFavContacts` | `BOOL` | Whether synchronizing favorite contacts is supported |
| `favContactsCount` | `NSInteger` | Number of favorite contacts supported |
| `supportHrWarning` | `BOOL` | Whether it supports exercise heart rate warning |
| `supportSportTarget` | `BOOL` | Whether setting sports targets is supported |
| `supportNotDisturb` | `BOOL` | Whether the do not disturb setting is supported |
| `supportBinding` | `BOOL` | Whether key binding is supported |
| `supportPrivatePushDial` | `BOOL` | Whether it supports using private protocol to push online dial |
| `supportWristScreen` | `BOOL` | Whether setting wrist-raise screen-on information is supported |
| `supportCalls` | `BOOL` | Whether calls are supported |
| `supportSetAlarmClock` | `BOOL` | Whether the app can set reminders / alarm clocks |
| `supportDisplayRemarks` | `BOOL` | Whether it supports memo reminder / alarm clock display remarks |
| `alarmMaximumCount` | `int` | Maximum number of reminders/alarm clocks. Valid only when `supportSetAlarmClock` is YES |
| `support_ota_progress` | `BOOL` | Whether OTA progress feedback is supported (firmware / dial / sports download, etc.) |
| `support_audio_call_switch` | `BOOL` | Whether to support audio and call switch setting and acquisition |
| `support_hr_spo2_stress_switch` | `BOOL` | Whether to support heart rate, blood oxygen and mental stress switch setting |
| `supportBloodPressure` | `BOOL` | Whether to support blood pressure function |
| `supportMentalStress` | `BOOL` | Whether to support mental stress function |
| `supportMultipleSports` | `BOOL` | Whether pushing multiple sports modes at once is supported |
| `supportMultipleSportsCount` | `NSInteger` | Number of sports modes that can be pushed at once, 0 means not supported. Used in conjunction with the above parameter `supportMultipleSports` |
| `supportHeartRateControl` | `BOOL` | Whether to support daily heart rate detection switch control |
| `supportBloodOxygenControl` | `BOOL` | Whether to support daily blood oxygen detection switch control |
| `supportBloodPressureControl` | `BOOL` | Whether to support daily blood pressure detection switch control |
| `supportMentalStressControl` | `BOOL` | Whether to support daily mental stress detection switch control |
| `supportSetSystemFunctionSwitch` | `BOOL` | Whether to support the setting of the system function switch and the command of obtaining big data（0252H / 0352H） |
| `supportSporadicNaps` | `BOOL` | Whether to support sporadic naps |
| `supportAntiAliasing` | `BOOL` | Whether to support custom dial anti-aliasing |
| `supportAdaptNumberVerifyOTA` | `BOOL` | Whether to support OTA notification command with adaptation number verification |
| `support_hardfault_system_info` | `BOOL` | Whether to support hardfault information and system parameter reading |
| `support_dial_CRC_check` | `BOOL` | Whether to support dial CRC check |
| `supportRestingHeartRate` | `BOOL` | Whether to support resting heart rate |
| `supportAGPS` | `BOOL` | Whether to support AGPS positioning |
| `supportPatchVersion` | `BOOL` | Whether to support PATCH version field |
| `supportSchedule` | `BOOL` | Whether to support schedule function |
| `supportEmergencyContact` | `BOOL` | Whether to support emergency contact settings |
| `emergencyContactsCount` | `NSInteger` | Number of emergency contacts supported |
| `supportWeatherCityName` | `BOOL` | Whether to support today's weather display city name |
| `supportJsApp` | `BOOL` | Whether to support JS applications |
| `supportMultimediaSpace` | `BOOL` | Whether to support multimedia space |
| `supportVideoDial` | `BOOL` | Whether to support video dial |
| `supportSetRingtone` | `BOOL` | Whether to support setting ringtones |
| `messageRingtoneCount` | `NSInteger` | Number of message alert tones that can be pushed |
| `callRingtoneCount` | `NSInteger` | Number of incoming call ringtones that can be pushed |
| `alarmRingtoneCount` | `NSInteger` | Number of alarm ringtones that can be pushed |
| `supportReadingSystemLog` | `BOOL` | Whether to support reading system logs |
| `supportEphemerisCompPackage` | `BOOL` | Whether to support ephemeris file synthesis package |
| `supportVolumeGainCompensation` | `BOOL` | Whether to support volume gain compensation |
| `supportJsiChannel` | `BOOL` | Whether to support JSI channel |
| `supportOfflineVoice` | `BOOL` | Whether to support offline voice |
| `socID` | `NSString *` | socID used to request the GOMORE authorization code |
| `supportOpus` | `BOOL` | Whether to support opus format audio |
| `supportMeeting` | `BOOL` | Whether to support meeting minutes |
| `supportPhotoAlbum` | `BOOL` | Whether to support photo album |
| `supportEbooks` | `BOOL` | Whether to support e-books |
| `supportMusic` | `BOOL` | Whether to support music |
| `supportVideo` | `BOOL` | Whether to support video |
| `supportGames` | `BOOL` | Whether to support games |
| `supportQR_AS_MTG` | `BOOL` | Whether the QR code payment reminder for AiShan meeting minutes is supported |
| `supportDiffDials` | `BOOL` | Whether AI dials and album dials are distinguished |
| `supportMsgBitExpansion` | `BOOL` | Whether to support message bit expansion |
| `supportNFC` | `BOOL` | Whether to support NFC |
| `supportAirPressure` | `BOOL` | Whether to support air pressure |
| `supportWeChat` | `BOOL` | Whether to support WeChat |
| `supportBloodComponents` | `BOOL` | Whether to support Blood components |
| `supportBloodSugar` | `BOOL` | Whether to support Blood sugar |
| `supportBloodComponentControl` | `BOOL` | Whether to support daily blood component detection switch control |
| `supportBloodSugarControl` | `BOOL` | Whether to support daily blood sugar detection switch control |
| `supportBloodComponentPrivate` | `BOOL` | Whether to support private mode for blood components |
| `supportBloodSugarPrivate` | `BOOL` | Whether to support private mode for blood sugar |
| `supportBloodPressurePrivate` | `BOOL` | Whether to support private mode for blood pressure |
| `supportInfineonWalletPayment` | `BOOL` | Whether to support Infineon wallet payment |

<a id="fb_chipmanufacturertype"></a>

```objective-c
/** 芯片厂商｜Chip manufacturer */
typedef NS_ENUM (NSInteger, FB_CHIPMANUFACTURERTYPE) {
    FB_CHIPMANUFACTURERTYPE_RTK_876x    = 0,    //瑞昱876x_Gui｜Realtek 876x_Gui
    FB_CHIPMANUFACTURERTYPE_HISI        = 1,    //海思UIKit｜HiSilicon UIKit
    FB_CHIPMANUFACTURERTYPE_RTK_877x    = 2,    //瑞昱877x_HoneyGui｜Realtek 877x_HoneyGui
    // 更多... 待拓展｜More... To be expanded
};
```

## Basic control and query API（FBAtCommand）

Use it through `FBAtCommand.sharedInstance`. The following two result callbacks are common and are not repeated for each API:

```objective-c
// 设置（Set）结果回调，error 为 nil 时代表成功｜Set result callback. A nil error means success
typedef void (^FBResultCallBackBlock)(NSError * _Nullable error);

// 获取（Get）结果回调，responseObject 的含义见各接口｜Get result callback. For the meaning of responseObject, see each API
typedef void (^FBGet_AT_ResultCallBackBlock)(NSInteger responseObject, NSError * _Nullable error);
```

APIs named "Receive the callback ..." or "Listen for ..." register callbacks. Set them once when initializing the SDK.

### Get device power information

```objective-c
- (void)fbReqBatteryStatusDataWithBlock:(FBReqBatteryStatusBlock _Nonnull)fbBlock;

typedef void (^FBReqBatteryStatusBlock)(FBBatteryInfoModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Device power information

<a id="fbbatteryinfomodel"></a>

```objective-c
/** 手表设备电量信息｜Watch device battery info */
@interface FBBatteryInfoModel : NSObject

/** 电池电量状态｜Battery state */
@property (nonatomic, assign) FB_BATTERYLEVEL batteryState;

/** 电池电量 | Battery level */
@property (nonatomic, assign) NSInteger batteryLevel;
@end
```

<a id="fb_batterylevel"></a>

```objective-c
/** 电池电量等级｜Battery level */
typedef NS_ENUM (NSInteger, FB_BATTERYLEVEL) {
    BATT_NORMAL    = 0,  //正常｜Normal
    BATT_LOW_POWER = 1,  //低压｜Low power
    BATT_CHARGING  = 2,  //充电中｜Charging
    BATT_FULL      = 3,  //电池满｜Full power
};
```

### Get device version information

```objective-c
- (void)fbReqDeviceVersionDataWithBlock:(FBReqDeviceVersionBlock _Nonnull)fbBlock;

typedef void (^FBReqDeviceVersionBlock)(FBDeviceVersionModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Device version information

<a id="fbdeviceversionmodel"></a>

```objective-c
/** 设备版本信息｜Device version information */
@interface FBDeviceVersionModel : NSObject

/** 硬件版本号｜Hardware version number */
@property (nonatomic, copy) NSString *hardwareVersion;

/** 软件版本号｜Software version number */
@property (nonatomic, copy) NSString *softwareVersion;
@end
```

### Get protocol version information

```objective-c
- (void)fbReqProtocolVersionDataWithBlock:(FBReqProtocolVersionBlock _Nonnull)fbBlock;

typedef void (^FBReqProtocolVersionBlock)(NSString * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Protocol version information

### Get the device MTU value

The SDK calls this automatically when connecting to the device. The app normally does not need to call it.

```objective-c
- (void)fbGetConnectionMTUWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`: Device MTU value

### Reply device MTU value

The SDK calls this automatically when connecting to the device. The app normally does not need to call it.

```objective-c
- (void)fbReqConnectionMTUData:(NSInteger)MTU withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `MTU`: MTU value

### Set the current system type

The SDK calls this automatically when connecting to the device. The app normally does not need to call it.

```objective-c
- (void)fbUpSystemIdentificationWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Get UTC time

```objective-c
- (void)fbReqUTCTimeDataWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`: UTC time (seconds)

### Get the time zone

```objective-c
- (void)fbReqTimezoneDataWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`: Time zone (minutes)

### Synchronize UTC time

Not recommended. Use `fbAutomaticallySynchronizeSystemTimeWithBlock:` instead.

```objective-c
- (void)fbSynchronizeUTCTimeWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Set time zone

Not recommended. Use `fbAutomaticallySynchronizeSystemTimeWithBlock:` instead.

```objective-c
- (void)fbUpTimezoneMinuteData:(NSInteger)timeZoneMinute withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `timeZoneMinute`: Time zone offset time (unit: minute)

### Set system time (Synchronize UTC time + Set time zone)

Internally calls both [Synchronize UTC time] and [Set time zone], so there is no need to call them separately.

```objective-c
- (void)fbAutomaticallySynchronizeSystemTimeWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Set the time display mode

```objective-c
- (void)fbUpTimeModeData:(FB_TIMEDISPLAYMODE)hoursMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `hoursMode`: time display mode

<a id="fb_timedisplaymode"></a>

```objective-c
/** 时间显示模式｜Time display mode */
typedef NS_ENUM (NSInteger, FB_TIMEDISPLAYMODE) {
    FB_TimeDisplayMode12Hours = 12,  //12小时制｜12 hour system
    FB_TimeDisplayMode24Hours = 24,  //24小时制｜24 hour system
};
```

### Set language

```objective-c
- (void)fbUpLanguageData:(FB_LANGUAGES)language withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `language`: language

Refer to: [`FB_LANGUAGES`](#fb_languages)

### Set distance unit

```objective-c
- (void)fbUpDistanceUnitData:(FB_DISTANCEUNIT)units withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `units`: Distance units

<a id="fb_distanceunit"></a>

```objective-c
/** 距离单位 ｜Distance unit */
typedef NS_ENUM (NSInteger, FB_DISTANCEUNIT) {
    FB_EnglishUnits = 0,  //英制单位｜English units
    FB_MetricUnit   = 1,  //公制单位｜Metric unit
};
```

### Set the vibration reminder switch

```objective-c
- (void)fbUpShakeAlterSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`: NO: off YES: on

### Set the switch to turn on the screen by raising your wrist

```objective-c
- (void)fbUpWristSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`: NO: off YES: on

### Enter/exit camera mode

```objective-c
- (void)fbUpTakePhotoStatusData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`: NO: Exit YES: Enter

### Turn on/off data stream

Before turning it on, register the callback with `fbStreamDataHandlerWithBlock:` to receive the stream data.

```objective-c
- (void)fbUpDataStreamData:(NSInteger)second withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `second`: Data return time interval (in seconds), 0 means off

### Set the heart rate switch

```objective-c
- (void)fbUpHeartRateData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`: NO: off YES: on

### Switch low-speed/high-speed connection

The SDK switches to high speed automatically before big-data synchronization and OTA. The app normally does not need to call it.

```objective-c
- (void)fbUpHighAndLowSpeedConnectionWithSwitchMode:(BOOL)switchMode withBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`: NO: low speed YES: high speed
- `responseObject`: Current connection speed. 1: high speed, 0: low speed

### Receive the callback when the device takes a photo

Called when the photo button is tapped on the device

```objective-c
- (void)fbUpTakePhotoClickDataWithBlock:(FBUpTakePhotoClickBlock _Nonnull)fbBlock;

typedef void (^FBUpTakePhotoClickBlock)(void);
```

### Find the device from the phone

```objective-c
- (void)fbUpFindDeviceDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Receive the callback that the device is confirmed to be found

Called when the user confirms on the device after the phone has found it

```objective-c
- (void)fbUpDeviceConfirmedFoundDataWithBlock:(FBDeviceConfirmationFoundBlock _Nonnull)fbBlock;

typedef void (^FBDeviceConfirmationFoundBlock)(void);
```

### Confirm that the phone is found

After the device has found the phone, the app calls this method to make the device stop searching

```objective-c
- (void)fbUpPhoneConfirmedFoundDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Receive the callback that the device is looking for the phone

Called when "Find phone" is tapped on the device

```objective-c
- (void)fbUpFindPhoneDataWithBlock:(FBUpFindPhoneBlock _Nonnull)fbBlock;

typedef void (^FBUpFindPhoneBlock)(void);
```

### Receive the callback that the device stops looking for the phone

Called when finding the phone is canceled on the device

```objective-c
- (void)fbAbandonFindingPhoneWithBlock:(FBAbandonFindingPhoneBlock _Nonnull)fbBlock;

typedef void (^FBAbandonFindingPhoneBlock)(void);
```

### Receive the callback of successful Bluetooth pairing

Called when the device is paired with the phone system

```objective-c
- (void)fbUpPairingCompleteDataWithBlock:(FBUpPairingCompleteBlock _Nonnull)fbBlock;

typedef void (^FBUpPairingCompleteBlock)(void);
```

### Reboot the device

```objective-c
- (void)fbUpRebootDeviceDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Restore factory settings

```objective-c
- (void)fbUpResetDeviceDataWithShutdown:(BOOL)shutdown withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `shutdown`: Whether to shut down after restoring factory settings, NO: restart, YES: shut down

### Soft shutdown

```objective-c
- (void)fbUpSoftDownDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Start OTA upgrade mode

```objective-c
- (void)fbUpOpenOTADataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Security confirmation

```objective-c
- (void)fbUpSafetyConfirmDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Start/Exit Self-Test Mode

```objective-c
- (void)fbUpSelfTestData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`: NO: Exit YES: Start

### Clear user information

```objective-c
- (void)fbUpClearUserInfoDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Clear activity data

```objective-c
- (void)fbUpClearSportDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Set the device to actively disconnect

```objective-c
- (void)fbUpDisConnectDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Interface jump test

```objective-c
- (void)fbUpInterfaceJumpTestCode:(NSInteger)interfaceCode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `interfaceCode`: Code of the target screen

### Set female physiological state

```objective-c
- (void)fbUpFemalePhysiologicalStateData:(FB_FEMALEPHYSIOLOGICALSTATE)stateCode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `stateCode`: Female physiological state

<a id="fb_femalephysiologicalstate"></a>

```objective-c
/** 女性生理状态 ｜Female physiological state */
typedef NS_ENUM (NSInteger, FB_FEMALEPHYSIOLOGICALSTATE) {
    FB_FPS_NotUsed              = 0,  //未启用｜Not used
    FB_FPS_Pregnancy            = 1,  //怀孕期｜Pregnancy
    FB_FPS_Menstruation         = 2,  //月经期｜Menstruation
    FB_FPS_Safety               = 3,  //安全期｜Safety period
    FB_FPS_Ovulation            = 4,  //排卵期｜During ovulation
    FB_FPS_OvulationDay         = 5,  //排卵日｜Ovulation day
    FB_FPS_PregnancyPreparation = 6,  //备孕期｜Pregnancy preparation period
};
```

### Get unused reminder/alarm clock ID

Before creating a reminder/alarm in the app, call this API to get an available ID.

```objective-c
- (void)fbGetUnusedClockIDWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`: Available ID

### Enable/exit sprint mode

When enabled, sports details are collected once per second instead of once per minute.

```objective-c
- (void)fbUpSprintMode:(FB_SPRINTMODE)mode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `mode`: Off / on

<a id="fb_sprintmode"></a>

```objective-c
/** 短跑模式 ｜Sprint mode */
typedef NS_ENUM (NSInteger, FB_SPRINTMODE) {
    FB_SPRINTMODE_OFF = 0,  //关闭｜Close
    FB_SPRINTMODE_ON  = 1,  //开启｜Open
};
```

### Listen for device location requests

When the app receives this callback, it needs to report its location to the device once.

```objective-c
- (void)fbUpPositioningSwitchWithBlock:(FBUpPositioningSwitchBlock _Nonnull)fbBlock;

typedef void (^FBUpPositioningSwitchBlock)(void);
```

Related API: `fbPushMobileLocationInformationWithLongitude:withLatitude:withBlock:`

### OTA type notification

```objective-c
- (void)fbUpOTANotificationWithType:(FB_OTANOTIFICATION)type withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `type`: OTA type

Refer to: [`FB_OTANOTIFICATION`](#fb_otanotification)

### Enter/Exit production mode

```objective-c
- (void)fbUpProductionTestModeIsOpen:(BOOL)isOpen withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `isOpen`: YES: enter production test mode, NO: exit production test mode

### Listen for function status changes on the device

```objective-c
- (void)fbReceiveFunctionSwitchSynchronizationWithBlock:(FBReceiveFunctionSwitchSynchronizationBlock _Nonnull)fbBlock;

typedef void (^FBReceiveFunctionSwitchSynchronizationBlock)(FBWatchFunctionChangeNoticeModel * _Nullable responseObject);
```

<a id="fbwatchfunctionchangenoticemodel"></a>

```objective-c
/** 手表设备功能变更通知｜Watch device function change notice */
@interface FBWatchFunctionChangeNoticeModel : NSObject

/** 变更的功能 | Changed functions */
@property (nonatomic, assign) EM_FUNC_SWITCH functionMode;

/**
 功能更改值 | Function change value
 @note 根据变更的功能类型，功能更改值代表的含义不同，具体参考上述枚举【EM_FUNC_SWITCH】｜According to the changed function type, the meaning of the function change value is different. Refer to the above enumeration【EM_FUNC_SWITCH】for details
*/
@property (nonatomic, assign) NSInteger functionChangeValue;
@end
```

<a id="em_func_switch"></a>

```objective-c
/** 功能开关状态同步｜Function switch state synchronization */
typedef NS_ENUM (NSInteger, EM_FUNC_SWITCH) {
    FS_NULL                     = 0,   //无｜Nothing
    FS_SENSOR_GATHER            = 1,   //体征数据采集总开关状态，0关1开｜Sign data acquisition master switch status, 0 off and 1 on
    FS_MOTOR_ENABLE             = 2,   //振动开关状态，0关1开｜Vibration switch status, 0 off, 1 on
    FS_DONT_DISTURB_WARN        = 3,   //勿扰开关状态，0关1开｜Do not disturb switch status, 0 off and 1 on
    FS_CLOCK_1_WARN             = 4,   //闹钟 1 的开关状态，0关1开｜Alarm 1 switch status, 0 off and 1 on
    FS_CLOCK_2_WARN             = 5,   //闹钟 2 的开关状态，0关1开｜Alarm 2 switch status, 0 off and 1 on
    FS_CLOCK_3_WARN             = 6,   //闹钟 3 的开关状态，0关1开｜Alarm 3 switch status, 0 off and 1 on
    FS_CLOCK_4_WARN             = 7,   //闹钟 4 的开关状态，0关1开｜Alarm 4 switch status, 0 off and 1 on
    FS_CLOCK_5_WARN             = 8,   //闹钟 5 的开关状态，0关1开｜Alarm 5 switch status, 0 off and 1 on
    FS_LOWBATTERY_WARN          = 9,   //低压提醒功能开关状态，0关1开｜Low voltage reminder function switch status, 0 off and 1 on
    FS_TARGET_DAY_WARN          = 10,  //日目标提醒检测总开关状态，0关1开｜Daily target alert detection master switch status, 0 off and 1 on
    FS_TARGET_WEEK_WARN         = 11,  //周目标提醒检测总开关状态，0关1开｜Weekly target alert detection master switch status, 0 off and 1 on
    FS_TARGET_SELF_WARN         = 12,  //自我鼓励目标提醒检测总开关状态，0关1开｜Self encouragement target alert detection master switch status, 0 off and 1 on
    FS_HEARTRATE_LEVEL_WARN     = 13,  //心率超标提醒开关状态，为0关 非0开｜The heart rate exceeds the limit reminder switch status, which is 0 off and not 0 on
    FS_WEARING_STATE_WARN       = 14,  //佩戴状态，0未佩戴1佩戴｜Wearing status, 0 not wearing, 1 wearing
    FS_TAKEPHOTOS_WARN          = 15,  //拍照模式开关状态，0关1开｜Photo mode switch status, 0 off and 1 on
    FS_STATEOFCHARGE_WARN       = 16,  //设备充电状态更新，0放电状态、1低压状态、2充电状态、3充满状态｜The charging state of the equipment is updated, including 0 discharge state, 1 low voltage state, 2 charging state and 3 full state
    FS_MUSICINTERFACESTATUS     = 17,  //进入音乐界面状态｜Music interface status
    FS_BRIGHTSCREENTIMECHANGES  = 18,  //亮屏时长改变｜The duration of bright screen changes
    FS_WRISTLIFT_WARN           = 19,  //抬腕开关状态，0关1开｜Wrist lifting switch status, 0 off and 1 on
    FS_PERCENTAGE_BATTERY       = 20,  //当前电池电量百分比｜Current battery power percentage
    FS_WATER_DRINKING_WARN      = 21,  //喝水提醒开关状态，0关1开｜Water drinking reminder switch status, 0 off and 1 on
    FS_SEDENTARY_WARN           = 22,  //久坐提醒开关状态，0关1开｜Sedentary reminder switch status, 0 off and 1 on
    FS_OTA_PERCENTAGE           = 23,  //OTA百分比｜OTA percentage
    FS_MUTE_SWITCH              = 24,  //静音开关同步（安卓专用）｜Mute switch synchronization (Android only)
    FS_OTA_INTERFACE_STATUS     = 25,  //手表OTA升级界面状态，1进入OTA界面，0退出OTA界面｜Watch OTA upgrade interface status, 1 enters the OTA interface, 0 exits the OTA interface
    FS_ALARMCLOCK_CHANGENOTICE  = 26,  //手表记事提醒/闹钟信息变更通知事件｜Watch reminder / alarm clock information change notification event
    FS_TIMING_HR_WARN           = 28, //定时心率检测开关状态，0关1开｜Timing heart rate detection switch status, 0 off 1 on
    FS_TIMING_SPO2_WARN         = 29, //定时血氧检测开关状态，0关1开｜Timing blood oxygen detection switch status, 0 off 1 on
    FS_TIMING_STRESS_WARN       = 30, //定时精神压力检测开关状态，0关1开｜Timing mental stress detection switch status, 0 off 1 on
    FS_CALLAUDIO_WARN           = 31, //通话音频开关状态，0关1开｜Call audio switch status, 0 off 1 on
    FS_MULTIMEDIAAUDIO_WARN     = 32, //多媒体音频开关状态，0关1开｜Multimedia audio switch status, 0 off 1 on
    FS_TIMING_BP_WARN           = 33, //定时血压检测开关状态，0关1开｜Timing blood pressure detection switch status, 0 off 1 on
    FS_DEVICE_EXCEPTION_WARN    = 34, //设备异常信息读取请求｜Device exception information read request
    FS_AGPS_LOCATION_REQUEST    = 35, //AGPS位置基础信息(经纬度UTC)请求｜AGPS location basic information (longitude and latitude UTC) request
    FS_AGPS_EPHEMERIS_REQUEST   = 36, //AGPS星历数据请求｜AGPS ephemeris data request
    FS_SCHEDULE_CHANGENOTICE    = 37, //日程信息变更通知事件｜Schedule information change notification event
    FS_ALI_RIDE_CODE_NOTIFY     = 38, //阿里乘车码通知事件｜Ali ride code notification event
    FS_ALIPAY_BINDING_NOTIFY    = 39, //支付宝绑定界面进出提示｜Alipay binding interface entry and exit prompts
    FS_RINGTONE_LIST_NOTICE     = 40, //铃声文件列表更新通知，0消息提示音 1来电铃声 2闹钟铃声｜Ringtone file list update notification, 0 message alert tone 1 incoming call ringtone 2 alarm ringtone
    FS_RINGTONE_SET_NOTICE      = 41, //铃声设置更新通知，0消息提示音 1来电铃声 2闹钟铃声｜Ringtone settings update notification, 0 message alert tone 1 incoming call ringtone 2 alarm ringtone
    FS_MULTIMEDIA_LIST_NOTIFY   = 42, //多媒体文件列表更新通知，0电子书 1视频 2音乐｜Multimedia file list update notification, 0 e-books 1 video 2 music
    FS_OFFLINEVOICE_AUTH_NOTIFY = 48, //离线语音授权码请求｜Offline voice authorization code request
    FS_OFFLINEVOICE_WARN_NOTIFY = 49, //离线语音开关状态更新，0关1开｜Offline voice switch status update, 0 off 1 on
    FS_DATA_SYNC_NOTIFY         = 51, //数据同步通知，1手动测量数据 2运动数据 3睡眠报告｜Data synchronization notification, 1 manual measurement data 2 exercise data 3 sleep report
    FS_WEATHER_REQUEST_NOTIFY   = 53, //天气请求通知｜Weather request notification
    FS_NFC_REQUEST_NOTIFY       = 54, //NFC请求远程破解密钥通知｜NFC request remote key cracking
    FS_EXIT_GAME_NOTIFY         = 55, //游戏关闭通知｜Game shutdown notification
    FS_AIR_PRESSURE_REQUEST     = 56, //请求海平面标准气压值校准｜Request sea level standard pressure calibration
    FS_NFC_R_START_NOTIFY       = 57, //NFC开始读卡通知｜NFC card reading start notification
    FS_NFC_R_FAILURE_NOTIFY     = 58, //NFC读卡失败通知｜NFC card reading failure notification
    FS_NFC_R_SUCCESS_NOTIFY     = 59, //NFC读卡成功通知｜NFC card reading success notification
    FS_TIMING_BG_WARN           = 60, //定时血糖采集开关状态，0关1开｜Timed blood glucose collection switch status, 0 off 1 on
    FS_TIMING_BC_WARN           = 61, //定时血液成分采集开关状态，0关1开｜Timed blood component collection switch status, 0 off 1 on
    FS_OTHER_EXPAND             = 255  //更多功能待拓展｜More functions to be expanded
};
```

### Set temperature unit

```objective-c
- (void)fbUpTemperatureUnitWithUnit:(FB_TEMPERATUREUNIT)unit withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `unit`: Temperature unit

<a id="fb_temperatureunit"></a>

```objective-c
/** 温度单位｜Temperature unit */
typedef NS_ENUM (NSInteger, FB_TEMPERATUREUNIT) {
    FB_Centigrade       = 0,  //摄氏度C｜Centigrade(C)
    FB_FahrenheitDegree = 1,  //华氏度F｜Fahrenheit degree(F)
};
```

### Get the screen-on duration

```objective-c
- (void)fbGetTheDurationOfBrightScreenWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`: Screen-on duration (seconds)

### Set the screen-on duration

```objective-c
- (void)fbSetTheDurationOfBrightScreenWithDuration:(int)duration withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `duration`: Screen-on duration, in seconds

### Switch to the specified watch face

If the maximum number of dials supported by the system is exceeded, the maximum number of dials supported by the system is returned

```objective-c
- (void)fbTogglesTheSpecifiedDialWithIndex:(int)index withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `index`: `index`: built-in dial number index; `10+index`: dynamic dial number index; `20+index`: custom dial number index

### Set vibration feedback

```objective-c
- (void)fbVibrationFeedbackSwitchWithMode:(BOOL)mode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `mode`: YES: on, NO: off

### Get the current binding status of the device

```objective-c
- (void)fbGetBindingStatusRequestWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`: Device binding status, 0: not bound, non-zero: bound

### Request to bind the device

```objective-c
- (void)fbBindDeviceRequest:(NSString * _Nullable)macAddress withBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `macAddress`: MAC address of the watch. Optional: when nil, the SDK handles it internally. Passing nil is recommended
- `responseObject`: Device binding result: 0 refused, 1 agreed, 2 already bound, 3 confirmation timeout, 4 wrong key submitted, 5 correct key submitted, 6 no binding needed

### Request to unbind the device

```objective-c
- (void)fbUnbindDeviceRequest:(NSString * _Nullable)macAddress withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `macAddress`: MAC address of the watch. Optional: when nil, the SDK handles it internally. Passing nil is recommended

### Get resting heart rate for the day

```objective-c
- (void)fbGetRestingHeartRateOfTheDayWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`: Resting heart rate of the day

### Get the specified prompt function

```objective-c
- (void)fbGetPromptFunctionWithMode:(FB_PROMPTFUNCTION)mode withBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `mode`: Specified prompt function
- `responseObject`: Prompt threshold. The prompt is given when it is greater than 0; 0 means off

<a id="fb_promptfunction"></a>

```objective-c
/** 指定提示功能｜Specify prompt function */
typedef NS_ENUM (NSInteger, FB_PROMPTFUNCTION) {
    FB_ExerciseHeartRate = 1,  //运动心率超高提示｜Exercise heart rate ultra-high prompt
    // 更多... 待拓展｜More... To be expanded
};
```

### Set the specified prompt function

```objective-c
- (void)fbSetPromptFunctionWithMode:(FB_PROMPTFUNCTION)mode withThreshold:(NSInteger)threshold withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `mode`: Specified prompt function
- `threshold`: Prompt threshold. The prompt is given when it is greater than 0; 0 turns it off

Refer to: [`FB_PROMPTFUNCTION`](#fb_promptfunction)

### Get the current exercise state

```objective-c
- (void)fbGetCurrentExerciseStateStatusWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`: Motion status. 0: stopped, 1: in progress, 2: paused, 3: GPS motion in progress, 4: GPS motion paused

### Synchronize the GPS motion status from the app to the device

```objective-c
- (void)fbSynchronizationGPS_MotionWithModel:(FBGPSMotionActionModel *)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`: GPS motion status information

<a id="fbgpsmotionactionmodel"></a>

```objective-c
/** GPS运动状态信息｜GPS motion status information */
@interface FBGPSMotionActionModel : NSObject

/** 运动模式｜Movement mode */
@property (nonatomic, assign) FB_MOTIONMODE MotionMode;

/** GPS运动状态｜GPS Motion status */
@property (nonatomic, assign) FB_GPS_MOTION_STATE MotionState;

/** 当前运动总时间，单位秒｜Total current movement time, in seconds */
@property (nonatomic, assign) NSInteger totalTime;
@end
```

See also: [`FB_MOTIONMODE`](#motion-mode-enumeration-definition-fb_motionmode)

<a id="fb_gps_motion_state"></a>

```objective-c
/** GPS运动状态｜GPS Motion status */
typedef NS_ENUM (NSInteger, FB_GPS_MOTION_STATE) {
    FB_SettingStopMotion  = 0,  //停止运动｜Stop motion
    FB_SettingStartMotion = 1,  //开始运动｜Start motion
    FB_SettingPauseMotion = 2,  //暂停运动｜Pause motion
    FB_SettingKeepMotion  = 3,  //继续运动｜Keep motion
};
```

### Listen for GPS motion status changes on the device

```objective-c
- (void)fbGPS_MotionWatchStatusChangeCallbackWithBlock:(FBGPSMotionWatchStatusChangeBlock _Nonnull)fbBlock;

typedef void (^FBGPSMotionWatchStatusChangeBlock)(FBGPSMotionActionModel * _Nullable responseObject);
```

- `responseObject`: GPS motion status information

Refer to: [`FBGPSMotionActionModel`](#fbgpsmotionactionmodel)

### Timed heart rate detection switch setting

```objective-c
- (void)fbTimingHeartRateDetectionSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`: NO: off YES: on

### Timed blood oxygen detection switch setting

```objective-c
- (void)fbTimingBloodOxygenDetectionSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`: NO: off YES: on

### Timed blood pressure detection switch setting

```objective-c
- (void)fbTimingBloodPressureDetectionSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`: NO: off YES: on

### Timed mental stress detection switch setting

```objective-c
- (void)fbTimingStressDetectionSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`: NO: off YES: on

### Timed blood glucose detection switch setting

```objective-c
- (void)fbTimingBloodGlucoseDetectionSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`: NO: off YES: on

### Timed blood component detection switch setting

```objective-c
- (void)fbTimingBloodComponentDetectionSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`: NO: off YES: on

### Get call audio switch status

```objective-c
- (void)fbGetCallAudioSwitchWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`: 0: off 1: on

### Set call audio switch status

```objective-c
- (void)fbSetCallAudioSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`: NO: off YES: on

### Get the status of the multimedia audio switch

```objective-c
- (void)fbGetMultimediaAudioSwitchWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`: 0: off 1: on

### Set the status of the multimedia audio switch

```objective-c
- (void)fbSetMultimediaAudioSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`: NO: off YES: on

### Get unused schedule information ID

Before creating a schedule in the app, call this API to get an available ID.

```objective-c
- (void)fbGetUnusedScheduleIDWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`: Available ID

### Set volume gain compensation

```objective-c
- (void)fbSetVolumeGainData:(NSInteger)volumeGain withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `volumeGain`: Volume gain compensation, 0 means no compensation

### GPS sports parameter settings (compatible with double-precision sports positioning records)

```objective-c
- (void)fbSettingsGPSSportsParameterWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Set the offline voice wake-up switch

```objective-c
- (void)fbSetOfflineVoiceData:(BOOL)status withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `status`: Switch status, NO off, YES on

### Set the flashlight switch

```objective-c
- (void)fbSetFlashlightData:(BOOL)status withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `status`: Switch status, NO off, YES on

### Get the built-in dial switch mask

```objective-c
- (void)fbGetDialSwitchMaskWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`: Switch mask, enumeration value `FB_DIALSWITCHMASKTYPE`

<a id="fb_dialswitchmasktype"></a>

```objective-c
/** 内置表盘开关掩码类型｜Built-in dial switch mask type */
typedef NS_ENUM (NSInteger, FB_DIALSWITCHMASKTYPE) {
    FB_DIALSWITCHMASK_CLOSE_All     = 0,        //关闭所有｜Close All
    FB_DIALSWITCHMASK_OPEN_1        = 1<<0,     //打开第1个｜Open the 1th
    FB_DIALSWITCHMASK_OPEN_2        = 1<<1,     //打开第2个｜Open the 2th
    FB_DIALSWITCHMASK_OPEN_3        = 1<<2,     //打开第3个｜Open the 3th
    FB_DIALSWITCHMASK_OPEN_4        = 1<<3,     //打开第4个｜Open the 4th
    FB_DIALSWITCHMASK_OPEN_5        = 1<<4,     //打开第5个｜Open the 5th
    FB_DIALSWITCHMASK_OPEN_6        = 1<<5,     //打开第6个｜Open the 6th
    FB_DIALSWITCHMASK_OPEN_7        = 1<<6,     //打开第7个｜Open the 7th
    FB_DIALSWITCHMASK_OPEN_8        = 1<<7,     //打开第8个｜Open the 8th
    FB_DIALSWITCHMASK_OPEN_9        = 1<<8,     //打开第9个｜Open the 9th
    FB_DIALSWITCHMASK_OPEN_10       = 1<<9,     //打开第10个｜Open the 10th
    FB_DIALSWITCHMASK_OPEN_11       = 1<<10,    //打开第11个｜Open the 11th
    FB_DIALSWITCHMASK_OPEN_12       = 1<<11,    //打开第12个｜Open the 12th
    FB_DIALSWITCHMASK_OPEN_13       = 1<<12,    //打开第13个｜Open the 13th
    FB_DIALSWITCHMASK_OPEN_14       = 1<<13,    //打开第14个｜Open the 14th
    FB_DIALSWITCHMASK_OPEN_15       = 1<<14,    //打开第15个｜Open the 15th
    FB_DIALSWITCHMASK_OPEN_16       = 1<<15,    //打开第16个｜Open the 16th
    FB_DIALSWITCHMASK_OPEN_ALL      = 0xFFFF,   //打开所有｜Open All
};
```

### Set the built-in dial switch mask

```objective-c
- (void)fbSetDialSwitchMask:(FB_DIALSWITCHMASKTYPE)switchMask withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMask`: Switch mask, enumeration value `FB_DIALSWITCHMASKTYPE`

Refer to: [`FB_DIALSWITCHMASKTYPE`](#fb_dialswitchmasktype)

### Start/close a game

```objective-c
- (void)fbSetGameStart:(BOOL)start withGameId:(NSString * _Nonnull)gameId withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `start`: YES to start the game / NO to close the game
- `gameId`: Game ID

### Barometric pressure calibration

```objective-c
- (void)fbAirPressureCalibration:(NSInteger)airPressure withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `airPressure`: Air pressure value (unit: Pa)

### Set the device to vibrate once

```objective-c
- (void)fbSetDeviceVibrateOnceWithLevel:(FB_DEVICEVIBRATELEVEL)level withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `level`: Vibration level

<a id="fb_devicevibratelevel"></a>

```objective-c
/** 设备震动等级｜Device vibration level */
typedef NS_ENUM (NSInteger, FB_DEVICEVIBRATELEVEL) {
    FB_DEVICEVIBRATELEVEL_NONE, //不震动｜No vibration
    FB_DEVICEVIBRATELEVEL_1,    //震动等级1｜Vibration level 1
    FB_DEVICEVIBRATELEVEL_2,    //震动等级2｜Vibration level 2
    FB_DEVICEVIBRATELEVEL_3,    //震动等级3｜Vibration level 3
    FB_DEVICEVIBRATELEVEL_4,    //震动等级4｜Vibration level 4
    FB_DEVICEVIBRATELEVEL_5,    //震动等级5｜Vibration level 5
    FB_DEVICEVIBRATELEVEL_6,    //震动等级6｜Vibration level 6
};
```

> `fbResetMACaddressWithBlock:` and `fbReadingWithTotalCount:withCurrentIndex:withBlock:` are for internal use only. Do not call them.

## Record and report synchronization API（FBBgCommand）

Use it through `FBBgCommand.sharedInstance`. Set APIs return the result through `FBResultCallBackBlock`. The callbacks of Get APIs have the following common parameters, which are not repeated for each API:

- `status`: status code [`FB_RET_CMD`](#error-code-enumeration-definition-fb_ret_cmd). `FB_INDATATRANSMISSION` means in progress. `FB_DATATRANSMISSIONDONE` means complete; `responseObject` has a value only then
- `progress`: current progress, 0 to 1
- `error`: error message. Nil means no error

### Get device hardware information

⚠️ Call this API first after binding, and call other APIs only after it succeeds.

When the request succeeds, the local cache of `FBFirmwareVersionObject` is updated automatically. See `FBAllConfigObject.firmwareConfig`

```objective-c
- (void)fbGetHardwareInformationDataWithBlock:(FBGetHardwareInformationBlock _Nonnull)fbBlock;

typedef void (^FBGetHardwareInformationBlock)(FB_RET_CMD status, float progress, FBDeviceInfoModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Device hardware information

<a id="fbdeviceinfomodel"></a>

```objective-c
/** 设备硬件信息｜Device hardware information */
@interface FBDeviceInfoModel : NSObject

/** 结构体版本｜Structure version */
@property (nonatomic, assign) NSInteger structVersion;

/** 芯片厂商｜Chip manufacturer */
@property (nonatomic, assign) FB_CHIPMANUFACTURERTYPE chipManufacturer;

/** 硬件标志｜Hardware logo */
@property (nonatomic, copy) NSString *hardwareIdentifier;

/** mac 地址｜MAC address */
@property (nonatomic, copy) NSString *mac;

/** 硬件版本｜Hardware version */
@property (nonatomic, copy) NSString *hardWareVersion;

/** 固件版本｜Firmware version */
@property (nonatomic, copy) NSString *firmwareVersion;

/** UI版本｜UI version */
@property (nonatomic, copy) NSString *UI_Version;

/** 协议版本｜Protocol version */
@property (nonatomic, copy) NSString *protocolVeriosn;

/** 设备名称｜Equipment name */
@property (nonatomic, copy) NSString *deviceName;

/** 设备ID｜Device ID */
@property (nonatomic, assign) NSInteger deviceID;

/** 设备SN号｜Equipment Sn number */
@property (nonatomic, copy) NSString *deviceSN;

/** 设备IMEI号｜Device IMEI number */
@property (nonatomic, copy) NSString *deviceIMEI;

/** 固件更新日期｜Firmware update date */
@property (nonatomic, copy) NSString *firmwareUpdateTime;

/** 适配号，字符串类型｜Adaptation number */
@property (nonatomic, copy) NSString *fitNumber;

/** 二维码信息｜QR code information */
@property (nonatomic, assign) NSInteger QR_code;

/** MAC二维码版本｜Mac QR code version */
@property (nonatomic, assign) NSInteger Mac_QR_code_version;

/** 显示屏型号｜Display model */
@property (nonatomic, assign) NSInteger display_model;

/** TP型号｜TP model */
@property (nonatomic, assign) NSInteger TP_model;

/**
 手表表盘形状｜Watch dial shape
 @note  shape           手表表盘形状，0:长方形、1:圆形、2:正方形｜Watch dial shape, 0: rectangle, 1: circle, 2: Square
 */
@property (nonatomic, assign) NSInteger shape;

/** 手表显示分辨率宽高｜Watch display resolution width and height */
@property (nonatomic, assign) CGSize watchDisplaySize;

/** 手表显示圆角｜Watch display rounded corners */
@property (nonatomic, assign) NSInteger watchDisplayRadius;

/** 表盘缩略图显示分辨率宽高｜Dial thumbnail display resolution width and height */
@property (nonatomic, assign) CGSize dialThumbnailDisplaySize;

/** 表盘缩略图显示圆角｜Watch face thumbnails display rounded corners */
@property (nonatomic, assign) NSInteger dialThumbnailDisplayRadius;

/** 音频库版本｜Audio library version */
@property (nonatomic, copy) NSString *audioTimeVersion;

/** 适配号，长整形（部分手表支持）｜Adaptation number */
@property (nonatomic, assign) NSInteger adaptNumber;

/** Hardfault信息空间地址｜Hardfault information space address */
@property (nonatomic, assign) NSInteger hardfaultAddress;

/** Hardfault信息空间尺寸｜Hardfault information space size */
@property (nonatomic, assign) NSInteger hardfaultSize;

/** 系统参数空间地址｜System parameter space address */
@property (nonatomic, assign) NSInteger systemAddress;

/** 系统参数空间尺寸｜System parameter space size */
@property (nonatomic, assign) NSInteger systemSize;

/** nandFlashID */
@property (nonatomic, assign) NSInteger nandFlashID;

/** norFlashID */
@property (nonatomic, assign) NSInteger norFlashID;

/** socID */
@property (nonatomic, copy) NSString *socID;
@end
```

See also: [`FB_CHIPMANUFACTURERTYPE`](#fb_chipmanufacturertype)

### Get real-time measurement data of the day

```objective-c
- (void)fbGetCurrentDayActivityDataWithBlock:(FBGetCurrentDayActivityDataBlock _Nonnull)fbBlock;

typedef void (^FBGetCurrentDayActivityDataBlock)(FB_RET_CMD status, float progress, FBCurrentDataModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Real time measurement data of the day

<a id="fbcurrentdatamodel"></a>

```objective-c
/** 当日实时测量数据｜Real time measurement data of the day */
@interface FBCurrentDataModel : NSObject

/** 本次数据产生时间点，时间戳GMT秒｜Time point of data generation, time stamp GMT seconds */
@property (nonatomic, assign) NSInteger GMTtimeInterval;

/** GMT转年月日时分秒｜GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *dateTimeStr;

/** 当前累计步数｜Current cumulative steps */
@property (nonatomic, assign) NSInteger currentStep;

/** 当前累计消耗卡路里（千卡）｜Current cumulative calories consumed (kcal) */
@property (nonatomic, assign) NSInteger currentCalories;

/** 当前累计行程（米）｜Current cumulative travel (m) */
@property (nonatomic, assign) NSInteger currentDistance;

/** 当前心率（次/分钟）｜Current heart rate (times / min) */
@property (nonatomic, assign) NSInteger currentHeartRate;

/** 当前心率等级｜Current heart rate level */
@property (nonatomic, assign) FB_CURRENTHEARTRANGE HeartRateRange;

/** 当前血氧（%）｜Current blood oxygen (%) */
@property (nonatomic, assign) NSInteger currentOxy;

/** 当前血氧等级｜Current blood oxygen level */
@property (nonatomic, assign) FB_CURRENTOXYRANGE OxyRange;

/** 当前电池电量（%）｜Current battery level (%) */
@property (nonatomic, assign) NSInteger batteryLevel;

/** 当前收缩血压（高压，mmHg）｜Current systolic blood pressure (high pressure, mmHg) */
@property (nonatomic, assign) NSInteger currentShrinkBlood;

/** 当前舒张血压（低压，mmHg）｜Current diastolic blood pressure (low pressure, mmHg) */
@property (nonatomic, assign) NSInteger currentDiastoleBlood;

/** 当前累计运动时间（分钟）｜Current cumulative movement time (minutes) */
@property (nonatomic, assign) NSInteger currentSportTimes;

/** 当前累计激烈运动时间（分钟）｜Current accumulated intense exercise time (minutes) */
@property (nonatomic, assign) NSInteger currentSportFierceTimes;

/** 当前发生久坐累计时间（分钟）｜Current accumulated sitting time (minutes) */
@property (nonatomic, assign) NSInteger sittingTime;

/** 当前久坐期间平均步数，步数/小时｜Average steps during current sedentary period, steps / hour */
@property (nonatomic, assign) NSInteger sittingStep;

/** 当前的经度 (WGS-84)｜Current longitude (WGS-84) */
@property (nonatomic) float currentLongitude;

/** 当前的纬度 (WGS-84)｜Current latitude (WGS-84) */
@property (nonatomic) float currentLatitude;

/**
 当天每小时步数曲线，一小时一笔，固定24笔｜Steps per hour curve of the day, one transaction per hour, 24 fixed transactions
 @note  第一笔为 0时～1时的步数，第二笔为1时～2时，以此类推...｜The first stroke is the number of steps from 0 hour to 1 hour, the second stroke is from 1 hour to 2 hours, and so on
*/
@property (nonatomic, strong) NSArray <NSNumber *> *currentStepCurve;

/** 当前精神压力值｜Current stress value */
@property (nonatomic, assign) NSInteger currentStress;

/** 当前精神压力等级｜Current stress level */
@property (nonatomic, assign) FB_CURRENTSTRESSRANGE StressRange;
@end
```

<a id="fb_currentheartrange"></a>

```objective-c
/** 心率等级｜Heart rate rating */
typedef NS_ENUM (NSInteger, FB_CURRENTHEARTRANGE) {
    FB_HR_NORMAL            = 0,  //正常的｜Normal
    FB_HR_MODERATE          = 1,  //缓和的｜Moderate
    FB_HR_VIGOROUS          = 2,  //充沛的｜Vigorous
    FB_HR_MAX_HR            = 3,  //心率过快｜The heart rate is too fast
    FB_HR_TAKE_IT_EASY      = 4,  //别紧张｜Take it easy
    FB_HR_WATCH_YOUR_LIMITS = 5,  //注意你的极限｜Watch your limits
    FB_HR_DONT_OVEREXERT    = 6,  //不要用力过猛｜Don't overdo it
};
```

<a id="fb_currentoxyrange"></a>

```objective-c
/** 血氧等级｜Blood oxygen level */
typedef NS_ENUM (NSInteger, FB_CURRENTOXYRANGE) {
    FB_OXY_NORMAL   = 0,  //正常｜Normal
    FB_OXY_MILD     = 1,  //轻度缺氧｜Mild hypoxia
    FB_OXY_MODERATE = 2,  //中度缺氧｜Moderate hypoxia
    FB_OXY_SEVERE   = 3,  //重度缺氧｜Severe hypoxia
};
```

<a id="fb_currentstressrange"></a>

```objective-c
/** 精神压力等级｜Stress level */
typedef NS_ENUM (NSInteger, FB_CURRENTSTRESSRANGE) {
    FB_STRESS_RELAX     = 0,  //1-25放松｜1-25 Relax
    FB_STRESS_NORMAL    = 1,  //26-50正常｜26-50 normal
    FB_STRESS_SECONDARY = 2,  //51-75中等｜51-75 Medium
    FB_STRESS_HIGN      = 3   //76-99偏高｜76-99 high
};
```

### Get real-time statistics report of current sleep

Returns the sleep data in progress. A formal report is generated after the sleep ends; get it with `fbGetSleepStatisticsReportDataStartTime:forEndTime:withBlock:`.

```objective-c
- (void)fbGetCurrentSleepStatisticsReportDataWithBlock:(FBGetSleepStatisticsReportBlock _Nonnull)fbBlock;

typedef void (^FBGetSleepStatisticsReportBlock)(FB_RET_CMD status, float progress, NSArray <FBSleepCaculateReportModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Sleep statistics report

<a id="fbsleepcaculatereportmodel"></a>

```objective-c
/** 睡眠统计报告｜Sleep statistics report */
@interface FBSleepCaculateReportModel : NSObject

/** 时间戳GMT秒｜Time stamp GMT seconds */
@property (nonatomic, assign) NSInteger GMTtimeInterval;

/** GMT转年月日时分秒｜GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *dateTimeStr;

/** 结构体版本｜Structure version */
@property (nonatomic, assign) NSInteger structVersion;

/** 本次开始睡觉时间，GMT秒｜Time to go to bed this time, GMT seconds */
@property (nonatomic, assign) NSInteger startSleepTime;

/** 本次开始睡觉时间，GMT转年月日时分秒｜Time to go to bed this time, GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *startDateTimerStr;

/** 本次结束睡觉时间，GMT秒｜The end of the sleep time, GMT seconds */
@property (nonatomic, assign) NSInteger endSleepTime;

/** 本次结束睡觉时间，GMT转年月日时分秒｜The end of the sleep time, GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *endDateTimerStr;

/** 本次睡眠持续总时间（分钟）｜Total sleep duration (minutes) */
@property (nonatomic, assign) NSInteger continueSleepTime;

/** 本次睡眠清醒累计时间（分钟）｜Cumulative time of waking up in this sleep (minutes) */
@property (nonatomic, assign) NSInteger awakeTime;

/** 本次睡眠浅睡累计时间（分钟）｜Cumulative time of light sleep (minutes) */
@property (nonatomic, assign) NSInteger lightSleepTime;

/** 本次睡眠深睡累计时间（分钟）｜Cumulative time of deep sleep (minutes) */
@property (nonatomic, assign) NSInteger deepSleepTime;

/** 本次睡眠眼动累计时间（分钟）｜Cumulative time of eye movement in this sleep (minutes) */
@property (nonatomic, assign) NSInteger eyeMoveTime;

/** 本次睡眠零星小睡累计时间（分钟）｜Cumulative time of this sporadic nap (minutes) */
@property (nonatomic, assign) NSInteger sporadicNapTime;

/** 本次睡眠时最大血氧（%）｜Maximum blood oxygen during this sleep (%) */
@property (nonatomic, assign) NSInteger maxOxy;

/** 本次睡眠时最小血氧（%）｜Minimum blood oxygen during this sleep (%) */
@property (nonatomic, assign) NSInteger minOxy;

/** 本次睡眠时最大心率（次/分钟）｜Maximum heart rate during this sleep (times / min) */
@property (nonatomic, assign) NSInteger maxHeartRate;

/** 本次睡眠时最小心率（次/分钟）｜Minimum heart rate during this sleep (times / min) */
@property (nonatomic, assign) NSInteger minHeartRate;

/** 本次睡眠时静息心率｜Resting heart rate during sleep */
@property (nonatomic, assign) NSInteger restingHeartRate;
@end
```

### Get the current real-time sleep state record

Returns the sleep data in progress. A formal record is generated after the sleep ends; get it with `fbGetSleepStateRecordingDataStartTime:forEndTime:withBlock:`.

```objective-c
- (void)fbGetCurrentSleepStateRecordingDataWithBlock:(FBGetSleepStateRecordingBlock _Nonnull)fbBlock;

typedef void (^FBGetSleepStateRecordingBlock)(FB_RET_CMD status, float progress, NSArray <FBSleepStatusRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Sleep status record

<a id="fbsleepstatusrecordmodel"></a>

```objective-c
/** 睡眠状态记录｜Sleep state recording */
@interface FBSleepStatusRecordModel : NSObject

/** 时间戳GMT秒｜Time stamp GMT seconds */
@property (nonatomic, assign) NSInteger GMTtimeInterval;

/** GMT转年月日时分秒｜GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *dateTimeStr;

/** 结构体版本，0:不支持眼动，1:支持眼动｜Structure version, 0: eye movement is not supported, 1: eye movement is supported */
@property (nonatomic, assign) NSInteger structVersion;

/** 是否有零星小睡，YES:有零星小睡，NO:无零星小睡 ｜Whether there are sporadic naps, yes: sporadic naps, No: no sporadic naps */
@property (nonatomic, assign) BOOL isNap;

/** 零星小睡数据的偏移位置长度｜Offset position length of sporadic nap data */
@property (nonatomic, assign) NSInteger napDataOffset;

/** 开始睡眠时间，GMT秒｜Sleep start time, GMT seconds */
@property (nonatomic, assign) NSInteger startSleepTime;

/** 开始睡眠时间，GMT转年月日时分秒｜Sleep start time, GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *startDateTimerStr;

/** 睡眠结束时间，GMT秒｜Sleep end time, GMT seconds */
@property (nonatomic, assign) NSInteger endSleepTime;

/** 睡眠结束时间，GMT转年月日时分秒｜Sleep end time, GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *endDateTimerStr;

/** 当天深度睡眠时间（分钟）｜Deep sleep time of the day (minutes) */
@property (nonatomic, assign) NSInteger deepSleepTime;

/** 当天浅睡时间（分钟）｜Light sleep time of the day (minutes) */
@property (nonatomic, assign) NSInteger lightSleepTime;

/** 当天眼动时间（分钟）｜Eye movement time of the day (minutes) */
@property (nonatomic, assign) NSInteger eyeMoveTime;

/** 本次睡眠时静息心率｜Resting heart rate during sleep */
@property (nonatomic, assign) NSInteger restingHeartRate;

/** 睡眠状态数组有效长度｜Effective length of sleep state array */
@property (nonatomic, assign) NSInteger EffectiveLength;

/** 夜间睡眠状态数组｜Night sleep status array */
@property (nonatomic, strong) NSArray <FBSleepStateModel *> *sleepStateArray;

/** 零星小睡状态数组｜Sporadic nap status array */
@property (nonatomic, strong) NSArray <FBSleepStateModel *> *napStateArray;
@end
```

<a id="fbsleepstatemodel"></a>

```objective-c
/** 睡眠状态详细｜Sleep status details */
@interface FBSleepStateModel : NSObject

/** 睡眠状态起始时间戳GMT秒｜Sleep state start timestamp GMT seconds */
@property (nonatomic, assign) NSInteger startStatusGMT;

/** 起始GMT转年月日时分秒｜From GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *startDateTimeStr;

/** 睡眠状态结束时间戳GMT秒｜Sleep state end timestamp GMT seconds */
@property (nonatomic, assign) NSInteger endStatusGMT;

/** 结束GMT转年月日时分秒｜End GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *endDateTimeStr;

/** 睡眠状态｜Sleep state */
@property (nonatomic, assign) FB_SLEEPSTATE SleepStatus;

/** 持续睡眠时间（分钟）｜Duration of sleep (minutes) */
@property (nonatomic, assign) NSInteger durationSleepTime;
@end
```

<a id="fb_sleepstate"></a>

```objective-c
/** 睡眠状态｜Sleep state */
typedef NS_ENUM (NSInteger, FB_SLEEPSTATE) {
    Awake_state   = 0,  //清醒状态｜Awake state
    Shallow_sleep = 1,  //浅层睡眠｜Shallow sleep
    Deep_sleep    = 2,  //深层睡眠｜Deep sleep
    Eye_move      = 3,  //眼动状态（结构体版本不等于0时才有此类型）｜Eye move (This type is only available when the structure version is not equal to 0)
};
```

### Get daily activity statistics report

```objective-c
- (void)fbGetDailyActivityDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetDailyActivityDataBlock _Nonnull)fbBlock;

typedef void (^FBGetDailyActivityDataBlock)(FB_RET_CMD status, float progress, NSArray <FBDayActivityModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Daily activity statistics report

<a id="fbdayactivitymodel"></a>

```objective-c
/** 每日活动统计报告｜Daily activity statistics report */
@interface FBDayActivityModel : NSObject

/** 时间戳GMT秒｜Time stamp GMT seconds */
@property (nonatomic, assign) NSInteger GMTtimeInterval;

/** GMT转年月日时分秒｜GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *dateTimeStr;

/** 结构体版本｜Structure version */
@property (nonatomic, assign) NSInteger structVersion;

/** 当天的累计步数｜Cumulative steps of the day */
@property (nonatomic, assign) NSInteger totalSteps;

/** 当天消耗的卡路里（千卡）｜Calories consumed that day (kcal) */
@property (nonatomic, assign) NSInteger totalCalories;

/** 当天的累计行程（米）｜Cumulative itinerary of the day (m) */
@property (nonatomic, assign) NSInteger totalDistance;

/** 当天的平均心率（次/分钟）｜Average heart rate of the day (times / min) */
@property (nonatomic, assign) NSInteger avgHeartRate;

/** 当天最高心率（次/分钟）｜Maximum heart rate of the day (times / min) */
@property (nonatomic, assign) NSInteger maxHeartRate;

/** 当天最低心率（次/分钟）｜Lowest heart rate of the day (times / min) */
@property (nonatomic, assign) NSInteger minHeartRate;

/** 当天平均血氧（%）｜Average blood oxygen of the day (%) */
@property (nonatomic, assign) NSInteger avgOxy;

/** 当天累计运动时间（分钟）｜Accumulated exercise time of the day (minutes) */
@property (nonatomic, assign) NSInteger totalSportTime;

/** 当天激烈运动时间（分钟）｜Intense exercise time of the day (minutes) */
@property (nonatomic, assign) NSInteger voilentSportTime;

/** 当天深度睡眠时间（分钟）｜Deep sleep time of the day (minutes) */
@property (nonatomic, assign) NSInteger deepSleeTime;

/** 当天浅睡眠时间（分钟）｜Light sleep time of the day (minutes) */
@property (nonatomic, assign) NSInteger lightSleepTime;

/** 当天睡眠眼动时间（分钟）｜Sleep eye movement time of the day (minutes) */
@property (nonatomic, assign) NSInteger eyeMoveTime;

/** 当天最高血压（mmHg）｜Highest blood pressure of the day (mmHg) */
@property (nonatomic, assign) NSInteger maxBlood;

/** 当天最低血压（mmHg）｜Lowest blood pressure of the day (mmHg) */
@property (nonatomic, assign) NSInteger minBlood;

/** 当天最高精神压力值｜Maximum stress value of the day */
@property (nonatomic, assign) NSInteger maximumStress;

/** 当天最高精神压力等级｜Maximum stress level of the day */
@property (nonatomic, assign) FB_CURRENTSTRESSRANGE StressRange;
@end
```

See also: [`FB_CURRENTSTRESSRANGE`](#fb_currentstressrange)

### Get the hourly activity statistics report

```objective-c
- (void)fbGetHourlyActivityDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetHourlyActivityDataBlock _Nonnull)fbBlock;

typedef void (^FBGetHourlyActivityDataBlock)(FB_RET_CMD status, float progress, NSArray <FBHourReportModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Hourly activity statistics report

<a id="fbhourreportmodel"></a>

```objective-c
/** 整点活动统计报告｜Statistical report of on-time activities */
@interface FBHourReportModel : NSObject

/** 时间戳GMT秒｜Time stamp GMT seconds */
@property (nonatomic, assign) NSInteger GMTtimeInterval;

/** GMT转年月日时分秒｜GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *dateTimeStr;

/** 结构体版本｜Structure version */
@property (nonatomic, assign) NSInteger structVersion;

/** 到此刻为止的累计计步数｜Cumulative steps up to now */
@property (nonatomic, assign) NSInteger hourStep;

/** 到此刻为止的累计行走距离（米）｜Accumulated walking distance up to now (m) */
@property (nonatomic, assign) NSInteger hourdDistance;

/** 到此刻为止的累计消耗卡路里（千卡）｜Cumulative calories burned so far (kcal) */
@property (nonatomic, assign) NSInteger hourCalories;
@end
```

### Get sleep statistics report

```objective-c
- (void)fbGetSleepStatisticsReportDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetSleepStatisticsReportBlock _Nonnull)fbBlock;

typedef void (^FBGetSleepStatisticsReportBlock)(FB_RET_CMD status, float progress, NSArray <FBSleepCaculateReportModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Sleep statistics report

Refer to: [`FBSleepCaculateReportModel`](#fbsleepcaculatereportmodel)

### Get sleep status record

```objective-c
- (void)fbGetSleepStateRecordingDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetSleepStateRecordingBlock _Nonnull)fbBlock;

typedef void (^FBGetSleepStateRecordingBlock)(FB_RET_CMD status, float progress, NSArray <FBSleepStatusRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Sleep status record

Refer to: [`FBSleepStatusRecordModel`](#fbsleepstatusrecordmodel)

### Get the list of device motion types

```objective-c
- (void)fbGetListOfDeviceMotionTypesWithBlock:(FBGetMotionTypesListBlock _Nonnull)fbBlock;

typedef void (^FBGetMotionTypesListBlock)(FB_RET_CMD status, float progress, FBMotionTypesListModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: List of device motion types

<a id="fbmotiontypeslistmodel"></a>

```objective-c
/** 设备运动类型列表｜List of Equipment Motion Types */
@interface FBMotionTypesListModel : NSObject

/** 运动类型总个数｜Total number of sports types */
@property (nonatomic, assign) NSInteger totalCount;

/** 本地运动类型个数｜Number of local motion types */
@property (nonatomic, assign) NSInteger localCount;

/** 运动推送类型个数｜Number of motion push types */
@property (nonatomic, assign) NSInteger pushCount;

/**
 运动类型列表｜Sports Type List
 @note  其中  NSNumber.integerValue 为运动模式枚举类型 FB_MOTIONMODE｜Where NSNumber.integerValue is the motion mode enumeration type FB_MOTIONMODE
 */
@property (nonatomic, strong) NSArray <NSNumber *> *SportsList;
@end
```

See also: [`FB_MOTIONMODE`](#motion-mode-enumeration-definition-fb_motionmode)

### Get list of exercise records

```objective-c
- (void)fbGetMotionRecordListDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetMotionRecordListBlock _Nonnull)fbBlock;

typedef void (^FBGetMotionRecordListBlock)(FB_RET_CMD status, float progress, NSArray <FBSportRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Sports record list

<a id="fbsportrecordmodel"></a>

```objective-c
/** 运动记录列表｜Sports record list */
@interface FBSportRecordModel : NSObject

/** 时间戳GMT秒｜Time stamp GMT seconds */
@property (nonatomic, assign) NSInteger GMTtimeInterval;

/** GMT转年月日时分秒｜GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *dateTimeStr;

/** 结构体版本｜Structure version */
@property (nonatomic, assign) NSInteger structVersion;

/** 开始运动时间，GMT秒｜Start time of exercise, GMT seconds */
@property (nonatomic, assign) NSInteger startSportTime;

/** 开始运动时间，GMT转年月日时分秒｜Start time of exercise, GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *startDateTimerStr;

/** 结束运动时间，GMT秒｜End exercise time, GMT seconds */
@property (nonatomic, assign) NSInteger endSportTime;

/** 结束运动时间，GMT转年月日时分秒｜End exercise time, GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *endDateTimerStr;

/** 运动模式｜Motion mode */
@property (nonatomic, assign) FB_MOTIONMODE MotionMode;
@end
```

See also: [`FB_MOTIONMODE`](#motion-mode-enumeration-definition-fb_motionmode)

### Get sports statistics report

```objective-c
- (void)fbGetSportsDataReportDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetSportsDataReportBlock _Nonnull)fbBlock;

typedef void (^FBGetSportsDataReportBlock)(FB_RET_CMD status, float progress, NSArray <FBSportCaculateModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Sports statistics report

<a id="fbsportcaculatemodel"></a>

```objective-c
/** 运动统计报告｜Sports statistics report */
@interface FBSportCaculateModel : NSObject

/** 时间戳GMT秒｜Time stamp GMT seconds */
@property (nonatomic, assign) NSInteger GMTtimeInterval;

/** GMT转年月日时分秒｜GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *dateTimeStr;

/** 结构体版本｜Structure version */
@property (nonatomic, assign) NSInteger structVersion;

/** 运动开始时间戳，作为每笔运动的唯一识别id， GMT秒｜The movement start time stamp is used as the unique identification ID of each movement, GMT seconds. */
@property (nonatomic, assign) NSInteger startSportTime;

/** 运动开始时间，GMT转年月日时分秒｜Start time of exercise, GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *startDateTimerStr;

/** 运动结束时间戳，GMT秒｜Movement end timestamp, GMT seconds */
@property (nonatomic, assign) NSInteger endSportTime;

/** 运动结束时间，GMT转年月日时分秒｜End time of exercise, GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *endDateTimerStr;

/** 运动总时间（秒）｜Total exercise time (seconds) */
@property (nonatomic, assign) NSInteger totalSportTime;

/** 运动总步数｜Total movement steps */
@property (nonatomic, assign) NSInteger totalSteps;

/** 运动总卡路里（千卡）｜Total exercise calories (kcal) */
@property (nonatomic, assign) NSInteger totalCalories;

/** 运动总距离（单位米，通过计步估算）｜Total distance of movement (in meters, estimated by steps) */
@property (nonatomic, assign) NSInteger totalDistance;

/** 本次运动轨迹运动距离（单位米，通过gps定位 计算）｜The movement distance of this movement track (unit: m, calculated by GPS positioning) */
@property (nonatomic, assign) NSInteger gpsDistance;

/** 运动模式｜Motion mode */
@property (nonatomic, assign) FB_MOTIONMODE MotionMode;

/** 本次运动最大心率（次/分钟）｜Maximum heart rate of this exercise (times / min) */
@property (nonatomic, assign) NSInteger maxHeartRate;

/** 本次运动最小心率（次/分钟）｜Minimum heart rate of this exercise (times / min) */
@property (nonatomic, assign) NSInteger minHeartRate;

/** 本次运动平均心率，运动结束时计算，心率和/ 记录次数（次/分钟）｜Average heart rate of the exercise, calculated at the end of the exercise, heart rate and / or record times (times / minute) */
@property (nonatomic, assign) NSInteger avgHeartRate;

/** 本次运动最大步频（步/分钟）｜Maximum stride frequency (step / min) */
@property (nonatomic, assign) NSInteger maxStride;

/** 本次运动平均步频 = 步频和/记录次数（步/分钟）｜Average stride frequency = stride frequency and / or recording times (step / minute) */
@property (nonatomic, assign) NSInteger avgStride;

/** 运动次数，中途休息次数｜Number of exercises, number of breaks */
@property (nonatomic, assign) NSInteger breakTimes;

/** 中断UTC记录，同时用于统计运动总时间｜The UTC record is interrupted and used to count the total movement time at the same time */
@property (nonatomic, strong) NSArray <FBSportPauseModel *> *sportPauseArray;

/** 本次运动最大速度(单位:米/秒)｜Maximum speed of this movement (unit: M / s) */
@property (nonatomic, assign) NSInteger maxSpeed;

/** 本次运动平均速度 = 距离/用时（米/秒）｜Average speed of this movement = distance / time (M / s) */
@property (nonatomic, assign) NSInteger avgSpeed;

/** 本次无轨迹运动平均配速（秒/公里）｜Average speed of this trackless movement (s / km) */
@property (nonatomic, assign) NSInteger noTrackAvgSpeed;

/** 本次有轨迹运动配速（秒/公里）｜This time, there is track movement speed (s / km) */
@property (nonatomic, assign) NSInteger trackAvgSpeed;

/** 重复运动的周期数(来回次数，圈数，游泳趟数)(单位: 圈)｜The number of repetitive exercise cycles (number of rounds, laps, swimming laps) (unit: laps) */
@property (nonatomic, assign) NSInteger sportRepeatCount;

/** 摆臂次数，划水次数(单位:次)｜Arm swing times, stroke times (unit: Times) */
@property (nonatomic, assign) NSInteger armSwingTimes;

/** 热身运动时间，单位分钟｜Warm-up time in minutes */
@property (nonatomic, assign) NSInteger heartRate_level_1;

/** 燃脂运动时间，单位分钟｜Fat burning exercise time in minutes */
@property (nonatomic, assign) NSInteger heartRate_level_2;

/** 有氧运动时间，单位分钟｜Aerobic exercise time in minutes */
@property (nonatomic, assign) NSInteger heartRate_level_3;

/** 无氧运动时间，单位分钟｜Anaerobic exercise time in minutes */
@property (nonatomic, assign) NSInteger heartRate_level_4;

/** 极限运动时间，单位分钟｜Extreme exercise time in minutes */
@property (nonatomic, assign) NSInteger heartRate_level_5;

/** 游泳泳姿（仅游泳运动有效）｜Swimming strokes (valid only for swimming) */
@property (nonatomic, assign) FB_SWIMMINGSTROKES swimmingStrokes;

/** 游泳效率 = 时间（秒）+ 次数（仅游泳运动有效）｜Swimming efficiency = time (seconds) + number of times (valid only for swimming) */
@property (nonatomic, assign) NSInteger swimmingEfficiency;

/** 泳池长度（厘米，仅游泳运动有效）｜Pool length (cm, valid only for swimming) */
@property (nonatomic, assign) NSInteger poolLength;

/** 平均划水频率，单位：次/分钟｜Average stroke rate, unit: strokes/minute */
@property (nonatomic, assign) NSInteger avgStrokeRate;
@end
```

See also: [`FB_MOTIONMODE`](#motion-mode-enumeration-definition-fb_motionmode)

<a id="fbsportpausemodel"></a>

```objective-c
/** 中断UTC记录｜Interrupt UTC record */
@interface FBSportPauseModel : NSObject

/** 运动暂停时间，单位秒｜Sport pause time,Unit second */
@property (nonatomic, assign) NSInteger sportPauseTime;

/** 运动重新开始时间，单位秒｜Sport restart time,Unit second */
@property (nonatomic, assign) NSInteger sportAgainTime;
@end
```

<a id="fb_swimmingstrokes"></a>

```objective-c
/** 游泳泳姿｜Swimming strokes */
typedef NS_ENUM (NSInteger, FB_SWIMMINGSTROKES) {
    FB_SWIMMINGSTROKES_NONE              = 0,    //无｜None
    FB_SWIMMINGSTROKES_FREESTROKE        = 1,    //自由泳｜Free stroke
    FB_SWIMMINGSTROKES_BREASTSTROKE      = 2,    //蛙泳｜Breast stroke
    FB_SWIMMINGSTROKES_BACKSTROKE        = 3,    //仰泳｜Back stroke
    FB_SWIMMINGSTROKES_BUTTERFLYSTROKE   = 4,    //蝶泳｜Butterfly stroke
    FB_SWIMMINGSTROKES_MEDLEY            = 5,    //混合泳｜Medley
    FB_SWIMMINGSTROKES_UNKNOWN           = 0XFF, //未知｜Unknown
};
```

### Get heart rate records

```objective-c
- (void)fbGetHeartRateRecordDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetHeartRateRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetHeartRateRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Heart rate record

<a id="fbtyperecordmodel"></a>

```objective-c
/** 类型记录/报告（公共类，recordArray内容具体参考枚举值 FB_RECORDTYPE）｜Type record/report (public class, the content of recordArray refers to the enumeration value FB_RECORDTYPE) */
@interface FBTypeRecordModel : NSObject

/** 第一条记录(结构体)的形成时间戳GMT秒｜Time stamp GMT seconds */
@property (nonatomic, assign) NSInteger GMTtimeInterval;

/** GMT转年月日时分秒｜GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *dateTimeStr;

/** 本次运动的开始时间戳GMT秒（仅FB_RECORDTYPE类型为：FB_SportsRecord、FB_MotionGpsRecord、FB_HFHeartRecord 时 有值）｜The start time stamp of this exercise in GMT seconds (Only available when the FB_RECORDTYPE type is: FB_SportsRecord, FB_MotionGpsRecord, FB_HFHeartRecord) */
@property (nonatomic, assign) NSInteger sportTimeStamp;

/** 记录生成周期（单位秒；之前部分记录周期以分钟为单位，从v3.1.5版本开始统一以秒为单位）｜Record generation cycle (in seconds; the previous part of the record cycle was in minutes, and it is unified in seconds since v3.1.5) */
@property (nonatomic, assign) NSInteger recordingCycle;

/** 有效记录条数｜Number of effective records */
@property (nonatomic, assign) NSInteger EffectiveRecord;

/** 单条记录长度｜Length of single record */
@property (nonatomic, assign) NSInteger recordLength;

/** 记录类型｜Record type */
@property (nonatomic, assign) FB_RECORDTYPE RecordType;

/**
 记录格式定义｜Record format definition
 RecordType == FB_SportsRecord -->>
 0:实时体力、运动状态值有效｜0: real-time physical strength and exercise status values are valid
 1:公里、英里用时值有效｜1: kilometer and mile time values are valid
 2:游泳相关值有效｜2: Swimming related values are valid
 RecordType == FB_MotionGpsRecord -->>
 0:经纬度是单精度｜0: longitude and latitude are single precision
 1:经纬度是双精度｜1: longitude and latitude are double precision
*/
@property (nonatomic, assign) NSInteger recordDefinition;

/** 类型记录数组｜Type record array */
@property (nonatomic, strong) NSArray <FBRecordDetailsModel *> *recordArray;
@end
```

<a id="fb_recordtype"></a>

```objective-c
/** 记录类型｜Record type */
typedef NS_ENUM (NSInteger, FB_RECORDTYPE) {
    FB_HeartRecord          = 0,  //心率记录｜Heart rate recording
    FB_StepRecord           = 1,  //计步记录｜Step count record
    FB_BloodOxyRecord       = 2,  //血氧记录｜Blood oxygen recording
    FB_BloodPreRecord       = 3,  //血压记录｜Blood pressure recording
    FB_SportsRecord         = 4,  //运动详情记录｜Sports detail record
    FB_MotionGpsRecord      = 5,  //运动定位记录｜Motion location record
    FB_HFHeartRecord        = 6,  //运动高频心率记录(1秒1次)｜Sports high-frequency heart rate recording (1 time per second)
    FB_StressRecord         = 7,  //精神压力记录｜Stress Record
    FB_AirPressureRecord    = 8,  //气压记录｜Air pressure record
    FB_BloodComponentRecord = 9,  //血液成分记录｜Blood component records
    FB_BloodGlucoseRecord   = 10, //血糖记录｜Blood glucose record
};
```

<a id="fbrecorddetailsmodel"></a>

```objective-c
/** 类型记录数组详情（公共类，具体参考枚举值 FB_RECORDTYPE）｜Type record array details (public class, refer to enumeration value FB_RECORDTYPE for details) */
@interface FBRecordDetailsModel : NSObject

// 以下值，通用，有值｜The following values, general, have values
/** 记录形成时间戳GMT秒｜Record the formation time stamp GMT seconds */
@property (nonatomic, assign) NSInteger GMTtimeInterval;

/** GMT转年月日时分秒｜GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *dateTimeStr;

/** 记录类型｜Record type */
@property (nonatomic, assign) FB_RECORDTYPE RecordType;

// 当 FB_RECORDTYPE为FB_HeartRecord、FB_HFHeartRecord 时（心率记录、运动高频心率记录(1秒1次)），以下值有效｜When FB_RECORDTYPE is FB_HeartRecord, FB_HFHeartRecord (heart rate recording, sports high-frequency heart rate recording (once per second)), the following values are valid
/** 心率值｜Heart rate value */
@property (nonatomic, assign) NSInteger hr;

// 当 FB_RECORDTYPE为FB_StepRecord 时（计步记录），以下值有效｜When FB_RECORDTYPE is FB_StepRecord (step recording), the following values are valid
/** 计步数累加值｜Accumulated value of step count */
@property (nonatomic, assign) NSInteger step;

// 当 FB_RECORDTYPE为FB_BloodOxyRecord 时（血氧记录），以下值有效｜When FB_RECORDTYPE is FB_BloodOxyRecord (blood oxygen record), the following values are valid
/** 血氧值（%）｜Blood oxygen value (%) */
@property (nonatomic, assign) NSInteger Sp02;

// 当 FB_RECORDTYPE为FB_BloodPreRecord 时（血压记录），以下值有效｜When FB_RECORDTYPE is FB_BloodPreRecord (blood pressure recording), the following values are valid
/** 收缩压（高压，mmHg）｜Systolic blood pressure (high pressure, mmHg) */
@property (nonatomic, assign) NSInteger pb_max;

/** 舒张压（低压，mmHg）｜Diastolic blood pressure (low pressure, mmHg) */
@property (nonatomic, assign) NSInteger pb_min;

// 当 FB_RECORDTYPE为FB_StressRecord 时（精神压力记录），以下值有效｜When FB_RECORDTYPE is FB_StressRecord (mental stress record), the following values are valid
/** 精神压力值｜Mental stress value */
@property (nonatomic, assign) NSInteger stress;

/** 精神压力等级｜Mental stress level */
@property (nonatomic, assign) FB_CURRENTSTRESSRANGE StressRange;

// 当 FB_RECORDTYPE为FB_SportsRecord 时（运动详情记录），以下值有效｜When FB_RECORDTYPE is FB_SportsRecord (sports details record), the following values are valid
/** 实时配速（秒/千米）｜Real time pace (SEC / km) */
@property (nonatomic, assign) NSInteger pace;

/** 一分钟内消耗的卡路里值（千卡）｜Calories consumed in one minute (kcal) */
@property (nonatomic, assign) NSInteger calories;

/** 一分钟内的步数（实时步频，步/分钟）｜Steps in one minute (real time step frequency, step / minute) */
@property (nonatomic, assign) NSInteger stepFrequency;

/** 运动中的实时距离（米）｜Real time distance in motion (m) */
@property (nonatomic, assign) NSInteger distance;

/** 实时心率（次/分钟）｜Real time heart rate (times / min) */
@property (nonatomic, assign) NSInteger heartRate;

/**
 记录格式定义｜Record format definition
 RecordType == FB_SportsRecord -->>
 0:实时体力、运动状态值有效｜0: real-time physical strength and exercise status values are valid
 1:公里、英里用时值有效｜1: kilometer and mile time values are valid
 2:游泳相关值有效｜2: Swimming related values are valid
 RecordType == FB_MotionGpsRecord -->>
 0:经纬度是单精度｜0: longitude and latitude are single precision
 1:经纬度是双精度｜1: longitude and latitude are double precision
 */
@property (nonatomic, assign) NSInteger recordDefinition;
// - - - - - 当 记录格式定义recordDefinition == 0 时，以下值有效｜When recordDefinition == 0, the following values are valid - - - - -
/** 实时体力，0~100｜Real time physical strength, 0-100 */
@property (nonatomic, assign) NSInteger stamina;

/** 运动状态。NO 正常，YES 暂停｜Motion state. NO normal, YES pause */
@property (nonatomic, assign) BOOL isSuspend;
// - - - - - 当 记录格式定义recordDefinition == 1 时，以下值有效｜When recordDefinition == 1, the following values are valid - - - - -
/** 一公里用时（一公里配速，单位秒）｜One kilometer time (one kilometer pace, unit second)*/
@property (nonatomic, assign) NSInteger KilometerPace;

/** 一英里用时（一英里配速，单位秒）｜Mile time (mile pace, in seconds) */
@property (nonatomic, assign) NSInteger MilePace;
// - - - - - 当 记录格式定义recordDefinition == 2 时，以下值有效｜When recordDefinition == 2, the following values are valid - - - - -
/** 主泳姿 (开放水域:50米、泳池:趟)｜Main stroke (open water: 50 m, pool: lap) */
@property (nonatomic, assign) FB_SWIMMINGSTROKES mainStroke_m;

/** 主泳姿 (开放水域:50码)｜Main stroke (open water: 50 yd) */
@property (nonatomic, assign) FB_SWIMMINGSTROKES mainStroke_yd;

/** 时长 (开放水域:50米、泳池:趟)｜Duration (open water: 50 m, pool: lap) */
@property (nonatomic, assign) NSInteger strokeDuration_m;

/** 时长 (开放水域:50码)｜Duration (open water: 50 yd) */
@property (nonatomic, assign) NSInteger strokeDuration_yd;

/** 划水次数 (开放水域:50米、泳池:趟)｜Stroke count (open water: 50 m, pool: lap) */
@property (nonatomic, assign) NSInteger strokeCount_m;

/** 划水次数 (开放水域:50码)｜Stroke count (open water: 50 yd) */
@property (nonatomic, assign) NSInteger strokeCount_yd;

// 当 FB_RECORDTYPE为FB_MotionGpsRecord 时（运动定位记录），以下值有效｜When FB_RECORDTYPE is FB_MotionGpsRecord (motion positioning record), the following values are valid
/** 经度 (WGS-84)｜Longitude (WGS-84) */
@property (nonatomic) double longitude;

/** 纬度 (WGS-84)｜Latitude (WGS-84) */
@property (nonatomic) double latitude;

/** GPS 速度（米/秒）｜GPS speed (M / s) */
@property (nonatomic, assign) NSInteger speed;

/** 状态。NO 正常，YES 暂停｜Status. NO normal, YES pause */
@property (nonatomic, assign) BOOL gpsPause;

/** 该经纬度是否为公里里程点。YES 里程点，NO 非里程点｜Whether the latitude and longitude is a kilometer mileage point. YES mileage points, NO non-mileage points */
@property (nonatomic, assign) BOOL gpsKilometerPoints;

/** 该经纬度是否为英里里程点。YES 里程点，NO 非里程点｜Whether this latitude and longitude is a mileage point. YES mileage points, NO non-mileage points */
@property (nonatomic, assign) BOOL gpsMilePoints;

/** GPS 实时心率（次/分钟）｜GPS Real time heart rate (times / min) */
@property (nonatomic, assign) NSInteger gpsHeartRate;

// 当 FB_RECORDTYPE为FB_AirPressureRecord 时（气压记录），以下值有效｜When FB_RECORDTYPE is FB_AirPressureRecord (air pressure record), the following values are valid
/** 气压值（帕）｜Air pressure value (Pa) */
@property (nonatomic, assign) NSInteger airPressure;

/** 海拔（米）｜Altitude (m) */
@property (nonatomic, assign) NSInteger altitude;

// 当 FB_RECORDTYPE为FB_BloodComponentRecord 时（血液成分记录），以下值有效｜When FB_RECORDTYPE is FB_BloodComponentRecord (blood component record), the following values are valid
/** 尿酸（μmol/L）｜Uric acid (μmol/L) */
@property (nonatomic, assign) NSInteger uricAcid;

/** 总胆固醇（μmol/L）｜Total cholesterol (μmol/L) */
@property (nonatomic, assign) double totalCholesterol;

/** 甘油三酯（μmol/L）｜Triglycerides (μmol/L) */
@property (nonatomic, assign) double triglycerides;

/** 高密度脂蛋白（μmol/L）｜High-density lipoprotein (μmol/L) */
@property (nonatomic, assign) double HDL;

/** 低密度脂蛋白（μmol/L）｜Low-density lipoprotein (μmol/L) */
@property (nonatomic, assign) double LDL;

// 当 FB_RECORDTYPE为FB_BloodGlucoseRecording 时（血糖记录），以下值有效｜When FB_RECORDTYPE is FB_BloodGlucoseRecording (blood glucose recording), the following values are valid
/** 血糖（mmol/L）｜Blood glucose (mmol/L) */
@property (nonatomic, assign) double bloodGlucose;
@end
```

See also: [`FB_RECORDTYPE`](#fb_recordtype), [`FB_CURRENTSTRESSRANGE`](#fb_currentstressrange), [`FB_SWIMMINGSTROKES`](#fb_swimmingstrokes)

### Get pedometer records

```objective-c
- (void)fbGetStepCountRecordDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetStepCountRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetStepCountRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Step counting record

Refer to: [`FBTypeRecordModel`](#fbtyperecordmodel)

### Get blood oxygen records

```objective-c
- (void)fbGetBloodOxygenRecordDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetBloodOxygenRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetBloodOxygenRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Blood oxygen record

Refer to: [`FBTypeRecordModel`](#fbtyperecordmodel)

### Get blood pressure records

```objective-c
- (void)fbGetBloodPressureRecordsDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetBloodPressureRecordsBlock _Nonnull)fbBlock;

typedef void (^FBGetBloodPressureRecordsBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Blood pressure record

Refer to: [`FBTypeRecordModel`](#fbtyperecordmodel)

### Get exercise details record

```objective-c
- (void)fbGetExerciseDetailsDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetExerciseDetailsBlock _Nonnull)fbBlock;

typedef void (^FBGetExerciseDetailsBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Sports detail record

Refer to: [`FBTypeRecordModel`](#fbtyperecordmodel)

### Get sports statistics report + sports details record

Internally gets both the [sports statistics report] and the [sports details record], and matches them into a complete detailed sports report.

```objective-c
- (void)fbGetSportsStatisticsDetailsReportsWithStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetSportsStatisticsDetailsRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetSportsStatisticsDetailsRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBSportsStatisticsDetailsRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Sports Statistics Report + Sports Details Record

<a id="fbsportsstatisticsdetailsrecordmodel"></a>

```objective-c
/** 运动统计报告+运动详情纪录｜Sports Statistics Report + Sports Details Record */
@interface FBSportsStatisticsDetailsRecordModel : NSObject

/** 运动统计报告｜Sports Statistics Report */
@property (nonatomic, strong) FBSportCaculateModel *sportsStatisticsRecord;

/** 记录生成周期（单位秒）｜Record generation period (in seconds) */
@property (nonatomic, assign) NSInteger recordingCycle;

/** 运动详情纪录｜Sports Details Record */
@property (nonatomic, strong) NSArray <FBRecordDetailsModel *> *sportsDetailsRecord;
@end
```

See also: [`FBSportCaculateModel`](#fbsportcaculatemodel), [`FBRecordDetailsModel`](#fbrecorddetailsmodel)

### Get motion location records

```objective-c
- (void)fbGetMotionLocationRecordDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetMotionLocationRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetMotionLocationRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Motion positioning record

Refer to: [`FBTypeRecordModel`](#fbtyperecordmodel)

### Get exercise high-frequency heart rate records (1 time per second)

```objective-c
- (void)fbExerciseHighFrequencyHeartRateRecordsDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetExerciseHFHRRecordsBlock _Nonnull)fbBlock;

typedef void (^FBGetExerciseHFHRRecordsBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Sports high-frequency heart rate recording

Refer to: [`FBTypeRecordModel`](#fbtyperecordmodel)

### Get stress records

```objective-c
- (void)fbGetStressRecordsDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetStressRecordsBlock _Nonnull)fbBlock;

typedef void (^FBGetStressRecordsBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Stress Record

Refer to: [`FBTypeRecordModel`](#fbtyperecordmodel)

### Get manual measurement data records

```objective-c
- (void)fbGetManualMeasurementDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetManualMeasureDataBlock _Nonnull)fbBlock;

typedef void (^FBGetManualMeasureDataBlock)(FB_RET_CMD status, float progress, NSArray <FBManualMeasureDataModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Manual measurement data record

<a id="fbmanualmeasuredatamodel"></a>

```objective-c
/** 手动测量数据记录｜Manual measurement data record */
@interface FBManualMeasureDataModel : NSObject

/** 时间戳GMT秒｜Time stamp GMT seconds */
@property (nonatomic, assign) NSInteger GMTtimeInterval;

/** GMT转年月日时分秒｜GMT to YYYY-MM-dd HH:mm:ss */
@property (nonatomic, copy) NSString *dateTimeStr;

/** 心率值｜Heart rate value */
@property (nonatomic, assign) NSInteger hr;

/** 血氧值（%）｜Blood oxygen value (%) */
@property (nonatomic, assign) NSInteger Sp02;

/** 收缩压（高压，mmHg）｜Systolic blood pressure (high pressure, mmHg) */
@property (nonatomic, assign) NSInteger pb_max;

/** 舒张压（低压，mmHg）｜Diastolic blood pressure (low pressure, mmHg) */
@property (nonatomic, assign) NSInteger pb_min;

/** 精神压力值｜Mental stress value */
@property (nonatomic, assign) NSInteger stress;

/** 精神压力等级｜Mental stress level */
@property (nonatomic, assign) FB_CURRENTSTRESSRANGE StressRange;

/** 血糖值（mmol/L）｜Blood glucose value (mmol/L) */
@property (nonatomic, assign) double bg;

/** 尿酸（μmol/L）｜Uric acid (μmol/L) */
@property (nonatomic, assign) NSInteger uricAcid;

/** 总胆固醇（μmol/L）｜Total cholesterol (μmol/L) */
@property (nonatomic, assign) double totalCholesterol;

/** 甘油三酯（μmol/L）｜Triglycerides (μmol/L) */
@property (nonatomic, assign) double triglycerides;

/** 高密度脂蛋白（μmol/L）｜High-density lipoprotein (μmol/L) */
@property (nonatomic, assign) double HDL;

/** 低密度脂蛋白（μmol/L）｜Low-density lipoprotein (μmol/L) */
@property (nonatomic, assign) double LDL;
@end
```

See also: [`FB_CURRENTSTRESSRANGE`](#fb_currentstressrange)

### Get air pressure records

```objective-c
- (void)fbGetAirPressureRecordsDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetAirPressureRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetAirPressureRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Air pressure record

Refer to: [`FBTypeRecordModel`](#fbtyperecordmodel)

### Get blood component records

```objective-c
- (void)fbGetBloodComponentRecordsDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetBloodComponentRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetBloodComponentRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Blood component record

Refer to: [`FBTypeRecordModel`](#fbtyperecordmodel)

### Get blood glucose record

```objective-c
- (void)fbGetBloodGlucoseRecordsDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetBloodGlucoseRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetBloodGlucoseRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`: Start time, seconds (timestamp)
- `endTime`: End time, seconds (timestamp)
- `responseObject`: Blood glucose record

Refer to: [`FBTypeRecordModel`](#fbtyperecordmodel)

### Get specified records and reports

Request several kinds of records and reports at once, each with its own time range. They are fetched one by one. When one type is done, `status` is `FB_DATATRANSMISSIONDONE` and `responseObject` has the same type as in the API that gets that type alone. `progress` is the total progress and reaches 1 when everything is done. A failure of one type does not affect the others. When `recordType` is `FB_MULTIPLERECORDREPORTS_ERROR`, the whole request failed.

```objective-c
- (void)fbGetSpecialRecordsAndReportsDataWithType:(NSArray <FBReqHistoryModel *> * _Nonnull)recordTypes withBlock:(FBGetSpecialRecordsAndReportsBlock _Nonnull)fbBlock;

typedef void (^FBGetSpecialRecordsAndReportsBlock)(FB_RET_CMD status, FB_MULTIPLERECORDREPORTS recordType, id _Nullable responseObject, float progress, NSError * _Nullable error);
```

- `recordTypes`: Types of records and reports to request
- `recordType`: Type of the currently returned record or report
- `responseObject`: Data of the currently returned record or report

<a id="fbreqhistorymodel"></a>

```objective-c
/** 请求历史记录配置｜Request History Configuration */
@interface FBReqHistoryModel : NSObject

/** 请求的历史记录类型｜The requested history type */
@property (nonatomic, assign) FB_MULTIPLERECORDREPORTS recordType;

/** 请求开始时间，秒（时间戳）｜Request start time, seconds (timestamp) */
@property (nonatomic, assign) NSInteger startTime;

/** 请求结束时间，秒（时间戳）｜Request end time, seconds (timestamp) */
@property (nonatomic, assign) NSInteger endTime;
@end
```

<a id="fb_multiplerecordreports"></a>

```objective-c
/** 获取多个记录报告｜Get multiple record reports */
typedef NS_ENUM (NSInteger, FB_MULTIPLERECORDREPORTS) {
    FB_MULTIPLERECORDREPORTS_ERROR,               //获取前检查参数回调失败了，不能作为获取参数，仅用于回调内处理异常｜The callback for checking parameters before getting failed. It cannot be used as a parameter for getting. It is only used to handle exceptions in the callback.
    FB_CurrentDayActivityData           = 1<<0,   //当日实时测量数据｜Real time measurement data of the day
    FB_HeartRateRecording               = 1<<1,   //心率记录｜Heart rate recording
    FB_StepCountRecord                  = 1<<2,   //计步记录｜Step counting record
    FB_BloodOxygenRecording             = 1<<3,   //血氧记录｜Blood oxygen record
    FB_BloodPressureRecording           = 1<<4,   //血压记录｜Blood pressure record
    FB_HFHeartRateRecording             = 1<<5,   //运动高频心率记录(1秒1次)｜Sports high-frequency heart rate recording (1 time per second)
    FB_StressRecording                  = 1<<6,   //精神压力记录｜Stress Record
    FB_SportsDetailsRecord              = 1<<7,   //运动详情记录｜Sports detail record
    FB_SportsPositioningRecord          = 1<<8,   //运动定位记录｜Sports positioning record
    FB_DailyActivityReport              = 1<<9,   //每日活动报告｜Daily activity report
    FB_OnHourActivityReport             = 1<<10,  //整点活动报告｜On hour activity report
    FB_SleepStatisticsReport            = 1<<11,  //睡眠统计报告｜Sleep statistics report
    FB_SleepStateRecording              = 1<<12,  //睡眠状态记录｜Sleep state recording
    FB_CurrentSleepStatisticsReport     = 1<<13,  //当前睡眠实时统计报告｜Current sleep real time statistics report
    FB_CurrentSleepStateRecording       = 1<<14,  //当前睡眠实时状态记录｜Current sleep real time status record
    FB_SportsRecordList                 = 1<<15,  //运动记录列表｜Sports record list
    FB_SportsStatisticsReport           = 1<<16,  //运动统计报告｜Sports statistics report
    FB_Sports_Statistics_Details_Report = 1<<17,  //运动统计报告+运动详情纪录｜Sports statistics report + sports details record
    FB_ManualMeasurementData            = 1<<18,  //手动测量数据｜Manual measurement data
    FB_AirPressureRecording             = 1<<19,  //气压记录｜Air pressure record
    FB_BloodComponentRecording          = 1<<20,  //血液成分记录｜Blood component records
    FB_BloodGlucoseRecording            = 1<<21,  //血糖记录｜Blood glucose record
};
```

**Code example, get heart rate records and sleep statistics reports at once:**

```objective-c
NSInteger endTime = (NSInteger)NSDate.date.timeIntervalSince1970;
NSInteger startTime = endTime - 7 * 24 * 60 * 60;

FBReqHistoryModel *heartRate = FBReqHistoryModel.new;
heartRate.recordType = FB_HeartRateRecording;
heartRate.startTime = startTime;
heartRate.endTime = endTime;

FBReqHistoryModel *sleep = FBReqHistoryModel.new;
sleep.recordType = FB_SleepStatisticsReport;
sleep.startTime = startTime;
sleep.endTime = endTime;

[FBBgCommand.sharedInstance fbGetSpecialRecordsAndReportsDataWithType:@[heartRate, sleep] withBlock:^(FB_RET_CMD status, FB_MULTIPLERECORDREPORTS recordType, id _Nullable responseObject, float progress, NSError * _Nullable error) {
    if (error) {
        // recordType 为 FB_MULTIPLERECORDREPORTS_ERROR 时整个请求失败，否则为该类型失败｜The whole request failed when recordType is FB_MULTIPLERECORDREPORTS_ERROR, otherwise only this type failed
        NSLog(@"%@", error.localizedDescription);
    }
    else if (status != FB_DATATRANSMISSIONDONE) {
        NSLog(@"%.f%%", progress * 100);
    }
    else if (recordType == FB_HeartRateRecording) {
        NSArray <FBTypeRecordModel *> *records = responseObject;
        NSLog(@"%ld", (long)records.count);
    }
    else if (recordType == FB_SleepStatisticsReport) {
        NSArray <FBSleepCaculateReportModel *> *reports = responseObject;
        NSLog(@"%ld", (long)reports.count);
    }
}];
```

### Get personal user information

```objective-c
- (void)fbGetPersonalUserInforWithBlock:(FBGetPersonalUserInforBlock _Nonnull)fbBlock;

typedef void (^FBGetPersonalUserInforBlock)(FB_RET_CMD status, float progress, FBUserInforModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Personal user information

<a id="fbuserinformodel"></a>

```objective-c
/** 用户个人信息｜User personal information */
@interface FBUserInforModel : NSObject

/** 用户ID（大于0，小于0xFFFFFFFF）｜User ID (greater than 0, less than 0xFFFFFF) */
@property (nonatomic, assign) NSInteger userId;

/** 用户昵称（长度小于或等于31个字节，用户昵称超出最大长度，自动截取）｜User nickname (the length is less than or equal to 31 bytes, and the user nickname exceeds the maximum length, automatically intercepted) */
@property (nonatomic, copy) NSString *userNickname;

/** 用户身高（单位cm，大于100，小于250）｜User's height (in cm, greater than 100, less than 250) */
@property (nonatomic, assign) NSInteger userHeight;

/** 用户体重（单位kg， 大于30，  小于250）｜User's weight (in kg, more than 30, less than 250) */
@property (nonatomic, assign) NSInteger userWeight;

/** 时区偏移时间（分钟）｜Time zone offset time (minutes) */
@property (nonatomic, assign) NSInteger userTimeZoneMinute;

/** 用户性别｜User gender */
@property (nonatomic, assign) FB_USERGENDER UserGender;

/** 用户年龄（大于5岁，小于130岁）｜User age (over 5, under 130) */
@property (nonatomic, assign) NSInteger userAge;

/** 用户生日（时间戳，单位秒）｜User birthday (timestamp, in seconds) */
@property (nonatomic, assign) NSInteger userBirthday;

/** 用户步幅（单位cm）｜User stride (in cm) */
@property (nonatomic, assign) NSInteger userStride;

/** 女性生理周期信息｜Female physiological cycle information */
@property (nonatomic, strong) FBFemalePhysiologyModel *physiologyModel;
@end
```

<a id="fb_usergender"></a>

```objective-c
/** 用户性别｜User gender */
typedef NS_ENUM (NSInteger, FB_USERGENDER) {
    FB_UserMale   = 0,  //男性｜Male
    FB_UserFemale = 1,  //女性｜Female
};
```

<a id="fbfemalephysiologymodel"></a>

```objective-c
/** 女性生理周期信息｜Female physiological cycle information */
@interface FBFemalePhysiologyModel : NSObject

/** 健康模式设置｜Health mode setting */
@property (nonatomic, assign) FB_FEMALEPHYSIOLOGICALHEALTHMODEL HealthModel;

/** 经期开始提醒提前天数，范围1-3天 ｜The number of days in advance of menstruation start reminder, ranging from 1 to 3 days */
@property (nonatomic, assign) NSInteger daysInAdvance;

/** 经期的天数，范围3-15天｜The number of days of menstruation, ranging from 3 to 15 days */
@property (nonatomic, assign) NSInteger daysMenstruation;

/** 周期长度，范围17-60天｜Cycle length, ranging from 17 to 60 days */
@property (nonatomic, assign) NSInteger cycleLength;

/** 最近一次月经，年（最近两年）｜Last menstruation, year (last two years) */
@property (nonatomic, assign) NSInteger lastYear;

/** 最近一次月经，月｜Last menstruation, month */
@property (nonatomic, assign) NSInteger lastMonth;

/** 最近一次月经，日｜The last menstruation, day */
@property (nonatomic, assign) NSInteger lastDay;

/** 孕期提醒方式：NO提示已怀孕天数，YES提示距离预产期天数｜Pregnancy reminder: no indicates the number of days pregnant, yes indicates the number of days away from the expected delivery date */
@property (nonatomic, assign) BOOL isPreProduction;

/** 提醒时间，小时｜Reminder time, hours */
@property (nonatomic, assign) NSInteger reminderHours;

/** 提醒时间，分钟｜Reminder time, minutes */
@property (nonatomic, assign) NSInteger reminderMinutes;

/** 设备提醒开关，NO关，YES开｜Device reminder switch, no off, yes on */
@property (nonatomic, assign) BOOL reminderSwitch;
@end
```

<a id="fb_femalephysiologicalhealthmodel"></a>

```objective-c
/** 女性生理健康模式｜Female 's physical health model */
typedef NS_ENUM (NSInteger, FB_FEMALEPHYSIOLOGICALHEALTHMODEL) {
    FB_HealthModel_NotUsed              = 0,  //未启用｜Not used
    FB_HealthModel_Menstrual            = 1,  //月经期｜Menstrual period
    FB_HealthModel_PregnancyPreparation = 2,  //备孕期｜Pregnancy preparation period
    FB_HealthModel_Pregnancy            = 3,  //怀孕期｜Pregnancy
};
```

### Set personal user information

```objective-c
- (void)fbSetPersonalUserInforWithUserModel:(FBUserInforModel * _Nonnull)userModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `userModel`: Personal user information

Refer to: [`FBUserInforModel`](#fbuserinformodel)

### Get reminder/alarm information

```objective-c
- (void)fbGetClockInforWithBlock:(FBGetClockInforBlock _Nonnull)fbBlock;

typedef void (^FBGetClockInforBlock)(FB_RET_CMD status, float progress, NSArray <FBAlarmClockModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Reminder/alarm information

<a id="fbalarmclockmodel"></a>

```objective-c
/** 记事提醒/闹钟信息｜Reminder / alarm clock */
@interface FBAlarmClockModel : NSObject

// 以下值，通用，必传｜The following values, general, must be passed
/** 序号ID（0，1，2，3 ...）｜Sequence ID (0, 1, 2, 3...) */
@property (nonatomic, assign) NSInteger clockID;

/** 闹铃类别: 备忘提醒（年月日小时分钟有效），定时闹钟（仅小时分钟有效）｜Alarm category: reminder（valid for hours and minutes）, Time alarm clock（only hours and minutes） */
@property (nonatomic, assign) FB_ALARMCATEGORY clockCategory;

/** 使能开关 NO:关 YES:开（默认YES）｜Enable switch NO: off YES: on (default YES) */
@property (nonatomic, assign) BOOL clockEnableSwitch;

/** 稍后提醒开关 NO:关 YES:开（默认NO）｜Remind switch later NO: OFF YES: ON (default NO) */
@property (nonatomic, assign) BOOL remindLater;

/** 描述、备注（长度小于等于23个字节，超出最大长度，自动截取）｜Description, remarks (length is less than or equal to 23 bytes, if the maximum length is exceeded, it will be automatically intercepted) */
@property (nonatomic, copy) NSString *clockDescribe;

// 当 FB_ALARMCATEGORY==FB_Reminders 时，为备忘提醒，以下值，必传｜When FB_ ALARMCATEGORY==FB_Reminders, for reminders, the following values must be passed
/** 年月日小时分钟，格式：YYYY-MM-dd HH:mm（当闹铃类别为FB_Reminders:备忘提醒，必传；为FB_AlarmClock:定时闹钟可不传）｜Month, year, day, hour and minute, format: YYYY-MM-dd HH:mm (When the alarm type is FB_Reminders: reminder, it must be sent; when it is FB_AlarmClock: fixed time alarm, it can not be sent) */
@property (nonatomic, copy) NSString *clockYMDHm;

// 当 FB_ALARMCATEGORY==FB_AlarmClock 时，为定时闹钟，以下值，必传｜When FB_ ALARMCATEGORY==FB_AlarmClock, for alarm clock, the following values must be passed
/** 重复性，YES:周期有效，NO:一次有效｜Repeatability, YES: cycle effective, NO: once effective */
@property (nonatomic, assign) BOOL isRepeat;

/** 星期选中标记（星期日、星期一、星期二、星期三、星期四、星期五、星期六；必须设置固定七个数据的数组，传0「未选中」或1「选中」）｜Week check mark (Sunday, Monday, Tuesday, Wednesday, Thursday, Friday, Saturday; fixed array of seven data must be set, transfer 0 (unselected) or 1 (selected)) */
@property (nonatomic, strong) NSArray <NSNumber *> *clockRepeatArray;

/** 小时分钟，格式：HH:mm（当闹铃类别为FB_AlarmClock:定时闹钟，必传；为FB_Reminders:备忘提醒可不传）｜Hours and minutes, format: HH: mm (When the alarm type is FB_AlarmClock: timed alarm, it must be sent; when it is FB_Reminders: reminder, it can not be sent) */
@property (nonatomic, copy) NSString *clockHm;
@end
```

<a id="fb_alarmcategory"></a>

```objective-c
/** 闹铃类别｜Alarm category */
typedef NS_ENUM (NSInteger, FB_ALARMCATEGORY) {
    FB_Reminders  = 0,  //备忘提醒｜Reminders
    FB_AlarmClock = 1,  //定时闹钟｜Alarm clock
};
```

### Set reminder/alarm information

```objective-c
- (void)fbSetClockInforWithClockModel:(FBAlarmClockModel * _Nonnull)clockModel withRemoved:(BOOL)isRemoved withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `clockModel`: Reminder/alarm information
- `isRemoved`: YES: remove the reminder/alarm, NO: add or modify the reminder/alarm

Refer to: [`FBAlarmClockModel`](#fbalarmclockmodel)

### Get message push switch information

```objective-c
- (void)fbGetMessagePushSwitchWithBlock:(FBGetMessagePushSwitchBlock _Nonnull)fbBlock;

typedef void (^FBGetMessagePushSwitchBlock)(FB_RET_CMD status, float progress, FBMessageModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Message push switch information

<a id="fbmessagemodel"></a>

```objective-c
/** 消息推送开关信息｜Message push switch information */
@interface FBMessageModel : NSObject

/** 没有，其他类型｜No, other types */
@property (nonatomic, assign) BOOL none;

/** 电话｜Telephone */
@property (nonatomic, assign) BOOL telephone;

/** 短信｜SMS */
@property (nonatomic, assign) BOOL sms;

/** 微信｜WeChat */
@property (nonatomic, assign) BOOL weChat;

/** QQ */
@property (nonatomic, assign) BOOL qq;

/** 脸书｜Facebook */
@property (nonatomic, assign) BOOL facebook;

/** 推特｜Twitter */
@property (nonatomic, assign) BOOL twitter;

/** 领英 | LinkedIn */
@property (nonatomic, assign) BOOL linkedIn;

/** Whatsapp */
@property (nonatomic, assign) BOOL whatsapp;

/** Line */
@property (nonatomic, assign) BOOL line;

/** 照片墙｜Instagram */
@property (nonatomic, assign) BOOL instagram;

/** 色拉布｜Snapchat */
@property (nonatomic, assign) BOOL snapchat;

/** Skype */
@property (nonatomic, assign) BOOL skype;

/** 谷歌邮箱｜Gmail */
@property (nonatomic, assign) BOOL gmail;

/** Outlook */
@property (nonatomic, assign) BOOL outlook;

/** Messenger */
@property (nonatomic, assign) BOOL messenger;

/** Viber */
@property (nonatomic, assign) BOOL viber;

/** Googletalk */
@property (nonatomic, assign) BOOL googletalk;

/** Vkontakte */
@property (nonatomic, assign) BOOL vkontakte;

/** Imo */
@property (nonatomic, assign) BOOL imo;

/** Imobeta */
@property (nonatomic, assign) BOOL imobeta;

/** Imolite */
@property (nonatomic, assign) BOOL imolite;

/** Chatapp */
@property (nonatomic, assign) BOOL chatapp;

/** Kik */
@property (nonatomic, assign) BOOL kik;

/** Skred */
@property (nonatomic, assign) BOOL skred;

/** Telegramx */
@property (nonatomic, assign) BOOL telegramx;

/** Beechat */
@property (nonatomic, assign) BOOL beechat;

/** Teamtalk */
@property (nonatomic, assign) BOOL teamtalk;

/** Kakao */
@property (nonatomic, assign) BOOL kakao;

/** Ftalk */
@property (nonatomic, assign) BOOL ftalk;

/** Rimet */
@property (nonatomic, assign) BOOL rimet;

/** Wework */
@property (nonatomic, assign) BOOL wework;

/** 红包｜Red envelope/Hong Bao */
@property (nonatomic, assign) BOOL HongBao;

/** Missedcall */
@property (nonatomic, assign) BOOL missedcall;

/** Calendar */
@property (nonatomic, assign) BOOL calendar;

/** Applemusic */
@property (nonatomic, assign) BOOL applemusic;

/** Googlemaps */
@property (nonatomic, assign) BOOL googlemaps;

/** Likee */
@property (nonatomic, assign) BOOL likee;

/** Messages */
@property (nonatomic, assign) BOOL messages;

/** Mono */
@property (nonatomic, assign) BOOL mono;

/** Odnoklassniki */
@property (nonatomic, assign) BOOL odnoklassniki;

/** Privat */
@property (nonatomic, assign) BOOL privat;

/** Youtube */
@property (nonatomic, assign) BOOL youtube;

/** Youtubemusic */
@property (nonatomic, assign) BOOL youtubemusic;

/** Zoom */
@property (nonatomic, assign) BOOL zoom;

/** Telegram */
@property (nonatomic, assign) BOOL telegram;

/** Tiktok */
@property (nonatomic, assign) BOOL tiktok;

/** Pinterest */
@property (nonatomic, assign) BOOL pinterest;

/** 未接来电｜Missed call */
@property (nonatomic, assign) BOOL missCall;

/** discord */
@property (nonatomic, assign) BOOL discord;

/** whitetb */
@property (nonatomic, assign) BOOL whitetb;

/** email */
@property (nonatomic, assign) BOOL email;

/** fastrack_reflex_world */
@property (nonatomic, assign) BOOL fastrack_reflex_world;

/** inshort */
@property (nonatomic, assign) BOOL inshort;

/** amazon */
@property (nonatomic, assign) BOOL amazon;

/** flipkart */
@property (nonatomic, assign) BOOL flipkart;

/** smartworld */
@property (nonatomic, assign) BOOL smartworld;

/** postal */
@property (nonatomic, assign) BOOL postal;

/** Drive */
@property (nonatomic, assign) BOOL drive;

/** Prime Video */
@property (nonatomic, assign) BOOL primeVideo;

/** Slack */
@property (nonatomic, assign) BOOL slack;

/** Spotify */
@property (nonatomic, assign) BOOL spotify;

/** Uber */
@property (nonatomic, assign) BOOL uber;

/** Wynk Music */
@property (nonatomic, assign) BOOL wynkMusic;

/** Yahoo Mail */
@property (nonatomic, assign) BOOL yahooMail;

/** 总开关｜Maste rSwitch */
@property (nonatomic, assign) BOOL masterSwitch;
@end
```

### Set message push switch information

```objective-c
- (void)fbSetMessagePushSwitchWithData:(FBMessageModel *)messageModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `messageModel`: Message push switch information

Refer to: [`FBMessageModel`](#fbmessagemodel)

### Get sedentary reminder information

```objective-c
- (void)fbGetLongSitInforWithBlock:(FBGetLongSitInforBlock _Nonnull)fbBlock;

typedef void (^FBGetLongSitInforBlock)(FB_RET_CMD status, float progress, FBLongSitModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Sedentary reminder information

<a id="fblongsitmodel"></a>

```objective-c
/** 久坐提醒信息｜Sedentary reminder */
@interface FBLongSitModel : NSObject

/** 久坐提醒开关 NO:关闭 YES:打开（默认YES）｜Sedentary reminder switch NO: off YES: on (Default: YES) */
@property (nonatomic, assign) BOOL enable;

/** 检测起始时间，一天的绝对分钟（大于等于0分钟，小于1440分钟，起始时间小于结束时间）（默认480，即08:00）｜Detection start time, absolute minutes of a day (greater than or equal to 0 minutes, less than 1440 minutes, start time less than end time) (the default is 480, i.e. 08:00) */
@property (nonatomic, assign) NSInteger startTime;

/** 检测结束时间，一天的绝对分钟（大于等于0分钟，小于1440分钟，结束时间大于起始时间）（默认1080，即18:00）｜Detection end time, absolute minutes of a day (greater than or equal to 0 minutes, less than 1440 minutes, end time greater than start time) (the default is 1080, i.e. 18:00) */
@property (nonatomic, assign) NSInteger endTime;

/** 久坐持续时间检测时间（分钟），在这个时间内步数不达标，进行久坐提醒（默认45）｜The detection time of sedentary duration（minutes）. If the steps are not up to standard within this time, the sedentary reminder will be given (Default: 45) */
@property (nonatomic, assign) NSInteger continueTime;

/** 目标步数，在持续时间内低于这个值，进行久坐提醒（默认100）｜If the target step number is lower than this value in the duration, the sedentary reminder will be given (Default: 100) */
@property (nonatomic, assign) NSInteger targetSteps;
@end
```

### Set sedentary reminder information

```objective-c
- (void)fbSetLongSitInforWithModel:(FBLongSitModel * _Nonnull)longSitModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `longSitModel`: Sedentary reminder information

Refer to: [`FBLongSitModel`](#fblongsitmodel)

### Get heart rate level judgment information

```objective-c
- (void)fbGetHeartRateInforWithBlock:(FBGetHeartRateInforBlock _Nonnull)fbBlock;

typedef void (^FBGetHeartRateInforBlock)(FB_RET_CMD status, float progress, FBHeartRateRatingModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Heart rate level determination information

<a id="fbheartrateratingmodel"></a>

```objective-c
/** 心率等级判定信息｜Heart rate level determination information */
@interface FBHeartRateRatingModel : NSObject

/** 超过这个百分比，认定为 mix_hr｜If the percentage exceeds this, it will be regarded as mix_hr */
@property (nonatomic, assign) NSInteger min_hr;

/** 超过这个百分比，认定为 moderate｜If the percentage exceeds this, it will be regarded as moderate */
@property (nonatomic, assign) NSInteger moderate;

/** 超过这个百分比，认定为 vigorous｜If the percentage exceeds this, it will be regarded as vigorous */
@property (nonatomic, assign) NSInteger vigorous;

/** 超过这个百分比，认定为 max_hr｜If it exceeds this percentage, it is regarded as max_hr */
@property (nonatomic, assign) NSInteger max_hr;

/** 最高心率值｜Maximum heart rate */
@property (nonatomic, assign) NSInteger heigt_hr;

/** 只有心率值在这个时间宽度都在某个级别以 上，才确定新等级｜Only when the heart rate value is above a certain level in this time width can the new level be determined */
@property (nonatomic, assign) NSInteger other_hr;
@end
```

### Set heart rate level judgment information

```objective-c
- (void)fbSetHeartRateInforWithModel:(FBHeartRateRatingModel * _Nonnull)heartAlgoModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `heartAlgoModel`: Heart rate level determination information

Refer to: [`FBHeartRateRatingModel`](#fbheartrateratingmodel)

### Get drinking water reminder information

```objective-c
- (void)fbGetDrinkWaterWithBlock:(FBGetDrinkWaterBlock _Nonnull)fbBlock;

typedef void (^FBGetDrinkWaterBlock)(FB_RET_CMD status, float progress, FBWaterClockModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Water drinking reminder information

<a id="fbwaterclockmodel"></a>

```objective-c
/** 喝水提醒信息｜Water drinking reminder information */
@interface FBWaterClockModel : NSObject

/** 提醒起始时间，一天的绝对分钟（大于等于0分钟，小于1440分钟，起始时间小于结束时间）（默认480，即08:00）｜Reminder start time, absolute minutes of a day (greater than or equal to 0 minutes, less than 1440 minutes, start time less than end time) (the default is 480, i.e. 08:00) */
@property (nonatomic, assign) NSInteger startTime;

/** 提醒结束时间，一天的绝对分钟（大于等于0分钟，小于1440分钟，结束时间大于起始时间）（默认1080，即18:00）｜Reminder end time, absolute minutes of a day (greater than or equal to 0 minutes, less than 1440 minutes, end time greater than start time) (the default is 1080, i.e. 18:00) */
@property (nonatomic, assign) NSInteger endTime;

/** 提醒周期，如果为 0 只提醒一次（默认60）｜Reminder cycle, if it is 0, only remind once  (Default: 60) */
@property (nonatomic, assign) NSInteger repeatCount;

/** 提醒开关，NO:关闭  YES:打开（默认YES）｜Reminder switch, NO: off, YES: on (Default: YES) */
@property (nonatomic, assign) BOOL alterSwitch;
@end
```

### Set drinking water reminder information

```objective-c
- (void)fbSetDrinkWaterWithModel:(FBWaterClockModel * _Nonnull)drinkWaterModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `drinkWaterModel`: Water drinking reminder information

Refer to: [`FBWaterClockModel`](#fbwaterclockmodel)

### Get Do Not Disturb information

```objective-c
- (void)fbGetNotDisturbWithBlock:(FBGetNotDisturbBlock _Nonnull)fbBlock;

typedef void (^FBGetNotDisturbBlock)(FB_RET_CMD status, float progress, FBNotDisturbModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Do Not Disturb information

<a id="fbnotdisturbmodel"></a>

```objective-c
/** 勿扰提醒信息｜Do not disturb reminder message */
@interface FBNotDisturbModel : NSObject

/** 勿扰提醒起始时间，一天的绝对分钟（大于等于0分钟，小于1440分钟，起始时间小于结束时间）（默认360，即06:00）｜Do not disturb reminder start time, absolute minutes of a day (greater than or equal to 0 minutes, less than 1440 minutes, start time less than end time) */
@property (nonatomic, assign) NSInteger startTime;

/** 勿扰提醒结束时间，一天的绝对分钟（大于等于0分钟，小于1440分钟，结束时间大于起始时间）（默认1260，即21:00）｜Do not disturb reminder end time, absolute minutes of a day (greater than or equal to 0 minutes, less than 1440 minutes, end time greater than start time) */
@property (nonatomic, assign) NSInteger endTime;

/** 勿扰提醒开关，NO:关闭  YES:打开（默认NO）｜Reminder switch, NO: off, YES: on (Default: NO) */
@property (nonatomic, assign) BOOL alterSwitch;
@end
```

### Set Do Not Disturb information

```objective-c
- (void)fbSetNotDisturbWithModel:(FBNotDisturbModel * _Nonnull)notDisturbModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `notDisturbModel`: Do Not Disturb information

Refer to: [`FBNotDisturbModel`](#fbnotdisturbmodel)

### Get heart rate detection information

```objective-c
- (void)fbGetHeartTestPeriodsWithBlock:(FBGetHeartTestPeriodsBlock _Nonnull)fbBlock;

typedef void (^FBGetHeartTestPeriodsBlock)(FB_RET_CMD status, float progress, FBHrCheckModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Heart rate detection information

<a id="fbhrcheckmodel"></a>

```objective-c
/** 心率检测信息，为全天候检测，建议只可修改提醒周期｜The heart rate detection information is all-weather detection, and it is recommended that only the reminder cycle can be modified */
@interface FBHrCheckModel : NSObject

/** 心率检测起始时间，一天的绝对分钟（大于等于0分钟，小于1440分钟，起始时间小于结束时间）｜Start time of heart rate detection, absolute minutes of a day (greater than or equal to 0 minutes, less than 1440 minutes, start time less than end time) */
@property (nonatomic, assign) NSInteger startTime;

/** 心率检测结束时间，一天的绝对分钟（大于等于0分钟，小于1440分钟，结束时间大于起始时间）｜End time of heart rate detection, absolute minutes of a day (greater than or equal to 0 minutes, less than 1440 minutes, end time greater than start time) */
@property (nonatomic, assign) NSInteger endTime;

/** 心率检测周期，分钟，如果为 0 只检测一次，为10的整倍数｜Heart rate detection cycle, minutes, if it is 0, only detect once, it is an integral multiple of 10 */
@property (nonatomic, assign) NSInteger repeatCount;

/** 自动检测开关，NO:关闭  YES:打开｜Automatic detection switch, NO: off, YES: on */
@property (nonatomic, assign) BOOL alterSwitch;
@end
```

### Set heart rate detection information

```objective-c
- (void)fbSetHeartTestPeriodsWithModel:(FBHrCheckModel * _Nonnull)hrCheckModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `hrCheckModel`: Heart rate detection information

Refer to: [`FBHrCheckModel`](#fbhrcheckmodel)

### Get wrist-raise screen-on information

```objective-c
- (void)fbGetWristTimeWithBlock:(FBGetWristTimeBlock _Nonnull)fbBlock;

typedef void (^FBGetWristTimeBlock)(FB_RET_CMD status, float progress, FBWristModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Wrist-raise screen-on information

<a id="fbwristmodel"></a>

```objective-c
/** 抬腕亮屏信息｜Wrist lifting light screen information */
@interface FBWristModel : NSObject

/** 抬腕有效起始时间，当天的绝对分钟（大于等于0分钟，小于1440分钟，起始时间小于结束时间）（默认360，即06:00）｜Effective starting time of wrist lifting, absolute minutes of the day (greater than or equal to 0 minutes, less than 1440 minutes, start time less than end time)  (the default is 360, i.e. 06:00) */
@property (nonatomic, assign) NSInteger startTime;

/** 抬腕有效结束时间，当天的绝对分钟（大于等于0分钟，小于1440分钟，结束时间大于起始时间）（默认1320，即22:00）｜Effective end time of wrist lifting, absolute minutes of the day (greater than or equal to 0 minutes, less than 1440 minutes, end time greater than start time)  (the default is 1320, i.e. 22:00) */
@property (nonatomic, assign) NSInteger endTime;

/** 抬腕亮屏开关，NO:关闭  YES:打开（默认YES）｜Wrist lifting light screen switch, NO: off, 1: YES (Default: YES) */
@property (nonatomic, assign) BOOL alterSwitch;
@end
```

### Set wrist-raise screen-on information

```objective-c
- (void)fbSetWristTimeWithModel:(FBWristModel * _Nonnull)wristModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `wristModel`: Wrist-raise screen-on information

Refer to: [`FBWristModel`](#fbwristmodel)

### Get sports target information

```objective-c
- (void)fbGetSportsTagargetWithBlock:(FBGetSportsTagargetBlock _Nonnull)fbBlock;

typedef void (^FBGetSportsTagargetBlock)(FB_RET_CMD status, float progress, FBSportTargetModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Sports target information

<a id="fbsporttargetmodel"></a>

```objective-c
/** 运动目标信息｜Moving target information */
@interface FBSportTargetModel : NSObject

/** 目标步数开关：NO:关  YES:开｜Target step switch：NO:off YES: on */
@property (nonatomic, assign) BOOL stepSwitch;

/** 目标卡路里开关：NO:关  YES:开｜Target calorie switch：NO:off YES: on */
@property (nonatomic, assign) BOOL caculateSwitch;

/** 目标距离开关：NO:关  YES:开｜Target distance switch：NO:off YES: on */
@property (nonatomic, assign) BOOL distanceSwitch;

/** 运动目标参数开关：NO:关  YES:开｜Moving target parameter switch：NO:off YES: on */
@property (nonatomic, assign) BOOL sportSwicth;

/** 目标之步数｜Step target */
@property (nonatomic, assign) NSInteger stepTarget;

/** 目标之卡路里消耗（千卡）｜Target calorie consumption (kcal) */
@property (nonatomic, assign) NSInteger calorieTarget;

/** 目标之里程数（米）｜Distance target (m) */
@property (nonatomic, assign) NSInteger distanceTarget;

/** 目标之运动时间（分钟）｜Sport time target (minute) */
@property (nonatomic, assign) NSInteger sportTimeTarget;
@end
```

### Set sports target information

```objective-c
- (void)fbSetSportsTagargetWithModel:(FBSportTargetModel * _Nonnull)sportTargetModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `sportTargetModel`: Sports target information

Refer to: [`FBSportTargetModel`](#fbsporttargetmodel)

### Set today's weather details

```objective-c
- (void)fbPushTodayWeatherDetailsWithModel:(FBWeatherDetailsModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`: Today's weather details

<a id="fbweatherdetailsmodel"></a>

```objective-c
/** 推送今日天气详情消息参数｜Push today's weather details message parameters */
@interface FBWeatherDetailsModel : NSObject

/** 城市名称（仅当 FBAllConfigObject.firmwareConfig.supportWeatherCityName == YES 时有效）｜City name (Only valid if FBAllConfigObject.firmwareConfig.supportWeatherCityName == YES) */
@property (nonatomic, copy) NSString *cityName;

/** 天气｜Weather */
@property (nonatomic, assign) FB_WEATHER Weather;

/** 空气质量等级｜Air quality level */
@property (nonatomic, assign) FB_AIRLEVEL AirCategory;

/** 空气温度｜air temperature */
@property (nonatomic, assign) NSInteger airTemp;

/** 体感温度（C）｜Somatosensory temperature (c) */
@property (nonatomic, assign) NSInteger somatTemp;

/** 最低温度，可以为负数｜The lowest temperature can be negative */
@property (nonatomic, assign) NSInteger tempMin;

/** 最高温度，可以为负数｜The highest temperature can be negative */
@property (nonatomic, assign) NSInteger tempMax;

/** 日出时间，小时｜Sunrise time, hours */
@property (nonatomic, assign) NSInteger sunriseHours;

/** 日出时间，分钟｜Sunrise time, minutes */
@property (nonatomic, assign) NSInteger sunriseMinutes;

/** 日落时间，小时｜Sunset time, hours */
@property (nonatomic, assign) NSInteger sunsetHours;

/** 日落时间，分钟｜Sunset time, minutes */
@property (nonatomic, assign) NSInteger sunsetMinutes;

/** 湿度（%）｜Humidity (%) */
@property (nonatomic, assign) NSInteger humidity;

/** 风向｜Wind direction */
@property (nonatomic, assign) EM_WINDDIRECTION WindDirection;

/** 风速度（米/秒）｜Wind speed (M / s) */
@property (nonatomic, assign) NSInteger windSpeed;

/** 最近2小时降水概率（%）｜Precipitation probability in the last 2 hours (%) */
@property (nonatomic, assign) NSInteger probability;

/** 降水量（毫米）｜Precipitation (mm) */
@property (nonatomic, assign) NSInteger precipitation;

/** 气压（百帕）｜Air pressure (HPA) */
@property (nonatomic, assign) NSInteger airPressure;

/** 能见度（米）｜Visibility (m) */
@property (nonatomic, assign) NSInteger visibility;

/** 紫外线指数｜UV index */
@property (nonatomic, assign) NSInteger UV_index;
@end
```

<a id="fb_weather"></a>

```objective-c
/** 天气｜Weather */
typedef NS_ENUM (NSInteger, FB_WEATHER) {
    WT_SUNNY               = 0,   //晴｜Sunny
    WT_PARTLY_CLOUDY       = 1,   //多云｜Cloudy
    WT_WIND                = 2,   //风｜Wind
    WT_CLOUDY              = 3,   //阴天｜Overcast
    WT_LIGHT_RAIN          = 4,   //小雨｜Light rain
    WT_HEAVY_RAIN          = 5,   //大雨｜Heavy rain
    WT_SNOW                = 6,   //雪｜Snow
    WT_THUNDER_SHOWER      = 7,   //雷阵雨｜Thunder shower
    WT_SUNNY_NIGHT         = 8,   //晴晚上｜Sunny night
    WT_PARTLY_CLOUDY_NIGHT = 9,   //多云晚上｜Cloudy night
    WT_STANDSTORM          = 10,  //沙尘暴｜Sand storm
    WT_SHOWER              = 11,  //阵雨｜Shower
    WT_SHOWER_NIGHT        = 12,  //阵雨晚上｜Shower night
    WT_SLEET               = 13,  //雨夹雪｜Sleet
    WT_SMOG                = 14,  //雾、霾｜Fog and haze
    WT_LIGHT_SNOW          = 15,  //小雪｜Light snow
    WT_HEAVY_SNOW          = 16,  //大雪｜Heavy snow
    WT_MODERATE_RAIN       = 17,  //中雨｜Moderate rain
    WT_RAINSTORM           = 18,  //暴雨｜Rainstorm
    WT_UNKNOW              = 255, //未知天气｜Unknown weather
};
```

<a id="fb_airlevel"></a>

```objective-c
/** 空气质量等级｜Air quality level */
typedef NS_ENUM (NSInteger, FB_AIRLEVEL) {
    AL_BAD     = 0,  //差｜Bad
    AL_GOOD    = 1,  //良｜Good
    AL_WONDFUL = 2,  //优｜Wonderful
};
```

<a id="em_winddirection"></a>

```objective-c
/** 风向｜Wind direction */
typedef NS_ENUM (NSInteger, EM_WINDDIRECTION) {
    WD_0 = 0,  //无风｜No wind
    WD_1 = 1,  //东风｜East wind
    WD_2 = 2,  //东南风｜Southeast wind
    WD_3 = 3,  //南风｜South wind
    WD_4 = 4,  //西南风｜Southwest wind
    WD_5 = 5,  //西风｜Westerly
    WD_6 = 6,  //西北风｜Northwest wind
    WD_7 = 7,  //北风｜North wind
    WD_8 = 8,  //东北风｜Northeasterly wind
};
```

### Set future weather forecast information

```objective-c
- (void)fbPushWeatherMessageWithModel:(NSArray <FBWeatherModel *> *)weatherArray withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `weatherArray`: Future weather forecast information

<a id="fbweathermodel"></a>

```objective-c
/** 推送天气消息参数｜Push weather message parameters */
@interface FBWeatherModel : NSObject

/**
 序号ID，0:昨天、1:今天、2:明天、3:后天......｜Serial number ID, 0: yesterday, 1: today, 2: tomorrow, 3: the day after tomorrow ......
 @note  根据 FBAllConfigObject.firmwareConfig.support_14days_Weather 来标识是否支持未来14天天气预报（YES：序号ID支持0-15，NO：序号ID支持0-6）｜According to FBAllConfigObject.firmwareConfig.support_14days_Weather to identify whether the weather forecast for the next 14 days is supported (YES: serial number ID supports 0-15, NO: serial number ID supports 0-6)
*/
@property (nonatomic, assign) NSInteger days;

/** 天气｜Weather */
@property (nonatomic, assign) FB_WEATHER Weather;

/** 最低温度，可以为负数｜The lowest temperature can be negative */
@property (nonatomic, assign) NSInteger tempMin;

/** 最高温度，可以为负数｜The highest temperature can be negative */
@property (nonatomic, assign) NSInteger tempMax;

/** 空气质量等级｜Air quality level */
@property (nonatomic, assign) FB_AIRLEVEL AirCategory;

/** PM2.5等级｜PM2.5 */
@property (nonatomic, assign) FB_PM25 PM2p5;
@end
```

See also: [`FB_WEATHER`](#fb_weather), [`FB_AIRLEVEL`](#fb_airlevel)

<a id="fb_pm25"></a>

```objective-c
/** PM2.5等级｜PM2.5 grade */
typedef NS_ENUM (NSInteger, FB_PM25) {
    PM_LEVEL1 = 0,  //优｜Wonderful
    PM_LEVEL2 = 1,  //良｜Good
    PM_LEVEL3 = 2,  //轻度污染｜Light pollution
    PM_LEVEL4 = 3,  //中度污染｜Moderate pollution
    PM_LEVEL5 = 4,  //重度污染｜Heavy pollution
};
```

### Push the phone location from the app

⚠️ This API is deprecated (`API_DEPRECATED`).

```objective-c
- (void)fbPushMobileLocationInformationWithLongitude:(float)longitude withLatitude:(float)latitude withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `longitude`: Longitude
- `latitude`: Latitude

### Get female physiological cycle information

```objective-c
- (void)fbGetFemaleCircadianCycleWithBlock:(FBGetFemaleCircadianCycleBlock _Nonnull)fbBlock;

typedef void (^FBGetFemaleCircadianCycleBlock)(FB_RET_CMD status, float progress, FBFemalePhysiologyModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Female physiological cycle information

Refer to: [`FBFemalePhysiologyModel`](#fbfemalephysiologymodel)

### Set female physiological cycle information

```objective-c
- (void)fbSetFemaleCircadianCycleWithModel:(FBFemalePhysiologyModel * _Nonnull)physiologyModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `physiologyModel`: Female physiological cycle information

Refer to: [`FBFemalePhysiologyModel`](#fbfemalephysiologymodel)

### Get abnormal heart rate reminder information

```objective-c
- (void)fbGetAbnormalHeartRateReminderWithBlock:(FBGetAbnormalHeartRateReminderBlock _Nonnull)fbBlock;

typedef void (^FBGetAbnormalHeartRateReminderBlock)(FB_RET_CMD status, float progress, FBHrReminderModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Abnormal heart rate reminder information

<a id="fbhrremindermodel"></a>

```objective-c
/** 心率异常提醒信息｜Abnormal heart rate reminder information */
@interface FBHrReminderModel : NSObject

/** 心率异常提醒开关 NO:关闭 YES:打开｜Abnormal heart rate reminder switch No: off yes: on */
@property (nonatomic, assign) BOOL enable;

/** 心率提醒上限，心率超高提醒｜Heart rate reminder upper limit, heart rate ultra-high reminder */
@property (nonatomic, assign) NSInteger highReminder;

/** 心率提醒下限，心率过低提醒｜Low heart rate reminder */
@property (nonatomic, assign) NSInteger lowReminder;

/** 心率值连续超标次数（达到超标的次数时才会提醒）｜The number of times the heart rate value exceeds the standard continuously (it will be reminded only when the number exceeds the standard) */
@property (nonatomic, assign) NSInteger exceedanceTimes;

/** 检测起始时间，一天的绝对分钟（大于等于0分钟，小于1440分钟，起始时间小于结束时间）｜Detection start time, absolute minutes of a day (greater than or equal to 0 minutes, less than 1440 minutes, start time less than end time) */
@property (nonatomic, assign) NSInteger startTime;

/** 检测结束时间，一天的绝对分钟（大于等于0分钟，小于1440分钟，结束时间大于起始时间）｜Detection end time, absolute minutes of a day (greater than or equal to 0 minutes, less than 1440 minutes, end time greater than start time) */
@property (nonatomic, assign) NSInteger endTime;
@end
```

### Set abnormal heart rate reminder information

```objective-c
- (void)fbSetAbnormalHeartRateReminderWithModel:(FBHrReminderModel * _Nonnull)hrReminderModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `hrReminderModel`: Abnormal heart rate reminder information

Refer to: [`FBHrReminderModel`](#fbhrremindermodel)

### GPS sports interconnection data interaction

```objective-c
- (void)fbGPSMotionInterconnectionWithModel:(FBMotionInterconnectionModel * _Nonnull)model withBlock:(FBMotionInterconnectionBlock _Nonnull)fbBlock;

typedef void (^FBMotionInterconnectionBlock)(FB_RET_CMD status, float progress, FBMotionInterconnectionModel * _Nullable responseObject, NSError * _Nullable error);
```

- `model`: GPS sports interconnection exchange information
- `responseObject`: GPS motion interconnection data

<a id="fbmotioninterconnectionmodel"></a>

```objective-c
/** GPS运动互联数据交互信息｜Interactive information of GPS motion interconnection data */
@interface FBMotionInterconnectionModel : NSObject

// 以下数据由APP提供填充｜The following data is filled in by app
/** 当前时间(UTC)｜Current time (UTC) */
@property (nonatomic, assign) NSInteger currentTimeUTC;

/** 运动ID，用运动的开始时间作为每笔运动的唯一识别码｜Motion ID, using the start time of the motion as the unique identification code of each motion */
@property (nonatomic, assign) NSInteger motionID;

/** 运动开始时间戳(UTC)｜Motion start timestamp (UTC) */
@property (nonatomic, assign) NSInteger startMotionUTC;

/** 运动结束时间(UTC)，进行中的运动填0 ｜Motion end time (UTC), fill in 0 for ongoing exercise */
@property (nonatomic, assign) NSInteger endMotionUTC;

/** 当前运动总时间，单位秒｜Total current movement time, in seconds */
@property (nonatomic, assign) NSInteger totalTime;

/** 当前运动总卡路里（千卡）｜Total calories of current exercise (kcal) */
@property (nonatomic, assign) NSInteger totalCalories;

/** 当前本次运动轨迹运动距离（单位米，通过gps定位计算）｜Motion distance of current trajectory (unit: m, calculated by GPS positioning) */
@property (nonatomic, assign) NSInteger motionDistance;

/** 运动模式｜Motion mode  */
@property (nonatomic, assign) FB_MOTIONMODE MotionMode;

/** 本次运动最大步频（单位：步/分钟） ｜Maximum step frequency of this movement (unit: step / minute) */
@property (nonatomic, assign) NSInteger maxStepFrequency;

/** 本次运动平均步频 =步数/时间（单位：步/分钟）｜Average step frequency of this exercise = steps / time (unit: steps / minute) */
@property (nonatomic, assign) NSInteger avgStepFrequency;

/** 重复运动的周期数（来回次数，圈数）（单位：圈）｜Number of cycles of repeated motion (number of turns, turns) (unit: turns) */
@property (nonatomic, assign) NSInteger cyclesNumber;

/** 本次运动最大速度（单位：米/秒）｜Maximum speed of this movement (unit: M / s) */
@property (nonatomic, assign) CGFloat maxSpeed;

/** 本次运动平均速度 = 距离/用时（单位：米/秒）｜Average speed of this movement = distance / time (unit: M / s) */
@property (nonatomic, assign) CGFloat avgSpeed;

/** 本次有轨迹运动配速（单位：秒/公里）｜This time there is track movement pace (unit: S / km) */
@property (nonatomic, assign) NSInteger trackPace;

// 以下数据APP或手表由提供（双方都有权修改）｜The following data is provided by app or watch (both parties have the right to modify)
/** 中途休息次数｜Number of breaks */
@property (nonatomic, assign) NSInteger breaksNumber;

/** 运动状态，0停止，1进行中，2暂停（表明当前运动状态，非控制指令）｜Motion state, 0 stop, 1 in progress, 2 pause (indicating current motion state, non control command) */
@property (nonatomic, assign) NSInteger motionState;

// 以下数据由手表填充返回，APP无需设置｜The following data is filled and returned by the watch. App does not need to be set
/** 当前运动总步数｜Total current motion steps */
@property (nonatomic, assign) NSInteger totalSteps;

/** 本次运动当前实时心率（单位：次/分钟）｜Current real-time heart rate during this exercise (unit: times / minute) */
@property (nonatomic, assign) NSInteger currentHeartRate;

/** 本次运动最大心率（单位：次/分钟）｜Maximum heart rate of this exercise (unit: times / minute) */
@property (nonatomic, assign) NSInteger maxHeartRate;

/** 本次运动最小心率（单位：次/分钟）｜Minimum heart rate of this exercise (unit: times / minute) */
@property (nonatomic, assign) NSInteger minHeartRate;

/** 本次运动实时平均心率（单位：次/分钟）｜Real time average heart rate of this exercise (unit: times / minute) */
@property (nonatomic, assign) NSInteger avgHeartRate;

/** 当前心率处于的区间（热身，燃脂，有氧，高强有氧，无氧）｜The range of current heart rate (warm-up, fat burning, aerobic, high-strength aerobic, anaerobic) */
@property (nonatomic, assign) FB_MOTIONHEARTRATERANGE currentHrRange;

/** 到当前为止，热身运动时间，单位分钟，随时刷新｜Up to now, the warm-up exercise time, in minutes, is refreshed at any time */
@property (nonatomic, assign) NSInteger heartRate_level_1;

/** 到当前为止，燃脂运动时间，单位分钟，随时刷新｜Up to now, the fat burning movement time, in minutes, can be refreshed at any time */
@property (nonatomic, assign) NSInteger heartRate_level_2;

/** 到当前为止，有氧耐力运动时间，单位分钟，随时刷新｜So far, aerobic endurance exercise time, in minutes, can be refreshed at any time */
@property (nonatomic, assign) NSInteger heartRate_level_3;

/** 到当前为止，高强有氧运动时间，单位分钟，随时刷新｜So far, the time of high-strength aerobic exercise, in minutes, can be refreshed at any time */
@property (nonatomic, assign) NSInteger heartRate_level_4;

/** 到当前为止，无氧运动时间，单位分钟，随时刷新｜So far, the anaerobic exercise time, in minutes, can be refreshed at any time */
@property (nonatomic, assign) NSInteger heartRate_level_5;
@end
```

See also: [`FB_MOTIONMODE`](#motion-mode-enumeration-definition-fb_motionmode)

<a id="fb_motionheartraterange"></a>

```objective-c
/** 运动心率区间｜Motion heart rate interval @note 从上往下 等级越高｜The higher the level from top to bottom */
typedef NS_ENUM (NSInteger, FB_MOTIONHEARTRATERANGE) {
    FB_Motion_WarmUp     = 0,  //热身｜warm-up
    FB_Motion_FatBurning = 1,  //燃脂｜Fat burning
    FB_Motion_Aerobic    = 2,  //有氧耐力｜Aerobic endurance
    FB_Motion_Limit      = 3,  //高强有氧｜High strength aerobic
    FB_Motion_Anaerobic  = 4,  //无氧｜anaerobic
};
```

### Get contact information (favorite/emergency contacts)

For the supported number of contacts, see `favContactsCount` and `emergencyContactsCount` in `FBAllConfigObject.firmwareConfig`.

```objective-c
- (void)fbGetContactListWithType:(FB_CONTACTTYPE)type withBlock:(FBGetContactListBlock _Nonnull)fbBlock;

typedef void (^FBGetContactListBlock)(FB_RET_CMD status, float progress, NSArray <FBContactModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `type`: Contact type
- `responseObject`: Contact information

<a id="fb_contacttype"></a>

```objective-c
/** 联系人类型｜Contact Type */
typedef NS_ENUM (NSInteger, FB_CONTACTTYPE) {
    FB_CONTACTTYPE_FREQUENTLY   = 0x00,    //常用联系人｜Frequently used contacts
    FB_CONTACTTYPE_EMERGENCY    = 0xFF,    //紧急联系人｜Emergency Contacts
};
```

<a id="fbcontactmodel"></a>

```objective-c
/** 常用联系人信息｜Frequently used contact information */
@interface FBContactModel : NSObject

/** 联系人姓名（长度小于或等于64个字节，超出最大长度，自动截取）｜Contact name (less than or equal to 64 bytes in length, automatically intercepted if the maximum length is exceeded) */
@property (nonatomic, copy) NSString *contactName;

/** 号码归属地（长度小于或等于64个字节，超出最大长度，自动截取）｜Number location (if the length is less than or equal to 64 bytes, it will be automatically intercepted if the maximum length is exceeded) */
@property (nonatomic, copy) NSString *numberLocation;

/** 联系人号码（长度小于或等于20个字节，超出最大长度，自动截取）｜Contact number (less than or equal to 20 bytes in length, automatically intercepted if the maximum length is exceeded) */
@property (nonatomic, copy) NSString *contactNumber;
@end
```

### Set contact information (favorite/emergency contacts)

```objective-c
- (void)fbSetContactListWithType:(FB_CONTACTTYPE)type withList:(NSArray <FBContactModel *> *)modelList withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `type`: Contact type
- `modelList`: Contact information

Refer to: [`FB_CONTACTTYPE`](#fb_contacttype), [`FBContactModel`](#fbcontactmodel)

### Read off-chip flash data (unexpected restart information, for firmware analysis)

```objective-c
- (void)fbReadOffChipFlashWithHardfault:(BOOL)hardfault withBlock:(FBRequestDeviceLogsPathBlock _Nonnull)fbBlock;

typedef void (^FBRequestDeviceLogsPathBlock)(FB_RET_CMD status, float progress, NSString * _Nullable responseObject, NSError * _Nullable error);
```

- `hardfault`: YES: read Hardfault parameter information, NO: read system parameter information
- `responseObject`: File Path

### Request device logs (event-tracking data read from the OTA cache, 60K in total)

```objective-c
- (void)fbRequestDeviceLogsWithBlock:(FBRequestDeviceLogsPathBlock _Nonnull)fbBlock;

typedef void (^FBRequestDeviceLogsPathBlock)(FB_RET_CMD status, float progress, NSString * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: File Path

### Read file data at the specified paths

```objective-c
- (void)fbReadDataFileWithPaths:(NSArray <NSString *> * _Nonnull)paths withBlock:(FBRequestDeviceLogsPathArrayBlock _Nonnull)fbBlock;

typedef void (^FBRequestDeviceLogsPathArrayBlock)(FB_RET_CMD status, float progress, NSArray <NSString *> * _Nullable responseObject, NSError * _Nullable error);
```

- `paths`: Array of specified file paths
- `responseObject`: Array of file paths

### Get system function switch information

```objective-c
- (void)fbGetSystemFunctionSwitchInformationWithBlock:(FBRequestSystemFunctionSwitchInfoBlock _Nonnull)fbBlock;

typedef void (^FBRequestSystemFunctionSwitchInfoBlock)(FB_RET_CMD status, float progress, FBSystemFunctionSwitchModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: System function switch information

<a id="fbsystemfunctionswitchmodel"></a>

```objective-c
/** 系统功能开关信息｜System function switch information */
@interface FBSystemFunctionSwitchModel : NSObject

/**
 设置的类型｜type of setting
 @note 举个例子：FB_CUSTOMSETTINGSWITCHTYPE  switchType = FB_SWITCH_ALL时，表示以下全部开关会在设备端生效；FB_CUSTOMSETTINGSWITCHTYPE switchType = FB_SWITCH_HeartRate | FB_SWITCH_BloodOxygen时，表示只有【定时心率采集开关】、【定时血氧采集开关】会在设备端生效 ｜For example: when FB_CUSTOMSETTINGSWITCHTYPE switchType = FB_SWITCH_ALL, it means that all the following switches will take effect on the device side; when FB_CUSTOMSETTINGSWITCHTYPE switchType = FB_SWITCH_HeartRate | FB_SWITCH_BloodOxygen, it means that only [Scheduled Heart Rate Collection Switch] and [Scheduled Blood Oxygen Collection Switch] will take effect on the device side
 */
@property (nonatomic, assign) FB_CUSTOMSETTINGSWITCHTYPE switchType;

/** 定时心率采集开关｜Timing heart rate acquisition switch */
@property (nonatomic, assign) BOOL heartRate;

/** 定时血氧采集开关｜Timing blood oxygen collection switch */
@property (nonatomic, assign) BOOL bloodOxygen;

/** 定时血压采集开关｜Timing blood pressure collection switch */
@property (nonatomic, assign) BOOL bloodPressure;

/** 定时精神压力采集开关｜Timing mental pressure acquisition switch */
@property (nonatomic, assign) BOOL mentalPressure;

/** 通话音频开关｜Call audio switch */
@property (nonatomic, assign) BOOL callAudio;

/** 多媒体音频开关｜Multimedia Audio Switch */
@property (nonatomic, assign) BOOL multimediaAudio;

/** 勿扰开关｜Do not disturb switch */
@property (nonatomic, assign) BOOL DND;

/** 进入测试模式开关｜Enter test mode switch */
@property (nonatomic, assign) BOOL testMode;

/** 抬腕亮屏开关｜Wrist up screen switch */
@property (nonatomic, assign) BOOL wristScreen;

/** 定时血糖采集开关｜Timed blood glucose collection switch */
@property (nonatomic, assign) BOOL bloodGlucose;

/** 定时血液成分采集开关｜Timed blood component collection switch */
@property (nonatomic, assign) BOOL bloodComponent;

/** 血压私人模式开关｜Blood pressure private mode switch */
@property (nonatomic, assign) BOOL bloodPressure_prv;

/** 血糖私人模式开关｜Blood sugar private mode switch */
@property (nonatomic, assign) BOOL bloodGlucose_prv;

/** 血液成分私人模式开关｜Blood component private mode switch */
@property (nonatomic, assign) BOOL bloodComponent_prv;
@end
```

<a id="fb_customsettingswitchtype"></a>

```objective-c
/** 自定义设置开关类型｜Custom setting switch type */
typedef NS_ENUM (NSInteger, FB_CUSTOMSETTINGSWITCHTYPE) {
    FB_SWITCH_None                  = 0,            //空｜None
    FB_SWITCH_HeartRate             = 1<<0,         //定时心率采集开关｜Timing heart rate acquisition switch
    FB_SWITCH_BloodOxygen           = 1<<1,         //定时血氧采集开关｜Timing blood oxygen collection switch
    FB_SWITCH_BloodPressure         = 1<<2,         //定时血压采集开关｜Timing blood pressure collection switch
    FB_SWITCH_MentalPressure        = 1<<3,         //定时精神压力采集开关｜Timing mental pressure acquisition switch
    FB_SWITCH_CallAudio             = 1<<4,         //通话音频开关｜Call audio switch
    FB_SWITCH_MultimediaAudio       = 1<<5,         //多媒体音频开关｜Multimedia Audio Switch
    FB_SWITCH_DND                   = 1<<6,         //勿扰开关｜Do not disturb switch
    FB_SWITCH_TestMode              = 1<<7,         //进入测试模式开关｜Enter test mode switch
    FB_SWITCH_WristScreen           = 1<<8,         //抬腕亮屏开关｜Wrist up screen switch
    FB_SWITCH_BloodGlucose          = 1<<9,         //定时血糖采集开关｜Timed blood glucose collection switch
    FB_SWITCH_BloodComponent        = 1<<10,        //定时血液成分采集开关｜Timed blood component collection switch
    FB_SWITCH_BloodPressure_Prv     = 1<<11,        //血压私人模式开关｜Blood pressure private mode switch
    FB_SWITCH_BloodGlucose_Prv      = 1<<12,        //血糖私人模式开关｜Blood sugar private mode switch
    FB_SWITCH_BloodComponent_Prv    = 1<<13,        //血液成分私人模式开关｜Blood component private mode switch
    FB_SWITCH_ALL                   = 0xFFFFFFFF,   //所有｜All
};
```

### Set system function switch information

```objective-c
- (void)fbSetSystemFunctionSwitchInformation:(FBSystemFunctionSwitchModel * _Nonnull)switchModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchModel`: System function switch information

Refer to: [`FBSystemFunctionSwitchModel`](#fbsystemfunctionswitchmodel)

### Push basic AGPS location information (latitude, longitude, UTC)

```objective-c
- (void)fbPushAGPSLocationInformation:(FBAGPSLocationModel * _Nonnull)locationModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `locationModel`: AGPS location information

<a id="fbagpslocationmodel"></a>

```objective-c
/** AGPS位置信息｜AGPS location information */
@interface FBAGPSLocationModel : NSObject

/** 当前时间(UTC)｜Current time (UTC) */
@property (nonatomic, assign) NSInteger currentTimeUTC;

/** 经度 (WGS-84)｜Longitude (WGS-84) */
@property (nonatomic, assign) CGFloat longitude;

/** 纬度 (WGS-84)｜Latitude (WGS-84) */
@property (nonatomic, assign) CGFloat latitude;
/// @note 系统 CLLocationManager 定位得到的 CLLocation 坐标系就是WGS-84。关于经纬度要在地图上显示的问题：经纬度属于中国境内的，则需要先转换为火星坐标系GCJ-02；中国境外的则继续使用坐标系WGS-84。｜The CLLocation coordinate system obtained by positioning the system CLLocationManager is WGS-84. Regarding the issue of displaying longitude and latitude on the map: if the longitude and latitude are within China, they need to be converted to the Mars coordinate system GCJ-02 first; if the longitude and latitude are outside China, they will continue to use the coordinate system WGS-84.
@end
```

### Get schedule information

```objective-c
- (void)fbGetScheduleInforWithBlock:(FBGetScheduleInforBlock _Nonnull)fbBlock;

typedef void (^FBGetScheduleInforBlock)(FB_RET_CMD status, float progress, NSArray <FBScheduleModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Schedule information

<a id="fbschedulemodel"></a>

```objective-c
/** 日程信息｜Schedule information */
@interface FBScheduleModel : NSObject

// 以下值，通用，必传｜The following values, general, must be passed
/** 序号ID（0，1，2，3 ...）｜Sequence ID (0, 1, 2, 3...) */
@property (nonatomic, assign) NSInteger clockID;

/** 闹铃类别: 备忘提醒（年月日小时分钟有效），定时闹钟（仅小时分钟有效）｜Alarm category: reminder（valid for hours and minutes）, Time alarm clock（only hours and minutes） */
@property (nonatomic, assign) FB_ALARMCATEGORY clockCategory;

/** 使能开关 NO:关 YES:开（默认YES）｜Enable switch NO: off YES: on (default YES) */
@property (nonatomic, assign) BOOL clockEnableSwitch;

/** 稍后提醒开关 NO:关 YES:开（默认NO）｜Remind switch later NO: OFF YES: ON (default NO) */
@property (nonatomic, assign) BOOL remindLater;

/** 标题描述（长度小于等于12个字节，超出最大长度，自动截取）｜Title description (length is less than or equal to 12 bytes, exceeds the maximum length, automatically intercepted) */
@property (nonatomic, copy) NSString *titleDescribe;

/** 地点描述（长度小于等于32个字节，超出最大长度，自动截取）｜Location description (length less than or equal to 32 bytes, exceeding the maximum length, automatically intercepted) */
@property (nonatomic, copy) NSString *locationDescribe;

/** 内容描述（长度小于等于64个字节，超出最大长度，自动截取）｜Content description (length is less than or equal to 64 bytes, exceeds the maximum length, automatically intercepted) */
@property (nonatomic, copy) NSString *contentDescribe;

// 当 FB_ALARMCATEGORY==FB_Reminders 时，为备忘提醒，以下值，必传｜When FB_ ALARMCATEGORY==FB_Reminders, for reminders, the following values must be passed
/** 备忘提醒年月日小时分钟，时间戳（当闹铃类别为FB_Reminders:备忘提醒，必传；为FB_AlarmClock:定时闹钟可不传）｜Reminder year, month, day, hour, minute, timestamp (when the alarm category is FB_Reminders: reminder reminder, it must be sent; if it is FB_AlarmClock: scheduled alarm clock, it does not need to be sent) */
@property (nonatomic, assign) NSInteger remindersTime;

/** 备忘提醒起始时间戳（当闹铃类别为FB_Reminders:备忘提醒，必传；为FB_AlarmClock:定时闹钟可不传）｜Memo reminder starting timestamp (when the alarm category is FB_Reminders: Memo reminder, it must be transmitted; when it is FB_AlarmClock: scheduled alarm clock, it does not need to be transmitted) */
@property (nonatomic, assign) NSInteger startTime;

/** 备忘提醒结束时间戳（当闹铃类别为FB_Reminders:备忘提醒，必传；为FB_AlarmClock:定时闹钟可不传）｜Memo reminder end timestamp (when the alarm category is FB_Reminders: Memo reminder, it must be transmitted; when it is FB_AlarmClock: scheduled alarm clock, it does not need to be transmitted) */
@property (nonatomic, assign) NSInteger endTime;

// 当 FB_ALARMCATEGORY==FB_AlarmClock 时，为定时闹钟，以下值，必传｜When FB_ ALARMCATEGORY==FB_AlarmClock, for alarm clock, the following values must be passed
/** 重复性，YES:周期有效，NO:一次有效｜Repeatability, YES: cycle effective, NO: once effective */
@property (nonatomic, assign) BOOL isRepeat;

/** 星期选中标记（星期日、星期一、星期二、星期三、星期四、星期五、星期六；必须设置固定七个数据的数组，传0「未选中」或1「选中」）｜Week check mark (Sunday, Monday, Tuesday, Wednesday, Thursday, Friday, Saturday; fixed array of seven data must be set, transfer 0 (unselected) or 1 (selected)) */
@property (nonatomic, strong) NSArray <NSNumber *> *clockRepeatArray;

/** 闹钟提醒时间，一天的绝对分钟（大于等于0分钟，小于1440分钟，起始时间小于结束时间）（默认480，即08:00）（当闹铃类别为FB_AlarmClock:定时闹钟，必传；为FB_Reminders:备忘提醒可不传）｜Alarm reminder time, absolute minutes of the day (greater than or equal to 0 minutes, less than 1440 minutes, the start time is less than the end time) (default 480, which is 08:00) (when the alarm category is FB_AlarmClock: scheduled alarm clock, must be transmitted; for FB_Reminders :Memo reminder does not need to be sent) */
@property (nonatomic, assign) NSInteger clockTime;
@end
```

See also: [`FB_ALARMCATEGORY`](#fb_alarmcategory)

### Set schedule information

```objective-c
- (void)fbSetSchedulenforWithScheduleModel:(FBScheduleModel * _Nonnull)scheduleModel withRemoved:(BOOL)isRemoved withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `scheduleModel`: Schedule information
- `isRemoved`: YES: remove schedule information, NO: add or modify the schedule information

Refer to: [`FBScheduleModel`](#fbschedulemodel)

### Get system space usage information

```objective-c
- (void)fbGetSystemSpaceUsageInfoWithBlock:(FBGetSystemSpaceInfoBlock _Nonnull)fbBlock;

typedef void (^FBGetSystemSpaceInfoBlock)(FB_RET_CMD status, float progress, FBSystemSpaceModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: System space information

<a id="fbsystemspacemodel"></a>

```objective-c
/**
 系统空间使用信息｜System space usage information
 T = A + B + C + D
*/
@interface FBSystemSpaceModel : NSObject

/** T: 系统总flash空间（单位Byte）｜Total system space (unit Byte) */
@property (nonatomic, assign) NSInteger totalSystemSpace;

/** A: 系统占用空间（UI资源、日常记录、系统参数、运动报告与记录等，单位Byte）｜System space occupied (UI resources, daily records, system parameters, exercise reports and records, etc., in Byte) */
@property (nonatomic, assign) NSInteger usedSystemSpace;

/** B: 表盘应用总空间（单位Byte）｜Total space of watch face application (unit Byte) */
@property (nonatomic, assign) NSInteger totalDialSpace;

/** 表盘应用已使用空间（单位Byte）｜Space used by watch face application (unit: Byte) */
@property (nonatomic, assign) NSInteger usedDialSpace;

/** C: JS应用总空间（单位Byte）｜Total space of JS application (unit Byte) */
@property (nonatomic, assign) NSInteger totalJsAppSpace;

/** JS应用已使用空间（单位Byte）｜JS application used space (unit Byte) */
@property (nonatomic, assign) NSInteger usedJsAppSpace;

/** D: 多媒体总空间（单位Byte）｜Total multimedia space (unit Byte) */
@property (nonatomic, assign) NSInteger totalMultimediaSpace;

/** 多媒体已使用空间（单位Byte）｜Multimedia Used Space (unit Byte) */
@property (nonatomic, assign) NSInteger usedMultimediaSpace;
@end
```

### Get list file information

```objective-c
- (void)fbGetListFileInfoWithType:(FB_LISTFILEINFORTYPE)type withBlock:(FBGetListFileInfoBlock _Nonnull)fbBlock;

typedef void (^FBGetListFileInfoBlock)(FB_RET_CMD status, float progress, NSArray <FBListFileInfoModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `type`: List file types
- `responseObject`: List file information

<a id="fb_listfileinfortype"></a>

```objective-c
/** 列表文件类型｜List file types */
typedef NS_ENUM (NSInteger, FB_LISTFILEINFORTYPE) {
    FB_LISTFILEINFORTYPE_DIAL           = 1,    //表盘｜Dial
    FB_LISTFILEINFORTYPE_JSAPP          = 2,    //JS应用｜JS APP
    FB_LISTFILEINFORTYPE_MUSIC          = 3,    //音乐｜Music
    FB_LISTFILEINFORTYPE_VIDEO          = 4,    //视频｜Video
    FB_LISTFILEINFORTYPE_EBOOK          = 5,    //电子书｜eBook
    FB_LISTFILEINFORTYPE_RING_MESSAGE   = 6,    //消息提示音｜Message alert tone
    FB_LISTFILEINFORTYPE_RING_CALL      = 7,    //来电铃声｜Incoming call ringtone
    FB_LISTFILEINFORTYPE_RING_ALARM     = 8,    //闹钟铃声｜Alarm ringtone
    FB_LISTFILEINFORTYPE_MEETING        = 9,    //会议纪要｜Meeting Minutes
};
```

<a id="fblistfileinfomodel"></a>

```objective-c
/** 列表文件信息｜List file information */
@interface FBListFileInfoModel : NSObject

/** 文件完整名称，参考（FBCustomDataTools）-createFileName:的命名规则｜The complete name of the file, refer to the naming rules of (FBCustomDataTools)-createFileName: */
@property (nonatomic, copy) NSString *fileName;

/** 文件大小（单位Byte）｜File size (unit Byte) */
@property (nonatomic, assign) NSInteger fileSize;

/** 创建文件名称的时间戳｜Timestamp when file name was created */
@property (nonatomic, assign) NSInteger createTimestamp;

// 当为 在线表盘、JS应用、音乐、视频、电子书、消息提示音、来电铃声、闹钟铃声 文件列表时，以下值，有效｜When it is an online watch face, JS application, music, video, e-book, message reminder tone, incoming call ringtone, alarm ringtone file list, the following values are valid
/** 唯一ID｜Unique ID */
@property (nonatomic, copy, nullable) NSString *uid;

// 当为 JS应用 文件列表时，以下值，有效｜When applying file lists for JS, the following values are valid
/** JS应用版本号（例如V0.01）｜JS application version number（For example, V0.01） */
@property (nonatomic, copy, nullable) NSString *jsAppVersion;

// 当为 音乐、视频、电子书、消息提示音、来电铃声、闹钟铃声、会议纪要 文件列表时，以下值，有效｜When it is a list of music, video, e-book, message alert tone, incoming call ringtone, alarm ringtone, meeting minutes file, the following values are valid
/** 名称｜Name */
@property (nonatomic, copy, nullable) NSString *name;

// 当为 会议纪要 文件列表时，以下值，有效｜When it is a meeting minutes file list, the following values are valid
/** 会议时长（单位秒）｜Meeting duration (in seconds) */
@property (nonatomic, assign) NSInteger mtgDuration;
@end
```

### Delete list file information

```objective-c
- (void)fbDeleteListFileInfoWithType:(FB_LISTFILEINFORTYPE)type withList:(NSArray <FBListFileInfoModel *> * _Nonnull)modelList withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `type`: List file types
- `modelList`: List file information

Refer to: [`FB_LISTFILEINFORTYPE`](#fb_listfileinfortype), [`FBListFileInfoModel`](#fblistfileinfomodel)

### Read file data (resumable)

Can be used to download files such as meeting minutes. Get the file name with `fbGetListFileInfoWithType:withBlock:`.

```objective-c
- (void)fbReadFileDataName:(NSString * _Nonnull)fileName resumeOffset:(NSInteger)resumeOffset withBlock:(FBGetResumeDownloadFileBlock _Nonnull)fbBlock;

typedef void (^FBGetResumeDownloadFileBlock)(FB_RET_CMD status, float progress, FBResumeDownloadFileModel * _Nullable responseObject, NSError * _Nullable error);
```

- `fileName`: File Name
- `resumeOffset`: Offset to resume from. 0 for the first request; the length of the data already received when resuming
- `responseObject`: File information

<a id="fbresumedownloadfilemodel"></a>

```objective-c
/** 文件信息｜File information */
@interface FBResumeDownloadFileModel : NSObject

/** 文件格式类型｜File format type */
@property (nonatomic, assign) FB_FILETYPE fileType;

/** 文件完整数据长度｜Full data length of the file */
@property (nonatomic, assign) NSInteger fileLength;

/** 文件数据内容 crc 校验值｜CRC check value of the file data */
@property (nonatomic, assign) NSInteger fileCrc;

/** 文件数据｜File data */
@property (nonatomic, strong) NSData *fileData;
@end
```

<a id="fb_filetype"></a>

```objective-c
/** 文件类型｜File Type */
typedef NS_ENUM (NSInteger, FB_FILETYPE) {
    FB_FILETYPE_OPUS,   //Opus
    FB_FILETYPE_MP3,    //MP3
};
```

### Modify the specified file name

```objective-c
- (void)fbSetFileDataName:(NSString * _Nonnull)fileName replaceName:(NSString * _Nonnull)replaceName withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `fileName`: File Name
- `replaceName`: The new name

### Get the currently used ringtone information

```objective-c
- (void)fbGetCurrentRingtoneInfoWithBlock:(FBGetRingtoneInfoBlock _Nonnull)fbBlock;

typedef void (^FBGetRingtoneInfoBlock)(FB_RET_CMD status, float progress, NSArray <FBRingtoneInfoModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Ringtone information

<a id="fbringtoneinfomodel"></a>

```objective-c
/** 铃声信息｜Ringtone information */
@interface FBRingtoneInfoModel : NSObject

/** 铃声类型｜Ringtone types */
@property (nonatomic, assign) FB_RINGTONETYPE ringtoneType;

/** 闹钟ID，当铃声类型为闹钟时必填｜Alarm ID, required when the ringtone type is alarm */
@property (nonatomic, assign) NSInteger uid;

/** 列表文件信息｜List file information */
@property (nonatomic, strong) FBListFileInfoModel *fileModel;
@end
```

See also: [`FBListFileInfoModel`](#fblistfileinfomodel)

<a id="fb_ringtonetype"></a>

```objective-c
/** 铃声类型｜Ringtone types */
typedef NS_ENUM (NSInteger, FB_RINGTONETYPE) {
    FB_RINGTONETYPE_MESSAGE   = 0,     //消息提示音｜Message alert tone
    FB_RINGTONETYPE_CALL      = 1,     //来电铃声｜Incoming call ringtone
    FB_RINGTONETYPE_ALARM     = 10,    //闹钟铃声｜Alarm ringtone
};
```

### Set the currently used ringtone information

```objective-c
- (void)fbSetCurrentRingtoneInfoWithList:(NSArray <FBRingtoneInfoModel *> * _Nonnull)modelList withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `modelList`: Ringtone information

Refer to: [`FBRingtoneInfoModel`](#fbringtoneinfomodel)

### Get offline voice information

```objective-c
- (void)fbGetOfflineVoiceInfoWithBlock:(FBGetOfflineVoiceInfoBlock _Nonnull)fbBlock;

typedef void (^FBGetOfflineVoiceInfoBlock)(FB_RET_CMD status, float progress, FBOfflineVoiceInfoModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Offline voice information

<a id="fbofflinevoiceinfomodel"></a>

```objective-c
/** 离线语音信息｜Offline voice information */
@interface FBOfflineVoiceInfoModel : NSObject

/** 开关状态｜Switch Status */
@property (nonatomic, assign) BOOL switchStatus;

/** 授权状态｜Authorization Status */
@property (nonatomic, assign) BOOL authStatus;

/** 语种｜Language */
@property (nonatomic, copy) NSString *language;

/** 版本号｜Version Number */
@property (nonatomic, copy) NSString *version;

/** 唤醒词｜Wake word */
@property (nonatomic, copy) NSString *wakeWord;
@end
```

### Set device authorization code

```objective-c
- (void)fbSetDeviceAuthCodeWithList:(NSArray <FBDeviceAuthCodeModel *> * _Nonnull)modelList withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `modelList`: Device authorization code

<a id="fbdeviceauthcodemodel"></a>

```objective-c
/** 设备授权码｜Device authorization code */
@interface FBDeviceAuthCodeModel : NSObject

/** 授权码类型｜Authorization code type */
@property (nonatomic, assign) FB_AUTHCODETYPE authCodeType;

/** 授权码｜Authorization Code */
@property (nonatomic, copy) NSString *authCode;
@end
```

<a id="fb_authcodetype"></a>

```objective-c
/** 授权码类型｜Authorization code type */
typedef NS_ENUM (NSInteger, FB_AUTHCODETYPE) {
    FB_AUTHCODETYPE_OFFLINEVOICE    = 1,     //离线语音授权码｜Offline voice authorization code
    FB_AUTHCODETYPE_GOMORE          = 2,     //GOMORE授权码｜GOMORE code
    // 更多... 待拓展｜More... To be expanded
};
```

### Open the payment QR code screen of the AiShan channel Agent on the watch

```objective-c
- (void)fbBringsPaymentQRCodeWithUserid:(NSString * _Nonnull)userid withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `userid`: User unique ID

### Get snore monitor information

```objective-c
- (void)fbGetSnoreWithBlock:(FBGetSnoreBlock _Nonnull)fbBlock;

typedef void (^FBGetSnoreBlock)(FB_RET_CMD status, float progress, FBSnoreModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Snore information

<a id="fbsnoremodel"></a>

```objective-c
/** 鼾宝信息｜Snore Information */
@interface FBSnoreModel : NSObject

/** 震动等级｜Vibration level */
@property (nonatomic, assign) FB_DEVICEVIBRATELEVEL vibrationLevel;

/** 白天开关状态，YES开 NO关｜Daytime switch status, YES on, NO off */
@property (nonatomic, assign) BOOL day;

/** 白天开始时间（绝对分钟数）｜Daylight start time (in absolute minutes) */
@property (nonatomic, assign) NSInteger dayStart;

/** 白天结束时间（绝对分钟数）｜Daylight end time (in absolute minutes) */
@property (nonatomic, assign) NSInteger dayEnd;

/** 晚上开关状态，YES开 NO关｜Switch status at night, YES on, NO off */
@property (nonatomic, assign) BOOL night;

/** 晚上开始时间（绝对分钟数）｜Evening start time (absolute minutes) */
@property (nonatomic, assign) NSInteger nightStart;

/** 晚上结束时间（绝对分钟数）｜End time of the evening (in absolute minutes) */
@property (nonatomic, assign) NSInteger nightEnd;
@end
```

See also: [`FB_DEVICEVIBRATELEVEL`](#fb_devicevibratelevel)

### Set snore monitor information

```objective-c
- (void)fbSetSnoreWithModel:(FBSnoreModel * _Nonnull)snoreModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `snoreModel`: Snore information

Refer to: [`FBSnoreModel`](#fbsnoremodel)

### Get snore monitor vibration records

```objective-c
- (void)fbGetSnoreRecordWithBlock:(FBGetSnoreRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetSnoreRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBSnoreRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Snore record information

<a id="fbsnorerecordmodel"></a>

```objective-c
/** 鼾宝记录信息｜Snore Record Information */
@interface FBSnoreRecordModel : NSObject

/** 震动时间（秒时间戳）｜Vibration time (seconds timestamp) */
@property (nonatomic, assign) NSInteger GMTtimeInterval;

/** 震动原因｜Causes of vibration */
@property (nonatomic, assign) NSInteger causes;

/** 血氧值（%）｜Blood oxygen value (%) */
@property (nonatomic, assign) NSInteger SpO2;

/** 佩戴状态｜Wearing Status */
@property (nonatomic, assign) BOOL wearingStatus;

/** 震动等级｜Vibration Level */
@property (nonatomic, assign) FB_DEVICEVIBRATELEVEL level;
@end
```

See also: [`FB_DEVICEVIBRATELEVEL`](#fb_devicevibratelevel)

### Get all NFC cards

```objective-c
- (void)fbGetAllNFCCardsWithBlock:(FBGetAllNFCCardsBlock _Nonnull)fbBlock;

typedef void (^FBGetAllNFCCardsBlock)(FB_RET_CMD status, float progress, NSArray <FBNFCCardModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: All NFC card information

<a id="fbnfccardmodel"></a>

```objective-c
/** NFC卡片信息｜NFC card information */
@interface FBNFCCardModel : NSObject

/** 卡片类型｜Card Type */
@property (nonatomic, assign) FB_NFCTYPE type;

/** UID */
@property (nonatomic, copy) NSString *uid;

/** ATQA */
@property (nonatomic, assign) NSInteger atqa;

/** SAK */
@property (nonatomic, assign) NSInteger sak;

/** 卡片名称(长度最大 20 字节)｜Card Name (Maximum length: 20 bytes) */
@property (nonatomic, copy) NSString *name;

/** 卡片背景图ID｜Card background image ID */
@property (nonatomic, assign) NSInteger bgImgId;

/** 卡片数据｜Card data */
@property (nonatomic, strong, nullable) NSData *data;
@end
```

<a id="fb_nfctype"></a>

```objective-c
/** NFC类型｜NFC Type */
typedef NS_ENUM (NSInteger, FB_NFCTYPE) {
    FB_NFCTYPE_ACCESSCARD,   //门禁卡｜Access card
    // 更多... 待拓展｜More... To be expanded
};
```

### Get the activated NFC card

```objective-c
- (void)fbGetNFCActivatedCardWithBlock:(FBGetNFCCardBlock _Nonnull)fbBlock;

typedef void (^FBGetNFCCardBlock)(FB_RET_CMD status, float progress, FBNFCCardModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Activated card information

Refer to: [`FBNFCCardModel`](#fbnfccardmodel)

### Create NFC clone card

```objective-c
- (void)fbCreateNFCCloneCard:(FBNFCCardModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`: Card information

Refer to: [`FBNFCCardModel`](#fbnfccardmodel)

### Set NFC clone card information

```objective-c
- (void)fbSetNFCCloneCard:(FBNFCCardModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`: Card information

Refer to: [`FBNFCCardModel`](#fbnfccardmodel)

### Activate NFC card

```objective-c
- (void)fbActivateNFCCard:(NSString * _Nonnull)uid withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `uid`: Card UID

### Modify NFC card

```objective-c
- (void)fbModifyNFCCard:(FBNFCCardModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`: Card information

Refer to: [`FBNFCCardModel`](#fbnfccardmodel)

### Create NFC Blank Card

```objective-c
- (void)fbCreateNFCBlankCard:(FBNFCCardModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`: Card information

Refer to: [`FBNFCCardModel`](#fbnfccardmodel)

### Disable current NFC card

```objective-c
- (void)fbDisableNFCCardWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Delete all NFC cards

```objective-c
- (void)fbDeleteAllNFCCardsWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Delete NFC card

```objective-c
- (void)fbDeleteNFCCard:(NSString * _Nonnull)uid withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `uid`: Card UID

### Read NFC card data

```objective-c
- (void)fbReadNFCCardRawData:(NSString * _Nonnull)uid withBlock:(FBGetNFCCardBlock _Nonnull)fbBlock;

typedef void (^FBGetNFCCardBlock)(FB_RET_CMD status, float progress, FBNFCCardModel * _Nullable responseObject, NSError * _Nullable error);
```

- `uid`: Card UID
- `responseObject`: NFC card information

Refer to: [`FBNFCCardModel`](#fbnfccardmodel)

### Set the watch to NFC card reader mode

```objective-c
- (void)fbSetNFCCardReaderModeWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### Read the basic NFC key data (to be cracked remotely)

```objective-c
- (void)fbReadNFCBasicKeyDataWithBlock:(FBReadNFCBasicDataBlock _Nonnull)fbBlock;

typedef void (^FBReadNFCBasicDataBlock)(FB_RET_CMD status, float progress, NSData * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: NFC key basic data

### Set the NFC key data (already cracked remotely)

```objective-c
- (void)fbSetNFCKeyData:(NSData * _Nonnull)keyData withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `keyData`: Key data

### Get blood pressure private mode

```objective-c
- (void)fbGetBloodPressurePrivateModeWithBlock:(FBGetBloodPressureBlock _Nonnull)fbBlock;

typedef void (^FBGetBloodPressureBlock)(FB_RET_CMD status, float progress, FBBloodPressureModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Blood pressure private mode information

<a id="fbbloodpressuremodel"></a>

```objective-c
/** 血压私人模式信息｜Blood pressure private mode information */
@interface FBBloodPressureModel : NSObject

/** 模式开关 NO:关闭 YES:打开｜Mode switch NO: Off YES: On */
@property (nonatomic, assign) BOOL enable;

/** 收缩压（高压，mmHg）｜Systolic blood pressure (high pressure, mmHg) */
@property (nonatomic, assign) NSInteger pb_max;

/** 舒张压（低压，mmHg）｜Diastolic blood pressure (low pressure, mmHg) */
@property (nonatomic, assign) NSInteger pb_min;
@end
```

### Set blood pressure private mode

```objective-c
- (void)fbSetBloodPressurePrivateMode:(FBBloodPressureModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`: Blood pressure private mode information

Refer to: [`FBBloodPressureModel`](#fbbloodpressuremodel)

### Get blood composition private mode

```objective-c
- (void)fbGetBloodCompositionPrivateModeWithBlock:(FBGetBloodCompositionBlock _Nonnull)fbBlock;

typedef void (^FBGetBloodCompositionBlock)(FB_RET_CMD status, float progress, FBBloodCompositionModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Blood component private mode information

<a id="fbbloodcompositionmodel"></a>

```objective-c
/** 血液成分私人模式信息｜Blood composition private mode information */
@interface FBBloodCompositionModel : NSObject

/** 模式开关 NO:关闭 YES:打开｜Mode switch NO: Off YES: On */
@property (nonatomic, assign) BOOL enable;

/** 尿酸（μmol/L）｜Uric acid (μmol/L) */
@property (nonatomic, assign) NSInteger uricAcid;

/** 总胆固醇（μmol/L）｜Total cholesterol (μmol/L) */
@property (nonatomic, assign) double totalCholesterol;

/** 甘油三酯（μmol/L）｜Triglycerides (μmol/L) */
@property (nonatomic, assign) double triglycerides;

/** 高密度脂蛋白（μmol/L）｜High-density lipoprotein (μmol/L) */
@property (nonatomic, assign) double HDL;

/** 低密度脂蛋白（μmol/L）｜Low-density lipoprotein (μmol/L) */
@property (nonatomic, assign) double LDL;
@end
```

### Set blood composition private mode

```objective-c
- (void)fbSetBloodCompositionPrivateMode:(FBBloodCompositionModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`: Blood composition private mode information

Refer to: [`FBBloodCompositionModel`](#fbbloodcompositionmodel)

### Get blood sugar private mode

```objective-c
- (void)fbGetBloodSugarPrivateModeWithBlock:(FBGetBloodSugarBlock _Nonnull)fbBlock;

typedef void (^FBGetBloodSugarBlock)(FB_RET_CMD status, float progress, FBBloodSugarModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`: Blood sugar private mode information

<a id="fbbloodsugarmodel"></a>

```objective-c
/** 血糖私人模式信息｜Blood sugar private mode information */
@interface FBBloodSugarModel : NSObject

/** 模式开关 NO:关闭 YES:打开｜Mode switch NO: Off YES: On */
@property (nonatomic, assign) BOOL enable;

/** 早餐前（绝对分钟）｜Before breakfast (Absolute minutes) */
@property (nonatomic, assign) NSInteger bb_minutes;

/** 早餐前血糖（mmol/L）｜Before breakfast blood sugar (mmol/L) */
@property (nonatomic, assign) double bb_bloodSugar;

/** 早餐后（绝对分钟））｜After breakfast (Absolute minutes) */
@property (nonatomic, assign) NSInteger ab_minutes;

/** 早餐后血糖（mmol/L）｜After breakfast blood sugar (mmol/L) */
@property (nonatomic, assign) double ab_bloodSugar;

/** 午餐前（绝对分钟）｜Before lunch (Absolute minutes) */
@property (nonatomic, assign) NSInteger bl_minutes;

/** 午餐前血糖（mmol/L）｜Before lunch blood sugar (mmol/L) */
@property (nonatomic, assign) double bl_bloodSugar;

/** 午餐后（绝对分钟）｜After lunch (Absolute minutes) */
@property (nonatomic, assign) NSInteger al_minutes;

/** 午餐后血糖（mmol/L）｜After lunch blood sugar (mmol/L) */
@property (nonatomic, assign) double al_bloodSugar;

/** 晚餐前（绝对分钟）｜Before dinner (Absolute minutes) */
@property (nonatomic, assign) NSInteger bd_minutes;

/** 晚餐前血糖（mmol/L）｜Before dinner blood sugar (mmol/L) */
@property (nonatomic, assign) double bd_bloodSugar;

/** 晚餐后UTC（绝对分钟）｜After dinner (Absolute minutes) */
@property (nonatomic, assign) NSInteger ad_minutes;

/** 晚餐后血糖（mmol/L）｜After dinner blood sugar (mmol/L) */
@property (nonatomic, assign) double ad_bloodSugar;
@end
```

### Set blood sugar private mode

```objective-c
- (void)fbSetBloodSugarPrivateMode:(FBBloodSugarModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`: Blood sugar private mode information

Refer to: [`FBBloodSugarModel`](#fbbloodsugarmodel)

> The following APIs are for internal use. Use [`FBBluetoothOTA`](#ota-tool-apifbbluetoothota) with the corresponding OTA type instead: `fbSynchronizeTheCustomDialData:otaType:withBlock:`, `fbSynchronousOnlineDialData:otaType:withBlock:`, `fbPushCustomMotionCategoryData:withBlock:`, `fbPushCustomMultipleMotionCategoryData:withOTAType:withBlock:`, `fbSynchronizeAGPSEphemerisData:withBlock:`, `fbSynchronousSubpackageCompressData:withOtaType:withBlock:`.

## Streaming data API（FBAtCommand）

### Receive the real-time data stream

After the data stream is turned on with `fbUpDataStreamData:withBlock:`, the device returns updated data through this callback at the configured interval.

```objective-c
- (void)fbStreamDataHandlerWithBlock:(FBStreamDataHandlerBlock _Nonnull)fbBlock;

typedef void (^FBStreamDataHandlerBlock)(FBStreamDataModel * responseObject);
```

- `responseObject`: Real-time data stream information

<a id="fbstreamdatamodel"></a>

```objective-c
/** 流数据-健康｜Streaming Data - Health */
@interface FBStreamDataModel : NSObject

/** 流帧计数，自动递增，0-255，溢出后清零｜Stream frame count, auto increment, 0-255, clear after overflow */
@property (nonatomic, assign) NSInteger streamCount;

/** 当前心率（次/分钟）｜Current heart rate (times / minute) */
@property (nonatomic, assign) NSInteger currentHeartRate;

/** 当前心率等级｜Current heart rate level */
@property (nonatomic, assign) FB_CURRENTHEARTRANGE HeartRateRange;

/** 当前累计步数｜Current cumulative steps */
@property (nonatomic, assign) NSInteger currentStepCount;

/** 当前累计距离（米）｜Current cumulative distance (m) */
@property (nonatomic, assign) NSInteger currentDistance;

/** 当前累计消耗卡路里（千卡）｜Current cumulative calories consumed (kcal) */
@property (nonatomic, assign) NSInteger currentCalories;
@end
```

See also: [`FB_CURRENTHEARTRANGE`](#fb_currentheartrange)

### Receive the real-time game data stream

After a game is started with `fbSetGameStart:withGameId:withBlock:`, the device returns real-time game data through this callback.

```objective-c
- (void)fbGameStreamDataHandlerWithBlock:(FBGameStreamDataHandlerBlock _Nonnull)fbBlock;

typedef void (^FBGameStreamDataHandlerBlock)(FBGameStreamDataModel * responseObject);
```

- `responseObject`: Real-time game data stream information

<a id="fbgamestreamdatamodel"></a>

```objective-c
/** 流数据-游戏｜Streaming Data - Game */
@interface FBGameStreamDataModel : NSObject

/** 流帧计数，自动递增，0-255，溢出后清零｜Stream frame count, auto increment, 0-255, clear after overflow */
@property (nonatomic, assign) NSInteger streamCount;

/** 游戏厂家｜Game Manufacturer */
@property (nonatomic, assign) FB_GAMEMANUFACTURER gameManufacturer;

/** 传感器类型｜Sensor Type */
@property (nonatomic, assign) FB_SENSORTYPE sensorType;

/** 算法版本号，例如20表示 2.0 版本｜Algorithm version number, for example 20 means version 2.0 */
@property (nonatomic, assign) NSInteger version;

/** 传感器游戏数据｜Sensor game data */
@property (nonatomic, strong) FBGameDataModel *gameData;
@end
```

<a id="fb_gamemanufacturer"></a>

```objective-c
/** 游戏厂家｜Game Manufacturer */
typedef NS_ENUM (NSInteger, FB_GAMEMANUFACTURER) {
    FB_GAMEMANUFACTURER_SMH5,   //十米葫芦｜SMH5
};
```

<a id="fb_sensortype"></a>

```objective-c
/** 传感器类型｜Sensor Type */
typedef NS_ENUM (NSInteger, FB_SENSORTYPE) {
    FB_SENSORTYPE_THREE_AXIS,   //三轴｜Three-axis
    FB_SENSORTYPE_SIX_AXIS,     //六轴｜Six-axis
};
```

<a id="fbgamedatamodel"></a>

```objective-c
@interface FBGameDataModel : NSObject
/// X轴实时转向｜Real-time steering on the X axis
@property (nonatomic, assign) int x;
/// Y轴实时俯仰｜Real-time pitch on the Y axis
@property (nonatomic, assign) int y;
/// 实时速度｜Real-time speed
@property (nonatomic, assign) int speed;
/// X轴瞬间转向｜Instantaneous steering on the X axis
@property (nonatomic, assign) int xThrow;
/// Y轴瞬间俯仰｜Instantaneous pitch on the Y axis
@property (nonatomic, assign) int yThrow;
/// 投掷计数｜Throw count
@property (nonatomic, assign) int countThrow;
/// X轴加速度｜X-axis acceleration
@property (nonatomic, assign) int xGravity;
/// Y轴加速度｜Y-axis acceleration
@property (nonatomic, assign) int yGravity;
/// Z轴加速度｜Z-axis acceleration
@property (nonatomic, assign) int zGravity;
@end
```

## OTA tool API（FBBluetoothOTA）

Use it through `FBBluetoothOTA.sharedInstance`. ⚠️ To avoid bricking the device, first confirm that the project supports the OTA type.

### Properties

| Property | Type | Description |
| :--- | :--- | :--- |
| `sendTimerOut` | `uint8_t` | OTA upgrade response timeout (in seconds), at least 30, default 30, some OTAs may restart the device several times and need a larger value |
| `isCheckPower` | `BOOL` | Whether to check the battery before an OTA upgrade. The battery should be at least 30%. Default YES |
| `hasReorderedFiles` | `BOOL` | Indicates whether to reorder the upgrade files, YES to reorder, NO to use the original vendor order. Default YES |

### Start OTA data synchronization with the given OTAType

```objective-c
- (void)fbStartCheckingOTAWithBinFileData:(NSData * _Nonnull)binFile withOTAType:(FB_OTANOTIFICATION)OTAType withBlock:(FBSetOtaUpgradeManagerBlock _Nonnull)fbBlock;

typedef void (^FBSetOtaUpgradeManagerBlock)(FB_RET_CMD status, FBProgressModel * _Nullable progress, FBOTADoneModel * _Nullable responseObject, NSError * _Nullable error);
```

- `binFile`: Bin file
- `OTAType`: OTA type
- `responseObject`: OTA completion information

<a id="fb_otanotification"></a>

```objective-c
/** OTA类型通知｜OTA type notification */
typedef NS_ENUM (NSInteger, FB_OTANOTIFICATION) {
    FB_OTANotification_Firmware                 = 0,    //升级固件｜Update Firmware
    FB_OTANotification_ClockDial                = 1,    //升级默认动态表盘｜Upgrade default dynamic dial
    FB_OTANotification_SmallFont                = 2,    //升级小字库｜Upgrade small font
    FB_OTANotification_BigFont                  = 3,    //升级大字库｜Upgrade big font
    FB_OTANotification_UIPictureResources       = 4,    //升级UI图片资源｜Upgrade UI image resources
    FB_OTANotification_2_3_4AtTheSameTime       = 5,    //同时升级2,3,4｜Upgrade 2, 3, 4 at the same time
    FB_OTANotification_Motion                   = 6,    //推送运动模式｜Push motion mode
    FB_OTANotification_UI                       = 7,    //增量升级UI图片｜Incrementally upgrade UI images
    FB_OTANotification_Multi_Dial               = 8,    //多表盘压缩数据包｜Multi-dial compressed data package
    FB_OTANotification_Multi_Sport              = 9,    //多运动类型压缩数据包｜Multi-sport type compressed data package
    FB_OTANotification_DynamicClockDial_0       = 10,   //升级动态表盘，索引0｜Upgrade dynamic dial, index 0
    FB_OTANotification_DynamicClockDial_1       = 11,   //升级动态表盘，索引1｜Upgrade dynamic dial, index 1
    FB_OTANotification_CustomClockDial          = 20,   //升级自定义表盘｜Upgrade custom dial
    FB_OTANotification_CustomClockDial_AI       = 21,   //升级AI表盘｜Upgrade custom dial
    FB_OTANotification_AGPS_Ephemeris           = 30,   //推送AGPS星历数据包｜Push AGPS ephemeris data package
    FB_OTANotification_AGPS_Ephemeris_Finish    = 31,   //推送AGPS星历数据包完毕｜Pushing AGPS ephemeris data package completed
    FB_OTANotification_JS_App                   = 32,   //推送JS应用｜Push JS application
    FB_OTANotification_Read_Logs                = 34,   //读取设备端日志文件｜Read device log files
    FB_OTANotification_Read_Logs_Finish         = 35,   //设备端日志文件读取完毕｜The device log file has been read.
    FB_OTANotification_eBooks                   = 38,   //推送电子书｜Push eBooks
    FB_OTANotification_Video                    = 39,   //推送视频｜Push Video
    FB_OTANotification_Music                    = 40,   //推送音乐｜Push Music
    FB_OTANotification_Ring_Message             = 41,   //推送消息提示音｜Push message notification tone
    FB_OTANotification_Ring_Call                = 42,   //推送来电铃声｜Push incoming call ringtone
    FB_OTANotification_Ring_Alarm               = 43,   //推送闹钟铃声｜Push alarm ringtone
    FB_OTANotification_OfflineVoice_Package     = 47,   //推送离线语音包｜Push offline voice package
    FB_OTANotification_Download_Meeting         = 49,   //下载会议纪要文件｜Download meeting minutes
    FB_OTANotification_Album_Image              = 51,   //推送相册图片文件｜Push album image files
    FB_OTANotification_Avatar_Image             = 53,   //推送用户头像文件｜Push user avatar file
    FB_OTANotification_WeChatAvatar_Image       = 59,   //推送微信用户头像文件｜Push WeChat user avatar files
    FB_OTANotification_WeChat_Voice             = 61,   //推送微信语音文件｜Push WeChat voice files
    FB_OTANotification_Multi_Dial_Built_in      = 200,  //厂线推送内置表盘压缩数据包｜The factory line pushes the built-in dial compressed data package
    FB_OTANotification_Multi_Sport_Built_in     = 201,  //厂线推送内置多运动类型压缩数据包｜The factory line pushes the built-in multi-sport type compressed data package
    FB_OTANotification_ERROR_Space              = 251,  //空间不足禁止推送文件｜Insufficient space to push files
    FB_OTANotification_ERROR_Adapter            = 252,  //适配号错误禁止升级｜Upgrade is prohibited due to adapter number error
    FB_OTANotification_ERROR_Busy_Sport         = 253,  //设备处于运动中，请结束运动后重试｜The device is in motion, please end the motion and try again
    FB_OTANotification_ERROR_Busy               = 254,  //设备处于禁止OTA状态，稍后再试｜The device is in OTA prohibited state, please try again later
    FB_OTANotification_Cancel                   = 255,  //放弃当前升级｜Discard current upgrade
};
```

<a id="fbprogressmodel"></a>

```objective-c
/** FB蓝牙OTA进度模型 | FB Bluetooth OTA progress model */
@interface FBProgressModel : NSObject

/** 当前正在执行第N个文件｜The Nth file is currently being executed */
@property (nonatomic, assign) NSInteger currentPackage;

/** 当前总文件数｜Current total number of files */
@property (nonatomic, assign) NSInteger totalPackage;

/** 当前第N个文件的进度 0～100｜The progress of the current Nth file 0～100 */
@property (nonatomic, assign) NSInteger currentPackageProgress;

/** 当前总进度 0～100｜Current total progress 0～100 */
@property (nonatomic, assign) NSInteger totalPackageProgress;
@end
```

<a id="fbotadonemodel"></a>

```objective-c
/** OTA完成信息｜OTA completion information */
@interface FBOTADoneModel : NSObject

/** ota类型｜OTA type */
@property (nonatomic, assign) FB_OTANOTIFICATION type;

/** bin二进制文件｜Bin binary */
@property (nonatomic, retain) NSData *binFile;

/** ota升级总时长（单位秒）｜Total OTA upgrade time (in seconds) */
@property (nonatomic, assign) NSInteger totalInterval;

/** 平均速率（单位KB/s）｜Average velocity (in KB / s) */
@property (nonatomic) float velocity;
@end
```

The bin file data must meet one of the following conditions:

1. A single-bin file in MP format generated by Realtek Tool
2. A package file containing multiple bins generated by Realtek Pack Tool (Windows)
3. A plain bin file from older versions (not recommended)
4. A custom dial bin file generated with `fbGenerateCustomDialBinFileDataWithDialModel:` or `fbGenerateMultiProjectCustomDialBinFileDataWithDialsModel:`
5. A compressed bin file of multiple motion types generated with `fbGenerateCustomMultipleMotionBinFileDataWithItems:isBuilt_in:`
6. If `FBAllConfigObject.firmwareConfig.chipManufacturer == FB_CHIPMANUFACTURERTYPE_HISI` (HiSilicon chip), every type of bin file must first have the file information added with `createFileName:withFileData:withOTAType:`

## Data processing tool API（FBCustomDataTools）

Call methods starting with `-` through `FBCustomDataTools.sharedInstance`, and methods starting with `+` directly on the class.

### Generate custom dial bin file data

```objective-c
- (FBCustomDialResult *)fbGenerateCustomDialBinFileDataWithDialModel:(FBCustomDialModel * _Nonnull)dialModel;
```

- `dialModel`: Custom dial parameter model

<a id="fbcustomdialresult"></a>

```objective-c
/** 自定义表盘｜Custom Dial */
@interface FBCustomDialResult : NSObject

/** 原始大小（字节）｜Original size (bytes) */
@property (nonatomic, assign) NSUInteger originalSize;

/** 表盘bin文件｜Dial bin file */
@property (nonatomic, strong) NSData *dialData;
@end
```

<a id="fbcustomdialmodel"></a>

```objective-c
/** 自定义表盘参数｜Custom dial parameters */
@interface FBCustomDialModel : NSObject

/** 表盘背景图片｜Background picture of dial */
@property (nonatomic, retain) UIImage *dialBackgroundImage;

/** 表盘背景视频 (仅部分手表支持 @link +fbHandleVideoDialWithPath)｜Watch face background video (supported only by some watches @link +fbHandleVideoDialWithPath) */
@property (nonatomic, copy) NSString *dialVideoPath;

/** 表盘预览图片（长按手表切换表盘时显示的预览图）｜Dial preview image (the preview image displayed when long press watch to switch dial) */
@property (nonatomic, retain) UIImage *dialPreviewImage;

/** 表盘时间内容显示位置｜Time content display position of dial */
@property (nonatomic, assign) FB_CUSTOMDIALTIMEPOSITION dialDisplayPosition;

/** 表盘字体颜色｜Dial font color */
@property (nonatomic, retain) UIColor *dialFontColor;
@end
```

<a id="fb_customdialtimeposition"></a>

```objective-c
/** 自定义表盘时间显示位置｜Custom dial time display position */
typedef NS_ENUM (NSInteger, FB_CUSTOMDIALTIMEPOSITION) {
    FB_DialTimePositionStyleTop    = 0,  //上｜Top
    FB_DialTimePositionStyleBottom = 1,  //下｜Bottom
    FB_DialTimePositionStyleLeft   = 2,  //左｜Left
    FB_DialTimePositionStyleRight  = 3,  //右｜Right
    FB_DialTimePositionStyleMiddle = 4,  //中｜Middle
};
```

### Transcode a video, create a GIF and extract the first frame

Depends on FFmpeg in the HS module. For a video dial, set the returned `finalVideoPath` to `FBCustomDialModel.dialVideoPath`.

```objective-c
+ (void)fbHandleVideoDialWithPath:(NSString * _Nonnull)videoPath
                      contentMode:(FB_VIDEOCONTENTMODE)contentMode
                        scaleRect:(CGRect)scaleRect
                        timeRange:(NSRange)timeRange
                       clearAudio:(BOOL)clearAudio
                         callback:(void(^)(FBCustomDialVideoModel * _Nullable videoModel, NSError * _Nullable error))callback;
```

- `videoPath`: The video path to be processed
- `contentMode`: Content mode
- `scaleRect`: Crop rectangle range. Only valid in `FB_VIDEOCONTENTMODE_SCALETORECT` mode. For other modes, set CGRectZero.
- `timeRange`: Crop time range, location: starting second, length: duration; if not cropped, all values can be set to 0
- `clearAudio`: Whether to remove audio from the video (if the video is used to make a watch face, it should be set to YES)
- `callback`: Result callback

<a id="fb_videocontentmode"></a>

```objective-c
/** 视频内容模式｜Video content mode */
typedef NS_ENUM (NSInteger, FB_VIDEOCONTENTMODE) {
    FB_VIDEOCONTENTMODE_SCALETOFILL,      //类似UIViewContentModeScaleToFill｜Similar to UIViewContentModeScaleToFill
    FB_VIDEOCONTENTMODE_SCALEASPECTFILL,  //类似UIViewContentModeScaleAspectFill｜Similar to UIViewContentModeScaleAspectFill
    FB_VIDEOCONTENTMODE_SCALETORECT,      //指向裁剪矩形范围，如果RECT宽高比不同于设备，则最终会类似SCALETOFILL效果｜Points to the cropping rectangle. If the RECT aspect ratio is different from the device, the final effect will be similar to SCALETOFILL
};
```

<a id="fbcustomdialvideomodel"></a>

```objective-c
/**
 自定义视频表盘参数｜Customize video dial parameters
 @note 下面返回的路径文件在每次新的周期中都会被清除，如果需要长期保存，请单独保存。｜The path files returned below will be cleared in each new cycle. If you need to save them for a long time, please save them separately.
*/
@interface FBCustomDialVideoModel : NSObject

/** 最终的视频文件路径｜Final video file path */
@property (nonatomic, copy) NSString *finalVideoPath;

/** 最终的GIF文件路径｜Final GIF file path */
@property (nonatomic, copy) NSString *finalGifPath;

/** 视频封面图片路径｜Video cover image path */
@property (nonatomic, copy) NSString *coverImagePath;
@end
```

### Convert PCM audio to MP3

Depends on FFmpeg in the HS module.

```objective-c
+ (void)fbHandleAudioPCMToMP3:(NSData *)pcmData
                   sampleRate:(int)sampleRate
                     channels:(int)channels
                     callback:(void(^)(NSData * _Nullable mp3Data, double duration, NSError * _Nullable error))callback;
```

- `pcmData`: PCM data, 16-bit depth
- `sampleRate`: PCM sampling rate
- `channels`: PCM channel number, 1 means mono, 2 means stereo
- `callback`: Callback, duration in seconds

### Re-encode a TXT e-book as UTF-8

```objective-c
+ (void)fbHandleEBookUTF8EncodingWithFilePath:(NSString * _Nonnull)eBookFilePath
                                 callback:(void(^)(NSData * _Nullable eBookData, NSError * _Nullable error))callback;
```

- `eBookFilePath`: The path of the e-book TXT file to be processed
- `callback`: Result callback. `eBookData` is the UTF-8 encoded data

### Check whether a multi-item custom dial has enough space

The dial has limited memory, so custom content cannot exceed 16 controls, and different styles use different numbers of controls. Check that there is enough space before adding custom content.

Returns: YES overflow, NO normal

```objective-c
+ (BOOL)checkForOverflow:(NSArray <FBCustomDialItem *> *)items;
```

- `items`: Customized options

<a id="fbcustomdialitem"></a>

```objective-c
/** 项目参数｜Project Parameters */
@interface FBCustomDialItem : NSObject

/** 类型｜Type */
@property (nonatomic, assign) FB_CUSTOMDIALITEMS type;

/** 字体颜色，默认白色（RGB 255, 255, 255）｜Font color, default white (RGB 255, 255, 255) */
@property (nonatomic, retain) UIColor *fontColor;

/** 索引｜Index */
@property (nonatomic, assign) NSInteger index;

/** 中心点坐标｜Center Point */
@property (nonatomic, assign) CGPoint center;
@end
```

<a id="fb_customdialitems"></a>

```objective-c
/** 自定义表盘项目｜Custom dial items */
typedef NS_ENUM (NSInteger, FB_CUSTOMDIALITEMS) {
    FB_CustomDialItems_None,            //无｜None
    FB_CustomDialItems_Pointer,         //指针｜Pointer
    FB_CustomDialItems_Time_Style,      //时间样式｜Time Style
    /* 时间样式｜Time Style
       Style 1          Style 2         Style 3         Style 4         Style 5
       0 9 : 3 8        0 9 : 3 8       0 9 : 3 8       0 9 : 3 8       0 9 : 3 8
        FRI 06          FRI 06/02       2023/06/02      AM FRI 06       02/06/2023
     */
    FB_CustomDialItems_Battery,         //电池电量｜Battery
    /* 电池电量｜Battery
       Style 0          Style 1         Style 2         Style 3
       🔋               80%🔋           ⚡️             ⚡️80%
       80%                              80%
     */
    FB_CustomDialItems_BLE,             //BLE蓝牙｜BLE Bluetooth
    FB_CustomDialItems_BT,              //BT蓝牙｜BT Bluetooth
    FB_CustomDialItems_Step,            //步数｜Step
    FB_CustomDialItems_Calorie,         //卡路里｜Calorie
    FB_CustomDialItems_Distance,        //距离｜Distance
    FB_CustomDialItems_HeartRate,       //心率｜HeartRate
    FB_CustomDialItems_BloodOxygen,     //血氧｜BloodOxygen
    FB_CustomDialItems_BloodPressure,   //血压｜BloodPressure
    FB_CustomDialItems_Stress,          //精神压力｜Stress
};
```

### Number of controls in a single item

Returns: Number of controls

```objective-c
+ (int)numberOfControlsInSingleItem:(FBCustomDialItem *)item;
```

- `item`: Customized options

Refer to: [`FBCustomDialItem`](#fbcustomdialitem)

### Number of controls in all items

Returns: Number of controls

```objective-c
+ (int)numberOfControlsInAllItems:(NSArray <FBCustomDialItem *> *)items;
```

- `items`: Customized options

Refer to: [`FBCustomDialItem`](#fbcustomdialitem)

### Generate multi-item custom dial bin file data

```objective-c
- (NSData *)fbGenerateMultiProjectCustomDialBinFileDataWithDialsModel:(FBMultipleCustomDialsModel * _Nonnull)dialsModel;
```

- `dialsModel`: Custom dial parameter model

<a id="fbmultiplecustomdialsmodel"></a>

```objective-c
/** 多项目自定义表盘参数｜Multi-item custom dial parameters */
@interface FBMultipleCustomDialsModel : NSObject

/** 基础资源bin文件｜Basic resource bin file */
@property (nonatomic, retain) NSData *packet_bin;

/** 基础资源json文件｜Basic resource json file */
@property (nonatomic, retain) NSDictionary *info_png;

/** 表盘背景图片｜Background picture of dial */
@property (nonatomic, retain) UIImage *dialBackgroundImage;

/** 表盘预览图片（长按手表切换表盘时显示的预览图）｜Dial preview image (the preview image displayed when long press watch to switch dial) */
@property (nonatomic, retain) UIImage *dialPreviewImage;

/** 自定义表盘的项目｜Customized dial items */
@property (nonatomic, retain) NSArray <FBCustomDialItem *> *items;
@end
```

See also: [`FBCustomDialItem`](#fbcustomdialitem)

### Compress and merge the bin files of multiple motion types into one

The number of items cannot exceed `FBAllConfigObject.firmwareConfig.supportMultipleSportsCount`, the number supported by the device

Use `FBAllConfigObject.firmwareConfig.supportMultipleSports` to determine whether the files need to be compressed and merged before starting the OTA

```objective-c
- (NSData *)fbGenerateCustomMultipleMotionBinFileDataWithItems:(NSArray <NSData *> * _Nonnull)items isBuilt_in:(FB_OTANOTIFICATION)isBuilt_in;
```

- `items`: Custom motion type bin file array
- `isBuilt_in`: OTA type. `FB_OTANotification_Multi_Sport`: push custom sports. `FB_OTANotification_Multi_Sport_Built_in`: push built-in sports on the factory line. Other values are not accepted

Refer to: [`FB_OTANOTIFICATION`](#fb_otanotification)

### Generate AGPS ephemeris bin file data (merge multiple ephemeris bin files into one)

```objective-c
- (NSData *)fbGenerateAGPSEphemerisBinFileDataWithModel:(FBAGPSEphemerisModel* _Nonnull)ephemerisModel;
```

- `ephemerisModel`: AGPS ephemeris bin file parameter model

<a id="fbagpsephemerismodel"></a>

```objective-c
/** AGPS星历数据信息｜AGPS ephemeris data information */
@interface FBAGPSEphemerisModel : NSObject

/** GPS+Glonass数据｜GPS+Glonass data */
@property (nonatomic, strong) NSData *GPS_Glonass;

/** 北斗系统数据｜Beidou system data */
@property (nonatomic, strong) NSData *Beidou;

/** 伽利略系统数据｜Galileo system data */
@property (nonatomic, strong) NSData *Galileo;
@end
```

### Add file information to an OTA file (HiSilicon chips only)

```objective-c
+ (NSData *)createFileName:(NSString * _Nonnull)fileName withFileData:(NSData * _Nonnull)fileData withOTAType:(FB_OTANOTIFICATION)OTAType;
```

- `fileName`: Full file name, including the extension
- `fileData`: Raw file data
- `OTAType`: OTA type

Refer to: [`FB_OTANOTIFICATION`](#fb_otanotification)

⚠️ `fileName` must strictly follow the naming rules below. In `L******`, `******` is the file size, and `xxxxxxxxxx` is the timestamp:

| OTA type | File name | Description |
| :--- | :--- | :--- |
| `FB_OTANotification_Firmware` | `update.fwpkg` | Fixed naming |
| `FB_OTANotification_ClockDial` | `Dial_online_L******_xxxxxxxxxx_AAAA.bin` | `AAAA` is the unique ID |
| `FB_OTANotification_CustomClockDial` | `Dial_photo_L******_xxxxxxxxxx.bin` |  |
| `FB_OTANotification_AGPS_Ephemeris` | - | No need to rename, just use the name of the original file |
| `FB_OTANotification_JS_App` | `JS_AAAA_BBBB_L******_xxxxxxxxxx.bin` | `AAAA` is the unique ID of the application, `BBBB` is the version number |
| `FB_OTANotification_eBooks` | `EBooks_L******_xxxxxxxxxx_AAAA_BBBB.txt` | `AAAA` is the unique ID, `BBBB` is the display name |
| `FB_OTANotification_Video` | `Video_L******_xxxxxxxxxx_AAAA_BBBB.mp4` | `AAAA` is the unique ID, `BBBB` is the display name |
| `FB_OTANotification_Music` | `Music_L******_xxxxxxxxxx_AAAA_BBBB.mp3` | `AAAA` is the unique ID, `BBBB` is the display name |
| `FB_OTANotification_Ring_Message` | `MessSound_L******_xxxxxxxxxx_AAAA_BBBB.mp3` | `AAAA` is the unique ID, `BBBB` is the display name |
| `FB_OTANotification_Ring_Call` | `CallSound_L******_xxxxxxxxxx_AAAA_BBBB.mp3` | `AAAA` is the unique ID, `BBBB` is the display name |
| `FB_OTANotification_Ring_Alarm` | `ClockSound_L******_xxxxxxxxxx_AAAA_BBBB.mp3` | `AAAA` is the unique ID, `BBBB` is the display name |
| `FB_OTANotification_OfflineVoice_Package` | - | No need to rename, just use the name of the original file |
| `FB_OTANotification_Album_Image` | `Photo_L******_xxxxxxxxxx.bin` |  |
| `FB_OTANotification_Avatar_Image` | `Avatar_L******_xxxxxxxxxx.bin` |  |
| `FB_OTANotification_WeChatAvatar_Image` | `Wechat_L******_wechat_avatar.bin` |  |
| `FB_OTANotification_WeChat_Voice` | `WeChatVoice_L******_AAAA_xxxxxxxxxx.mp3` | `AAAA` is the message sequence number, `xxxxxxxxxx` is the message timestamp |

### Process an image

```objective-c
+ (NSData *)processingImage:(UIImage * _Nonnull)image ratio:(float)ratio;
```

- `image`: Image to process
- `ratio`: Processing ratio. 1 uses the watch resolution

### NFC cracking

Depends on `slm_remote_iOS.framework` in the HS module. The input comes from `fbReadNFCBasicKeyDataWithBlock:`; send the result to the watch with `fbSetNFCKeyData:withBlock:`.

```objective-c
+ (void)nfcCrackingInputData:(NSData *)inputData callback:(void(^)(NSData *outputData))callback;
```

- `inputData`: Data to be cracked
- `callback`: Result callback. `outputData` is the cracked data

## Payment card API（FBPayCommand）

Payment cards require the `Fission_Sdk_iOS/Pay` module. Use it through `FBPayCommand.sharedInstance`. The APIs are listed in calling order. Before calling them, confirm that `FBAllConfigObject.firmwareConfig.supportInfineonWalletPayment` is YES.

### Before you start

1. Add `config.plist` from Infineon to the app target. URLs, OEM, group and model are read from it.
2. Infineon requires the app to integrate Firebase (FirebaseCore and FirebaseMessaging). The app installs Firebase itself, with CocoaPods or the officially recommended Swift Package Manager. The app must:
   - Install Firebase. With CocoaPods, add `Firebase/Core` and `Firebase/Messaging`. With Swift Package Manager, add `https://github.com/firebase/firebase-ios-sdk` and select `FirebaseCore` and `FirebaseMessaging`.
   - Add `GoogleService-Info.plist` to the app target. Its `BUNDLE_ID` must match the app. Get the file from the Firebase console or the Infineon PORTAL team.
   - Upload the APNs key in the Firebase console. Enable `Push Notifications`, and `Remote notifications` under `Background Modes`.
   - At launch call `[FIRApp configure]` and `registerForRemoteNotifications`, then set the device token on `[FIRMessaging messaging].APNSToken`.
   - Get the FCM token with `[[FIRMessaging messaging] tokenWithCompletion:]` and pass it when signing in.
   - After signing in, subscribe to the topics from `fbPayPushTopics` with `[[FIRMessaging messaging] subscribeToTopic:]`. Without them, device detach and forced sign-out notifications may not arrive.
   - Forward received notifications unchanged to `fbPayForwardRemoteNotificationToSecora:completion:`. Card provisioning, transaction history, card deletion or device detach from the cloud, and forced sign-out all use them.
3. Infineon requires App Attest. Enable `App Attest` for the matching App ID in Apple Developer, add the `App Attest` capability in Xcode `Signing & Capabilities`, and set `App Attest Environment` to `production` in the matching `xxx.entitlements`.

![App ID App Attest](Resources/009.png)

![Xcode App Attest](Resources/010.png)

```xml
<key>com.apple.developer.devicecheck.appattest-environment</key>
<string>production</string>
```

4. Register a URL scheme in `CFBundleURLTypes` in `Info.plist` so that the app can be reopened after bank verification. If there are several, the SDK uses the first one.
5. Before calling the payment APIs, confirm that `FBAllConfigObject.firmwareConfig.supportInfineonWalletPayment` is YES.

**Code example, set up Firebase and the system callbacks in AppDelegate:**

```objective-c
#import <FirebaseCore/FirebaseCore.h>
#import <FirebaseMessaging/FirebaseMessaging.h>
#import <Fission_Sdk_iOS/Fission_Sdk_iOS.h>

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    [FIRApp configure];
    [application registerForRemoteNotifications];
    return YES;
}

- (void)application:(UIApplication *)application didRegisterForRemoteNotificationsWithDeviceToken:(NSData *)deviceToken {
    [FIRMessaging messaging].APNSToken = deviceToken;
}

// 转发推送｜Forward notifications
- (void)application:(UIApplication *)application didReceiveRemoteNotification:(NSDictionary *)userInfo fetchCompletionHandler:(void (^)(UIBackgroundFetchResult))completionHandler {
    [FBPayCommand fbPayForwardRemoteNotificationToSecora:userInfo completion:^(BOOL handled) {
        completionHandler(handled ? UIBackgroundFetchResultNewData : UIBackgroundFetchResultNoData);
    }];
}

// 银行验证后回到 App。使用 SceneDelegate 时，在 scene:openURLContexts: 中调用｜Return to the app after bank verification. With a SceneDelegate, call it in scene:openURLContexts:
- (BOOL)application:(UIApplication *)app openURL:(NSURL *)url options:(NSDictionary<UIApplicationOpenURLOptionsKey, id> *)options {
    return [FBPayCommand fbPayHandleIssuerCallbackURL:url];
}
```

### Calling order

1. **Observers and system callbacks**: register the observers early after launch, and connect the notification and URL callbacks.
2. **Sign in**: when `fbPayHasWalletSession` is NO, `fbPayPrepareLoginWithBlock:` → the app shows Apple, Google or Cognito sign-in → get the FCM token → `fbPayLoginWithIdToken:fcmToken:email:block:` → subscribe to the topics from `fbPayPushTopics`.
3. **Card list**: call `fbPayRefreshCardsWithBlock:` once signed in and connected to the watch, and again after every reconnection.
4. **Payment PIN**: must be set before adding a card.
5. **Add a card**: call 5.1 → 5.7 in order. 5.5 and 5.6 are needed only when verification is required. Call `fbPayStopAddCardCancelled:block:` to end early.
6. **Manage cards**: sync changes, delete, clear.
7. **Factory-reset script**: after signing in and connecting the watch, call `fbPayPushFactoryResetScriptWithBlock:` to store the secure-element factory-reset script on the watch. The script is only stored; the watch runs it locally during factory reset.
8. **Unlink and sign out**: to unlink, call `fbPayUnlinkDeviceWithBlock:` before `fbPayLogoutWithBlock:`. Unsubscribe from the topics after signing out. Disconnecting Bluetooth does not unlink the watch.

```mermaid
flowchart TD
    A[5.1 Start] --> B[5.2 Card entry]
    B --> C[5.3 Check eligibility and get the terms]
    C --> D[5.4 Provision after the terms are accepted]
    D --> E{Verification needed?}
    E -- Yes --> F[5.5 Choose a verification method]
    F --> G[5.6 Resume provisioning after verification]
    G --> H[5.7 Finish]
    E -- No --> H
```

**Code example, start adding a card and handle common errors:**

```objective-c
[FBPayCommand.sharedInstance fbPayBeginAddCardWithBlock:^(NSError * _Nullable error) {
    if (!error) {
        // 打开录卡界面 5.2｜Show the card entry screen, 5.2
    }
    else if (error.code == FBPayPasscodeRequiredCode) {
        // 先用 fbPayNotifyPin:block: 设置支付密码，再重新开始添卡｜Set the payment PIN with fbPayNotifyPin:block:, then start again
    }
    else if (error.code == FBPayDeviceLinkedToOtherUserCode) {
        // 用户确认后调用 fbPayTransferDeviceWithBlock:，再重新开始添卡｜After the user confirms, call fbPayTransferDeviceWithBlock:, then start again
    }
    else {
        [FBPayCommand.sharedInstance fbPayStopAddCardCancelled:NO block:^(NSError * _Nullable error) {}];
    }
}];
```

### Error codes

| Constant | Description |
| :--- | :--- |
| `FBPayPasscodeRequiredCode` | No payment PIN on the secure element yet. Set one with `fbPayNotifyPin:block:`, then start adding the card again |
| `FBPayPasscodeBlockedCode` | The payment PIN is blocked |
| `FBPayDeviceLinkedToOtherUserCode` | The watch is still linked to another payment account. After the user confirms, call `fbPayTransferDeviceWithBlock:`, then refresh or add the card again |
| `FBPayVerificationUnavailableCode` | This phone has no verification methods for the card, so verification cannot continue. Delete the card and add it again |

Common result callback. A nil `error` means success:

```objective-c
typedef void (^FBPayResultBlock)(NSError * _Nullable error);
```

### 1. Observers and system callbacks

#### Observe card list changes

The card list changed, including deletes, clears and default changes started on the watch. Pass nil to stop observing

```objective-c
- (void)fbPayOnCardsChanged:(nullable FBPayCardsChangedBlock)block;

typedef void (^FBPayCardsChangedBlock)(NSArray<FBPayCard *> * _Nullable cards, NSError * _Nullable error);
```

- `cards`: Cards currently synced to the watch
- `error`: Error message. Nil means success

<a id="fbpaycard"></a>

```objective-c
/** 支付卡片｜Payment card */
@interface FBPayCard : NSObject

/** 槽位，1到6，由手机按列表顺序分配｜Slot, 1 to 6, assigned by the phone in list order */
@property (nonatomic, assign) NSInteger slot;

/** 脱敏卡号，不能为空。手表最多显示19字节（UTF-8），超出时 SDK 自动截断并保留结尾，逗号会去掉｜Masked card number, required. The watch takes up to 19 UTF-8 bytes; the SDK trims longer text from the start, keeping the end, and removes commas */
@property (nonatomic, copy) NSString *maskedPan;

/** 昵称。手表最多显示20字节（UTF-8，约6个汉字），超出时 SDK 下发前自动截断，App 里仍是完整昵称｜Nickname. The watch takes up to 20 UTF-8 bytes; the SDK trims longer text before sending. The app keeps the full nickname */
@property (nonatomic, copy, nullable) NSString *nickname;

/** 卡组织｜Card network */
@property (nonatomic, assign) FB_PAYBANKTYPE bankType;

/** 有效期月份，1到12｜Expiry month, 1 to 12 */
@property (nonatomic, assign) NSInteger expiryMonth;

/** 有效期年份，0到99。28表示2028年｜Expiry year, 0 to 99. 28 means 2028 */
@property (nonatomic, assign) NSInteger expiryYear;

/** 是否默认卡。同一时刻最多一张｜Whether this is the default card. At most one card at a time */
@property (nonatomic, assign) BOOL isDefault;

/** 是否冻结。冻结后手表置灰且不能支付。账户状态为 Suspended 时为 YES｜Whether the card is frozen. A frozen card is greyed out on the watch and cannot pay. YES when the account status is Suspended */
@property (nonatomic, assign) BOOL isFrozen;

/** 英飞凌返回的卡片状态，例如 Active、Suspended、Pending。Pending 表示还没有开通完成，不能支付，不会设为默认卡，也不下发到手表，可以删除｜Card status returned by Infineon, such as Active, Suspended or Pending. A Pending card is not fully provisioned: it cannot pay, is never the default and is not sent to the watch. It can be deleted */
@property (nonatomic, copy, nullable) NSString *status;

/** 英飞凌返回的开通结论，例如 APPROVED、REQUIRE_ADDITIONAL_AUTHENTICATION。status 是 Pending 且这里不是 APPROVED 时，持卡人还没有完成验证，可以调 fbPayContinuePendingCard:block: 继续。不下发到手表｜Provisioning decision returned by Infineon, such as APPROVED or REQUIRE_ADDITIONAL_AUTHENTICATION. When status is Pending and this is not APPROVED, the cardholder has not been verified yet; continue with fbPayContinuePendingCard:block:. Not sent to the watch */
@property (nonatomic, copy, nullable) NSString *cardDecision;

/** 安全单元参考号。不下发到手表｜Secure element reference number. Not sent to the watch */
@property (nonatomic, copy, nullable) NSString *referenceNumber;

/** 卡组织类型，例如 MDES、VTS。不下发到手表｜Card scheme, such as MDES or VTS. Not sent to the watch */
@property (nonatomic, copy, nullable) NSString *scheme;
@end
```

<a id="fb_paybanktype"></a>

```objective-c
/** 支付卡组织｜Payment card network */
typedef NS_ENUM(NSInteger, FB_PAYBANKTYPE) {
    FB_PAYBANKTYPE_UNKNOWN     = 0, //未知｜Unknown
    FB_PAYBANKTYPE_MASTERCARD  = 1, //万事达｜Mastercard
    FB_PAYBANKTYPE_VISA        = 2, //Visa
};
```

#### Observe add-card requests from the watch

The watch asks to add a card. Call `fbPayBeginAddCardWithBlock:` to start, or `fbPayStopAddCardCancelled:block:` if a card cannot be added now. Pass nil to stop observing

```objective-c
- (void)fbPayOnWatchAddCard:(nullable FBPayWatchAddCardBlock)block;

typedef void (^FBPayWatchAddCardBlock)(void);
```

#### Observe payment operations started on the watch

Called for a delete, clear or default change started on the watch, to show and hide a loading indicator. The start is reported as soon as the watch command arrives, and once more when it runs if it had to wait for an earlier payment task. The end is reported once, before `fbPayOnCardsChanged:`. Pass nil to stop observing

```objective-c
- (void)fbPayOnWatchOperation:(nullable FBPayWatchOperationBlock)block;

typedef void (^FBPayWatchOperationBlock)(FB_PAYWATCHOPERATION operation, BOOL finished, NSError * _Nullable error);
```

- `operation`: Operation type
- `finished`: NO at the start, YES at the end
- `error`: Error at the end. Nil means success

<a id="fb_paywatchoperation"></a>

```objective-c
/** 手表发起的支付操作｜Payment operation started on the watch */
typedef NS_ENUM(NSInteger, FB_PAYWATCHOPERATION) {
    FB_PAYWATCHOPERATION_DELETECARD = 1, //删除一张卡｜Delete one card
    FB_PAYWATCHOPERATION_CLEARCARDS = 2, //清除全部卡｜Delete all cards
    FB_PAYWATCHOPERATION_SETDEFAULT = 3, //设置默认卡｜Set the default card
};
```

#### Observe forced sign-out

Called when this phone is signed out of the payment account remotely, for example because too many devices are signed in. Called only when the notification targets this phone. Pass nil to stop observing

Call `fbPayLogoutWithBlock:`, then ask the user to sign in again. The local session is cleared even if that call returns an error. Register at launch, because the notification may wake the app in the background

```objective-c
- (void)fbPayOnDeviceLogout:(nullable FBPayDeviceLogoutBlock)block;

typedef void (^FBPayDeviceLogoutBlock)(NSString * _Nullable reason, NSString * _Nullable message);
```

- `reason`: reason code, such as `MAX_DEVICE_LIMIT_REACHED`. May be nil
- `message`: message text. May be nil

**Code example:**

```objective-c
[FBPayCommand.sharedInstance fbPayOnDeviceLogout:^(NSString * _Nullable reason, NSString * _Nullable message) {
    [FBPayCommand.sharedInstance fbPayLogoutWithBlock:^(NSError * _Nullable error) {
        // Unsubscribe from the topics and ask the user to sign in again
    }];
}];
```

#### Forward a remote notification

Forward a remote notification to Secora. Call it in `application:didReceiveRemoteNotification:fetchCompletionHandler:`. See "Before you start" for the Firebase setup

Card deletion and device detach also fetch the delete scripts and run them on the watch. Detach notifications for watches not on this phone are ignored. handled is YES when local card, device or sign-in state changed

```objective-c
+ (void)fbPayForwardRemoteNotificationToSecora:(NSDictionary *)userInfo
                                     completion:(void (^ _Nullable)(BOOL handled))completion;
```

#### Handle the issuer verification callback URL

Call when a bank app or web page returns to the app through its URL scheme. Returns YES if the URL is a card verification callback

```objective-c
+ (BOOL)fbPayHandleIssuerCallbackURL:(NSURL *)url;
```

### 2. Sign in

#### Check for a stored wallet session

Whether a wallet session is still stored locally. NO after signing out

```objective-c
+ (BOOL)fbPayHasWalletSession;
```

#### Prepare for sign-in

Prepare for sign-in. Call every time before showing the sign-in screen

When nonce is not nil, put it in the sign-in request: `ASAuthorizationAppleIDRequest.nonce` for Apple, the Sign-In nonce for Google, `clientMetadata.nonce` for Cognito. It is nil when device attestation is off

```objective-c
- (void)fbPayPrepareLoginWithBlock:(void (^)(NSString * _Nullable nonce, NSError * _Nullable error))block;
```

#### Sign in to the payment account

Sign in with an identity token (JWT), not an access token

fcmToken is required. It comes from Firebase and is not the APNs device token. Pass email if available

```objective-c
- (void)fbPayLoginWithIdToken:(NSString *)idToken fcmToken:(NSString *)fcmToken email:(nullable NSString *)email block:(FBPayResultBlock)block;
```

#### Get the push topics to subscribe to

Firebase topics to subscribe to. Empty when not signed in

Subscribe after signing in and whenever the FCM token changes. This is empty after signing out, so the app must remember the topics it subscribed to and unsubscribe from them then

```objective-c
+ (NSArray<NSString *> *)fbPayPushTopics;
```

**Code example:**

```objective-c
for (NSString *topic in [FBPayCommand fbPayPushTopics]) {
    [[FIRMessaging messaging] subscribeToTopic:topic];
}
```

### 3. Card list

#### Get local cards

Cards of the current watch in the local card store. Returns immediately without using the network or the watch

```objective-c
+ (NSArray<FBPayCard *> *)fbPayLocalCards;
```

Refer to: [`FBPayCard`](#fbpaycard)

#### Refresh cards and sync them to the watch

Refresh from the account, which is the source of truth, and sync the full list to the watch. Cards are delivered through `fbPayOnCardsChanged:`. Returns `FBPayDeviceLinkedToOtherUserCode` when the watch is linked to another account

```objective-c
- (void)fbPayRefreshCardsWithBlock:(FBPayResultBlock)block;
```

### 4. Payment PIN

#### Set the payment PIN

Set the 4-digit payment PIN: write it to the secure element, then notify the watch. Sign-in required. Weak PINs with four identical digits, or four strictly increasing or decreasing digits, are rejected

```objective-c
- (void)fbPayNotifyPin:(NSString *)pin block:(FBPayResultBlock)block;
```

#### Delete the payment PIN

Delete the payment PIN. Cards are kept. Sign-in required

```objective-c
- (void)fbPayDeletePinWithBlock:(FBPayResultBlock)block;
```

### 5. Add a card

#### 5.1 Start adding a card

Start: register the device and check the payment PIN. When started from the app, the watch is told to open its add-card page and must reply. When started from the watch, it is not told again. Returns `FBPayPasscodeRequiredCode` when no PIN is set, or `FBPayDeviceLinkedToOtherUserCode` when the watch is linked to another account. Resolve either one and call this again, or call `fbPayStopAddCardCancelled:block:` if the user gives up

```objective-c
- (void)fbPayBeginAddCardWithBlock:(FBPayResultBlock)block;
```

#### Transfer the watch to the current payment account

Use when refreshing cards or starting to add a card returns `FBPayDeviceLinkedToOtherUserCode`: move the watch from another payment account to the current one

Deletes all cards of the other account on this watch and the payment PIN. This cannot be undone, so ask the user first. After success, refresh or add the card again. A new PIN is needed before adding a card

```objective-c
- (void)fbPayTransferDeviceWithBlock:(FBPayResultBlock)block;
```

#### Continue verifying a pending card

Continue verifying a card whose verification was never completed, without entering it again. Replaces 5.1 to 5.4; on success go on with 5.5, 5.6 and 5.7

Use it when status is Pending and cardDecision is not APPROVED. authMethods has the same format as in 5.4. In 5.7, replace the existing entry with this card instead of adding it twice

The methods are stored on the phone that added the card. Returns `FBPayVerificationUnavailableCode` when they are missing; the watch has not been told in that case. Handle other errors and quitting as in 5.1. Quitting does not delete the card

```objective-c
- (void)fbPayContinuePendingCard:(FBPayCard *)card block:(void (^)(NSArray<NSDictionary<NSString *, NSString *> *> * _Nullable authMethods, NSError * _Nullable error))block;
```

Refer to: [`FBPayCard`](#fbpaycard)

#### 5.2 Show the card entry screen

Show the card entry screen. It only collects the card. Pass nil for the default appearance

```objective-c
- (void)fbPayCaptureCardEntryFromViewController:(UIViewController *)viewController configuration:(nullable FBPayCardUIConfig *)configuration block:(FBPayCardEntryBlock)block;

typedef void (^FBPayCardEntryBlock)(FBPayCard * _Nullable card, NSError * _Nullable error);
```

- `card`: Masked card
- `error`: Error message. Nil means success

<a id="fbpaycarduiconfig"></a>

```objective-c
/** 录卡页配置。颜色、文案、错误提示都可以单独不填。｜Card entry screen configuration. Colors, texts and errors can each be left empty. */
@interface FBPayCardUIConfig : NSObject
@property (nonatomic, strong, nullable) FBPayCardUIColorConfig *colors;
@property (nonatomic, strong, nullable) FBPayCardUIInputConfig *input;
@property (nonatomic, strong, nullable) FBPayCardUIErrorConfig *errors;
@end
```

<a id="fbpaycarduicolorconfig"></a>

```objective-c
/** 录卡页颜色。字段、背景和两个按钮都要填。｜Card entry screen colors. Fields, background and both buttons are required. */
@interface FBPayCardUIColorConfig : NSObject
@property (nonatomic, strong, nullable) FBPayCardUIFieldColors *fields;
@property (nonatomic, strong, nullable) UIColor *backgroundColor;
@property (nonatomic, strong, nullable) FBPayCardUIButtonColors *primaryButton;
@property (nonatomic, strong, nullable) FBPayCardUIButtonColors *secondaryButton;
@end
```

<a id="fbpaycarduifieldcolors"></a>

```objective-c
/** 输入框颜色。四个颜色都要填。｜Input field colors. All four are required. */
@interface FBPayCardUIFieldColors : NSObject
@property (nonatomic, strong, nullable) UIColor *borderColor;
@property (nonatomic, strong, nullable) UIColor *placeholderColor;
@property (nonatomic, strong, nullable) UIColor *labelColor;
@property (nonatomic, strong, nullable) UIColor *errorColor;
@end
```

<a id="fbpaycarduibuttoncolors"></a>

```objective-c
/** 按钮颜色。三个颜色都要填。｜Button colors. All three are required. */
@interface FBPayCardUIButtonColors : NSObject
@property (nonatomic, strong, nullable) UIColor *fillColor;
@property (nonatomic, strong, nullable) UIColor *titleColor;
@property (nonatomic, strong, nullable) UIColor *borderColor;
@end
```

<a id="fbpaycarduiinputconfig"></a>

```objective-c
/** 录卡页文案。除了 CVV 和标题，其余都要填。CVV 默认是 CVV / ***。标题为空则用 SDK 默认标题。｜Card entry screen texts. All are required except CVV and the title. CVV defaults to CVV / ***. The SDK default title is used when the title is empty. */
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
```

<a id="fbpaycarduierrorconfig"></a>

```objective-c
/** 错误提示。四条文案都要填。字段校验可以不填，不填则用 SDK 默认。｜Error prompts. All four texts are required. Field validation is optional; the SDK default is used when it is empty. */
@interface FBPayCardUIErrorConfig : NSObject
@property (nonatomic, copy, nullable) NSString *promptTitle;
@property (nonatomic, copy, nullable) NSString *luhnCheckMessage;
@property (nonatomic, copy, nullable) NSString *unsupportedCardMessage;
@property (nonatomic, copy, nullable) NSString *buttonText;
@property (nonatomic, strong, nullable) FBPayCardUIFieldValidation *fieldValidation;
@end
```

<a id="fbpaycarduifieldvalidation"></a>

```objective-c
/** 字段校验文案。六个都要填。｜Field validation texts. All six are required. */
@interface FBPayCardUIFieldValidation : NSObject
@property (nonatomic, copy, nullable) NSString *cardNumberRequired;
@property (nonatomic, copy, nullable) NSString *cardholderNameRequired;
@property (nonatomic, copy, nullable) NSString *expiryDateRequired;
@property (nonatomic, copy, nullable) NSString *cvvRequired;
@property (nonatomic, copy, nullable) NSString *invalidCvv;
@property (nonatomic, copy, nullable) NSString *invalidExpiry;
@end
```

Refer to: [`FBPayCard`](#fbpaycard)

#### 5.3 Check eligibility and get the terms

Check eligibility, install on the watch and fetch the terms. Use the scheme from card entry. Go straight to the next step when terms is nil

```objective-c
- (void)fbPayPrepareCardTermsWithScheme:(NSString *)scheme block:(void (^)(NSString * _Nullable terms, NSError * _Nullable error))block;
```

#### 5.4 Provision after the terms are accepted

Provision the card after the user accepts the terms

Returns card on success, with only referenceNumber set. Returns authMethods when extra verification is needed; card and error are then nil

Each entry has id, key, type, value and action. action is otp, browser, issuer or phone

```objective-c
- (void)fbPayContinueCardAfterTermsWithBlock:(void (^)(FBPayCard * _Nullable card, NSArray<NSDictionary<NSString *, NSString *> *> * _Nullable authMethods, NSError * _Nullable error))block;
```

Refer to: [`FBPayCard`](#fbpaycard)

#### 5.5 Choose a verification method

Choose a verification method. otp sends a code. Other methods return a url in action for the app to open

```objective-c
- (void)fbPaySelectAuthenticationMethod:(NSDictionary<NSString *, NSString *> *)method
                                  block:(void (^)(NSDictionary * _Nullable action, NSError * _Nullable error))block;
```

#### 5.6 Resume provisioning after verification

Resume provisioning after verification. Pass the code for otp. Pass nil for other methods, after opening the url

```objective-c
- (void)fbPayResumeProvisionWithCode:(nullable NSString *)code card:(FBPayCard *)card block:(FBPayCardEntryBlock)block;

typedef void (^FBPayCardEntryBlock)(FBPayCard * _Nullable card, NSError * _Nullable error);
```

- `card`: Masked card
- `error`: Error message. Nil means success

Refer to: [`FBPayCard`](#fbpaycard)

#### 5.7 Finish adding the card

Finish. Pass the full list including the new card. It is synced to the watch before the watch is told the card was added. The app chooses the default card with isDefault. If none is marked, the current default in the account is kept; the SDK never picks one

```objective-c
- (void)fbPayFinishAddCardWithCards:(NSArray<FBPayCard *> *)cards block:(FBPayResultBlock)block;
```

Refer to: [`FBPayCard`](#fbpaycard)

#### End adding a card early

End adding a card early. Pass YES when the user quits, NO when adding failed. A verification still in progress ends at once with a cancellation error

```objective-c
- (void)fbPayStopAddCardCancelled:(BOOL)cancelled block:(FBPayResultBlock)block;
```

### 6. Manage cards

#### Sync card changes

Sync the full list to the watch after changing a nickname, the default card, freeze state or the order

```objective-c
- (void)fbPaySyncCards:(NSArray<FBPayCard *> *)cards block:(FBPayResultBlock)block;
```

Refer to: [`FBPayCard`](#fbpaycard)

#### Delete one card

Delete one card from the cloud and secure element, then from the watch. Succeeds once the watch confirms. Does nothing and succeeds when card has no referenceNumber

```objective-c
- (void)fbPayDeleteCard:(FBPayCard *)card block:(FBPayResultBlock)block;
```

Refer to: [`FBPayCard`](#fbpaycard)

#### Delete all cards

Delete all cards on this watch. The watch stays linked

```objective-c
- (void)fbPayClearCardsWithBlock:(FBPayResultBlock)block;
```

### 7. Factory-reset script

#### Fetch and store the secure-element factory-reset script

Fetch the secure-element factory-reset script from the cloud and store it on the watch with `0704H`. Sign-in and a connected watch are required. Succeeds after the watch returns `8704H` with a matching CRC. The script is only stored and is not run on receipt; the watch runs it locally after the user confirms factory reset. The phone waits 30 seconds.

```objective-c
- (void)fbPayPushFactoryResetScriptWithBlock:(FBPayResultBlock)block;
```

### 8. Unlink and sign out

#### Unlink the watch from the payment account

Unlink the watch from the payment account and run the delete scripts returned by the cloud. The watch is registered again the next time a card is added

```objective-c
- (void)fbPayUnlinkDeviceWithBlock:(FBPayResultBlock)block;
```

#### Sign out of the payment account

```objective-c
- (void)fbPayLogoutWithBlock:(FBPayResultBlock)block;
```

## Baidu/AI API（FBBaiduCloudKit）

Call the methods directly on the class, and read the properties through `FBBaiduCloudKit.sharedInstance`.

### Properties

| Property | Type | Description |
| :--- | :--- | :--- |
| `allowStreamReply` | `BOOL` | Whether streaming replies are supported (read-only for the app) |
| `allowJSICommand` | `BOOL` | Whether replies through JSI commands are supported (read-only for the app) |
| `allowOpus` | `BOOL` | Whether opus audio is supported (read-only for the app) |

### Request to open the JS Baidu navigation app

```objective-c
+ (void)requestOpenJsBaiduNaviAppWithCallback:(void(^)(NSError * _Nullable error))callback;
```

- `callback`: Result callback

### Request to synchronize JS Baidu navigation data

```objective-c
+ (void)requestSyncJsBaiduNaviInfo:(FBBaiduNaviModel * _Nonnull)model callback:(void(^)(NSError * _Nullable error))callback;
```

- `model`: Navigation guidance data
- `callback`: Result callback

<a id="fbbaidunavimodel"></a>

```objective-c
/** 百度导航诱导信息｜Baidu navigation misleading information */
@interface FBBaiduNaviModel : NSObject

/** 1:导航中，0:结束导航｜1: Navigation in progress, 0: End navigation */
@property (nonatomic, assign) int status;

/** 0:驾车导航，1:步行导航，2:骑行导航｜0: Driving navigation, 1: Walking navigation, 2: Cycling navigation */
@property (nonatomic, assign) int type;

/** 转向标图片名称，需要拼接前缀'bsdk_drawable_rg_ic_'｜The name of the turn sign image, needs to be prefixed with 'bsdk_drawable_rg_ic_' */
@property (nonatomic, copy) NSString *turnIconName;

/** 导航信息，举例:沿民塘路直行92米｜Navigation information, example: Go straight along Mintang Road for 92 meters */
@property (nonatomic, copy) NSString *bNaviInfo;

/** 距离(米)，驾车导航字段｜Distance (meters), driving navigation field */
@property (nonatomic, assign) NSInteger distance;

/** 道路名称，驾车导航字段｜Road name, driving navigation field */
@property (nonatomic, copy) NSString *roadName;

/** 剩余时间，骑行导航&步行导航字段｜Remaining time, cycling navigation & walking navigation fields */
@property (nonatomic, copy) NSString *remainTime;

/** 剩余距离，骑行导航&步行导航字段｜Remaining distance, cycling navigation & walking navigation fields */
@property (nonatomic, copy) NSString *remainDistance;

/** GPS状态｜GPS Status */
@property (nonatomic, copy) NSString *gpsText;
@end
```

### Device recording PCM data callback

```objective-c
+ (void)deviceRecordingPcmDataWithCallback:(void(^)(NSData * _Nullable pcmData))callback;
```

- `callback`: PCM data callback

### Device action type callback

```objective-c
+ (void)deviceActionTypeWithCallback:(void(^)(FB_DEVICEACTIONTYPE actionType, FB_JSAPPLICATIONTYPE appType, NSString *content))callback;
```

- `callback`: Returns the action type, JS app type and content

<a id="fb_deviceactiontype"></a>

```objective-c
/** 设备动作类型｜Device action type */
typedef NS_ENUM (NSInteger, FB_DEVICEACTIONTYPE) {
    FB_DEVICEACTIONTYPE_UNKNOWN               = -3,   //未知｜Unknown
    FB_DEVICEACTIONTYPE_STARTRECORDING_WATCH  = -2,   //开始录音(手表)｜Start recording (watch)
    FB_DEVICEACTIONTYPE_ENDRECORDING_WATCH    = -1,   //结束录音(手表)｜End recording(watch)
    FB_DEVICEACTIONTYPE_CHECK                 = 0,    //JS状态检查｜JS Status Check
    FB_DEVICEACTIONTYPE_STARTRECORDING_PHONE  = 1,    //开始录音(手机)｜Start recording (mobile phone)
    FB_DEVICEACTIONTYPE_ENDRECORDING_PHONE    = 2,    //结束录音(手机)｜End recording(mobile phone)
    FB_DEVICEACTIONTYPE_CONFIRM               = 3,    //确认问题｜Confirm the question
    FB_DEVICEACTIONTYPE_END                   = 4,    //结束问答｜End of Q&A
    FB_DEVICEACTIONTYPE_ENTER                 = 5,    //进入应用｜Enter the app
    FB_DEVICEACTIONTYPE_EXIT                  = 6,    //退出应用｜Exit the app
    FB_DEVICEACTIONTYPE_STREAM                = 7,    //支持流式传输｜Support streaming
    FB_DEVICEACTIONTYPE_ALLOWJSI              = 8,    //允许JSI命令传输｜Allow JSI command transmission
    FB_DEVICEACTIONTYPE_AI_MODEL_SELECTION    = 9,    //AI模型选择｜AI model selection
                                                      //‒ 0）默认（后台授权渠道）｜0) Default (channel authorized in the backend)
                                                      //‒ 1）DeepSeek模型V3｜1) DeepSeek V3
                                                      //‒ 2）DeepSeek模型R1｜2) DeepSeek R1
                                                      //‒ 3）通义千问模型2.5-7B｜3) Qwen 2.5-7B
                                                      //‒ 4）文心一言模型｜4) ERNIE Bot
    FB_DEVICEACTIONTYPE_AI_MODEL_ONLINE       = 10,   //AI模型是否联网搜索｜Whether the AI model is searched online
                                                      //‒ 0）不联网｜0) Offline
                                                      //‒ 1）联网｜1) Online
};
```

<a id="fb_jsapplicationtype"></a>

```objective-c
/** JS应用类型｜JS application type */
typedef NS_ENUM (NSInteger, FB_JSAPPLICATIONTYPE) {
    FB_JSAPPLICATIONTYPE_UNKNOWN    = 0,    //未知｜Unknown
    FB_JSAPPLICATIONTYPE_CHECK      = 1,    //JS状态检查｜JS Status Check
    FB_JSAPPLICATIONTYPE_HEARTBEAT  = 2,    //JS心跳｜JS Heartbeat
    FB_JSAPPLICATIONTYPE_ERNIEBOT   = 31,   //文心一言｜ERNIE Bot
    FB_JSAPPLICATIONTYPE_CHATGPT    = 32,   //ChatGPT｜ChatGPT
    FB_JSAPPLICATIONTYPE_AIDIAL     = 33,   //Ai表盘｜Ai Dial
    FB_JSAPPLICATIONTYPE_MEETING    = 35,   //会议纪要｜Meeting
};
```

### Notify the watch of app foreground/background and network changes

```objective-c
+ (void)notifyAppStatusWithCallback:(void(^)(NSError * _Nullable error))callback;
```

- `callback`: Result callback

### Request to synchronize data to the device

```objective-c
+ (void)requestSyncType:(FB_JSAPPLICATIONTYPE)appType result:(FB_JSAPPLICATIONRESULTS)result text:(NSString * _Nullable)text isEnd:(BOOL)isEnd callback:(void(^)(NSError * _Nullable error))callback;
```

- `appType`: JS Type
- `result`: Result Type
- `text`: Text Content
- `isEnd`: Is the text finished?
- `callback`: Result callback

<a id="fb_jsapplicationresults"></a>

```objective-c
/** JS应用结果｜JS application results */
typedef NS_ENUM (NSInteger, FB_JSAPPLICATIONRESULTS) {
    FB_JSAPPLICATIONRESULTS_QUESTION                = 30,   //发问题｜Ask a question
    FB_JSAPPLICATIONRESULTS_ANSWERS_OR_DIALSRATUS   = 31,   //发答案 或 Ai表盘生成状态(1成功，2失败)｜Post answer or Ai dial generation status (1 success, 2 failure)
    FB_JSAPPLICATIONRESULTS_RECORDINGUNAUTHORIZED   = 32,   //未授权录音权限｜Unauthorized recording permission
    FB_JSAPPLICATIONRESULTS_RECORDINGFAILED         = 33,   //录音失败｜Recording failed
    FB_JSAPPLICATIONRESULTS_DEVICEUNAUTHORIZED      = 34,   //第三方未授权设备｜Third-party unauthorized device
    FB_JSAPPLICATIONRESULTS_SENSITIVEWORDSFAILED    = 35,   //敏感词｜Sensitive words
    FB_JSAPPLICATIONRESULTS_NETWORKERROR            = 36,   //网络异常｜Network Error
    FB_JSAPPLICATIONRESULTS_OTHERERROR              = 37,   //其他异常｜Other Error
    FB_JSAPPLICATIONRESULTS_SENDTHINKINGCHAIN       = 38,   //发思维链内容|Post thought chain content
};
```

Refer to: [`FB_JSAPPLICATIONTYPE`](#fb_jsapplicationtype)

## Error code enumeration definition FB_RET_CMD

```objective-c
/** 错误码｜Error code */
typedef NS_ENUM (NSInteger, FB_RET_CMD) {
    //协议定义的通讯错误｜Protocol defined communication error
    RET_SPACE_NOT                               = 2,        //空间不足｜Not enough space
    RET_EXEC_ER                                 = 3,        //执行失败｜Execution failed
    RET_DATA_INVA                               = 4,        //数据无效（格式错误）｜Invalid data (format error)
    RET_COMM_BUSY                               = 5,        //通信中（系统忙）｜Communication (system busy)
    RET_COMD_INVA                               = 6,        //无效指令｜Invalid instruction
    RET_PVER_ER                                 = 7,        //协议版本不符｜Protocol version does not match
    RET_DATA_OK                                 = 8,        //数据正确｜The data is correct
    RET_DATA_ER                                 = 9,        //数据错误｜Data error
    RET_DATA_TO                                 = 10,       //接收超时｜Receive timeout
    RET_RAM_OF                                  = 11,       //内存溢出｜Out of memory
    RET_CHKS_ER                                 = 12,       //校验和错误｜Check sum error
    RET_PARA_ER                                 = 13,       //参数错误｜Parameter error
    RET_LENG_ER                                 = 14,       //数据长度错误｜Data length error

    //自定义蓝牙通信错误｜Custom Bluetooth communication error
    RET_FB_ERR_OTA                              = 15,       //OTA失败，不支持OTA｜OTA failed, OTA not supported
    RET_FB_ERR_OFF                              = 16,       //蓝牙未打开或不支持｜Bluetooth is not on or not supported
    RET_FB_ERR_NOT                              = 17,       //尚未连接到设备｜Not yet connected to the device
    RET_FB_ERR_NOTREADY                         = 18,       //设备尚未初始化完成｜The device has not been initialized
    RET_FB_ERR_NET                              = 19,       //写指令失败，或缺少连接参数｜Write instruction failed, or connection parameters are missing
    RET_FB_ERR_AT                               = 20,       //AT指令异常，无效指令/无效参数｜At instruction exception, invalid instruction / invalid parameter
    RET_FB_ERR_DATA                             = 21,       //失败，数据校验未通过｜Failed, data verification failed
    RET_FB_ERR_TIMEROUT                         = 22,       //应答超时｜Response timeout
    RET_FB_ERR_DATA_WRITING_FAILED              = 23,       //数据写入失败｜Data writing failed
    FB_SYNCHRONIZING_DATA_TRY_AGAIN_LATER       = 100,      //正在同步数据，请稍后重试...｜Synchronizing data, please try again later...

    //自定义数据传输状态｜Data transmission status
    FB_INDATATRANSMISSION                       = 101,      //数据传输中｜In data transmission
    FB_DATATRANSMISSIONDONE                     = 200,      //数据传输完成｜Data transmission complete
    FB_DATATRANSMISSIONFAILED                   = 500,      //数据传输失败｜Data transfer failed

    //NFC错误码｜NFC Error Codes
    FB_NFC_ERROR_01                             = 200001,   //没有卡片｜No card
    FB_NFC_ERROR_02                             = 200002,   //无激活的卡片｜No activated card
    FB_NFC_ERROR_03                             = 200003,   //已有相同 ID 的卡片｜A card with the same ID already exists
    FB_NFC_ERROR_04                             = 200004,   //没有此 ID 的卡片｜No card with this ID
    FB_NFC_ERROR_05                             = 200005,   //创建卡片失败｜Failed to create card
    FB_NFC_ERROR_06                             = 200006,   //删除卡片失败｜Failed to delete card
    FB_NFC_ERROR_07                             = 200007,   //卡片已满｜Card Full

    //GPS运动状态执行错误｜GPS motion status execution error
    FB_GPS_MOTION_STATE_LOWPRESSUREERROR        = 200012,   //执行失败，低压无法执行｜Execution failed, low voltage cannot be executed
    FB_GPS_MOTION_STATE_COMMANDSTATUSERROR      = 200013,   //指令状态错误｜Command status error
    FB_GPS_MOTION_STATE_INREGULARMOTIONERROR    = 200014,   //常规运动中，请先停止当前运动｜In normal motion, please stop the current motion first
    FB_GPS_MOTION_STATE_INCALLERROR             = 200015,   //正在通话中，无法执行此指令｜This command cannot be executed during a call
    FB_GPS_MOTION_STATE_CANCELS                 = 200017,   //手表取消开启运动｜The watch cancels the movement
    FB_GPS_MOTION_STATE_NONE                    = 200019,   //本地无此运动信息｜There is no local sports information
};
```

## Motion mode enumeration definition FB_MOTIONMODE

```objective-c
/** 运动模式｜Movement mode */
typedef NS_ENUM (NSInteger, FB_MOTIONMODE) {
    FBNotUsed               = 0,   //不使用｜Not used
    FBRunning               = 1,   //跑步｜Running
    FBMountaineering        = 2,   //登山｜Mountaineering
    FBCycling               = 3,   //骑行｜Cycling
    FBFootball              = 4,   //足球｜Football
    FBSwimming              = 5,   //游泳｜Swimming
    FBBasketball            = 6,   //篮球｜Basketball
    FBNo_designation        = 7,   //无指定｜No designation
    FBOutdoor_running       = 8,   //户外跑步｜Outdoor running
    FBIndoor_running        = 9,   //室内跑步｜Indoor running
    FBFat_reduction_running = 10,  //减脂跑步｜Fat reduction running
    FBOutdoor_walking       = 11,  //户外健走｜Outdoor walking
    FBIndoor_walking        = 12,  //室内健走｜Indoor walking
    FBOutdoor_cycling       = 13,  //户外骑行｜Outdoor cycling
    FBIndoor_cycling        = 14,  //室内骑行｜Indoor cycling
    FBFree_training         = 15,  //自由训练｜Free training
    FBFitness_training      = 16,  //健身训练｜Fitness training
    FBBadminton             = 17,  //羽毛球｜Badminton
    FBVolleyball            = 18,  //排球｜Volleyball
    FBTable_Tennis          = 19,  //乒乓球｜Table Tennis
    FBElliptical_machine    = 20,  //椭圆机｜Elliptical machine
    FBRowing_machine        = 21,  //划船机｜Rowing machine
    FBYoga_training         = 22,  //瑜伽｜Yoga
    FBStrength_training     = 23,  //力量训练（举重）｜Strength training (weightlifting)
    FBCricket               = 24,  //板球｜Cricket
    FBRope_skipping         = 25,  //跳绳｜Rope skipping
    FBAerobic_exercise      = 26,  //有氧运动｜Aerobic exercise
    FBAerobic_dancing       = 27,  //健身舞｜Aerobic dancing
    FBTaiji_boxing          = 28,  //太极｜Tai Chi
    FBAuto_runing           = 29,  //自动识别跑步运动｜Automatically recognize running
    FBAuto_walking          = 30,  //自动识别健走运动｜Automatic recognition of walking movement
    FBWALK                  = 31,  //室内步行｜Indoor walking
    FBSTEP_TRAINING         = 32,  //踏步｜Step training
    FBHORSE_RIDING          = 33,  //骑马｜Ride a horse
    FBHOCKEY                = 34,  //曲棍球｜Hockey
    FBINDOOR_CYCLE          = 35,  //室内单车｜Aerodyne bike
    FBSHUTTLECOCK           = 36,  //毽球｜Shuttlecock
    FBBOXING                = 37,  //拳击｜Boxing
    FBOUTDOOR_WALK          = 38,  //户外走｜Outdoor walk
    FBTRAIL_RUNNING         = 39,  //越野跑｜Cross country running
    FBSKIING                = 40,  //滑雪｜Skiing
    FBGYMNASTICS            = 41,  //体操｜Artistic Gymnastics
    FBICE_HOCKEY            = 42,  //冰球｜Ice hockey
    FBTAEKWONDO             = 43,  //跆拳道｜Taekwondo
    FBVO2MAX_TEST           = 44,  //有氧运动｜Aerobic exercise
    FBAIR_WALKER            = 45,  //漫步机｜Walking machine
    FBHIKING                = 46,  //徒步｜On foot
    FBTENNIS                = 47,  //网球｜Tennis
    FBDANCE                 = 48,  //跳舞｜Dance
    FBTRACK_FIELD           = 49,  //田径｜Athletics
    FBABDOMINAL_TRAINING    = 50,  //腰腹运动｜Lumbar abdominal movement
    FBKARATE                = 51,  //空手道｜Karate
    FBCOOLDOWN              = 52,  //整理放松｜Organize and relax
    FBCROSS_TRAINING        = 53,  //交叉训练｜Cross training
    FBPILATES               = 54,  //普拉提｜Pilates
    FBCROSS_FIT             = 55,  //交叉配合｜Cross fit
    FBUNCTIONAL_TRAINING    = 56,  //功能性训练｜Functional training
    FBPHYSICAL_TRAINING     = 57,  //体能训练｜Physical training
    FBARCHERY               = 58,  //射箭｜Archery
    FBFLEXIBILITY           = 59,  //柔韧度｜Flexibility
    FBMIXED_CARDIO          = 60,  //混合有氧｜Mixed aerobic
    FBLATIN_DANCE           = 61,  //拉丁舞｜Latin dance
    FBSTREET_DANCE          = 62,  //街舞｜Hip hop
    FBKICKBOXING            = 63,  //自由搏击｜Free fight
    FBBARRE                 = 64,  //芭蕾舞｜Ballet
    FBAUSTRALIAN_FOOTBALL   = 65,  //澳式足球｜Australian football
    FBMARTIAL_ARTS          = 66,  //武术｜Martial arts
    FBSTAIRS                = 67,  //爬楼｜Climb a building
    FBHANDBALL              = 68,  //手球｜Handball
    FBBASEBALL              = 69,  //棒球｜Baseball
    FBBOWLING               = 70,  //保龄球｜Bowling
    FBRACQUETBALL           = 71,  //壁球｜Squash
    FBCURLING               = 72,  //冰壶｜Curling
    FBHUNTING               = 73,  //打猎｜Go hunting
    FBSNOWBOARDING          = 74,  //单板滑雪｜Snowboarding
    FBPLAY                  = 75,  //休闲运动｜Leisure sports
    FBAMERICAN_FOOTBALL     = 76,  //美式橄榄球｜American football
    FBHAND_CYCLING          = 77,  //手摇车｜Handcart
    FBFISHING               = 78,  //钓鱼｜Go fishing
    FBDISC_SPORTS           = 79,  //飞盘｜Frisbee
    FBRUGBY                 = 80,  //橄榄球｜Rugby
    FBGOLF                  = 81,  //高尔夫｜Golf
    FBFOLK_DANCE            = 82,  //民族舞｜Folk dance
    FBDOWNHILL_SKIING       = 83,  //高山滑雪｜Alpine skiing
    FBSNOW_SPORTS           = 84,  //雪上运动｜Snow Sports
    FBMIND_BODY             = 85,  //舒缓冥想类运动｜Soothing meditation exercise
    FBCORE_TRAINING         = 86,  //核心训练｜Core training
    FBSKATING               = 87,  //滑冰｜Core training
    FBFITNESS_GAMING        = 88,  //健身游戏｜Fitness games
    FBAEROBICS              = 89,  //健身操｜Aerobics
    FBGROUP_TRAINING        = 90,  //团体操｜Group Gymnastics
    FBKENDO                 = 91,  //搏击操｜Kickboxing
    FBLACROSSE              = 92,  //长曲棍球｜Lacrosse
    FBROLLING               = 93,  //泡沫轴筋膜放松｜Foam shaft fascia relax
    FBWRESTLING             = 94,  //摔跤｜Wrestling
    FBFENCING               = 95,  //击剑｜Fencing
    FBSOFTBALL              = 96,  //垒球｜Softball
    FBSINGLE_BAR            = 97,  //单杠｜Horizontal bar
    FBPARALLEL_BARS         = 98,  //双杠｜Parallel bars
    FBROLLER_SKATING        = 99,  //轮滑｜Roller-skating
    FBHULA_HOOP             = 100, //呼啦圈｜Hu la hoop
    FBDARTS                 = 101, //飞镖｜Darts
    FBPICKLEBALL            = 102, //匹克球｜Pickleball
    FBSIT_UP                = 103, //仰卧起坐｜Abdominal curl
    FBHIIT                  = 104, //HIIT｜HIIT
    FBWAIST_TRAINING        = 105, //腰腹训练｜Waist and abdomen training
    FBTREADMILL             = 106, //跑步机｜Treadmill
    FBBOATING               = 107, //划船｜Rowing
    FBJUDO                  = 108, //柔道｜Judo
    FBTRAMPOLINE            = 109, //蹦床｜Trampoline
    FBSKATEBOARDING         = 110, //滑板｜Skate
    FBHOVERBOARD            = 111, //平衡车｜Balance car
    FBBLADING               = 112, //溜旱冰｜Roller skating
    FBPARKOUR               = 113, //跑酷｜Parkour
    FBDIVING                = 114, //跳水｜Diving
    FBSURFING               = 115, //冲浪｜Surfing
    FBSNORKELING            = 116, //浮潜｜Snorkeling
    FBPULL_UP               = 117, //引体向上｜Pull up
    FBPUSH_UP               = 118, //俯卧撑｜Push up
    FBPLANKING              = 119, //平板支撑｜Plate support
    FBROCK_CLIMBING         = 120, //攀岩｜Rock Climbing
    FBHIGHTJUMP             = 121, //跳高｜High jump
    FBBUNGEE_JUMPING        = 122, //蹦极｜Bungee jumping
    FBLONGJUMP              = 123, //跳远｜Long jump
    FBSHOOTING              = 124, //射击｜Shooting
    FBMARATHON              = 125, //马拉松｜Marathon
    FBVO2MAXTEST            = 126, //最大摄氧量测试｜VO2max test
    FBKITE_FLYING           = 127, //放风筝｜Kite Flying
    FBBILLIARDS             = 128, //台球｜Billiards
    FBCARDIO_CRUISER        = 129, //有氧运动巡洋舰｜Cardio Cruiser
    FBTUGOFWAR              = 130, //拔河比赛｜Tug of war
    FBFREESPARRING          = 131, //免费的陪练｜Free Sparring
    FBRAFTING               = 132, //漂流｜Rafting
    FBSPINNING              = 133, //动感单车｜Spinning
    FBBMX                   = 134, //BMX｜BMX
    FBATV                   = 135, //ATV｜ATV
    FBDUMBBELL              = 136, //哑铃｜Dumbbell
    FBBEACHFOOTBALL         = 137, //沙滩足球｜Beach Football
    FBKAYAKING              = 138, //皮划艇｜Kayaking
    FBSAVATE                = 139, //法国式拳击｜Savate
    FBBEACHVOLLEYBALL       = 140, //沙滩排球｜Beach Volleyball
    FBSNOWMOBILES           = 141, //雪地摩托｜Snowmobiles
    FBSNOWMOBILES_CAR       = 142, //雪车｜Snow Car
    FBSLEDS                 = 143, //雪橇｜Sleds
    FBOPEN_WATERS           = 144, //开放水域｜Open Waters
    FBSWIMMING_POOL         = 145, //泳池游泳｜Swimming Pool
    FBINDOOR_SWIMMING       = 146, //室内游泳｜Indoor Swimming
    FBWATER_POLO            = 147, //水球｜Water Polo
    FBWATER_SPORTS          = 148, //水上运动｜Water Sports
    FBPADDLING              = 149, //划水｜Paddling
    FBARTISTIC_SWIMMING     = 150, //花样游泳｜Artistic Swimming
    FBKITESURFING           = 151, //风筝冲浪｜Kitesurfing
    FBOther_reservation     = 255, //其他预留｜Other reservation
};
```
