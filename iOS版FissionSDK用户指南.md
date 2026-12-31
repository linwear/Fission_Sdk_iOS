# 裂变智能穿戴产品 SDK使用说明（iOS）

简体中文｜[English](FissionSDK_UserGuide_for_iOS.md)

适用版本：Fission_Sdk_iOS **4.0.0**（Build **20261229001**）

> 前言：SDK希望你理解BLE (Bluetooth Low Energy) 基本概念，熟练使用苹果的蓝牙框架CoreBluetooth。

> 代码块内的声明和注释来自SDK头文件，注释为「中文｜English」格式。文档与头文件不一致时，以头文件为准。

**目录**

- [更新记录](#更新记录)
- [环境要求](#环境要求)
- [导入SDK](#导入sdk)
  - [检查模块是否已集成](#检查模块是否已集成)
- [设置蓝牙后台模式](#设置蓝牙后台模式)
- [设置隐私权限](#设置隐私权限)
- [开始使用，导入头文件](#开始使用导入头文件)
- [固定流程说明](#固定流程说明)
- [蓝牙管理器API（FBBluetoothManager）](#蓝牙管理器apifbbluetoothmanager)
  <details><summary>展开 21 项</summary>

  - [属性](#属性)
  - [SDK 版本号](#sdk-版本号)
  - [SDK Build版本号](#sdk-build版本号)
  - [蓝牙状态改变回调方法](#蓝牙状态改变回调方法)
  - [扫描到设备回调方法](#扫描到设备回调方法)
  - [设备连接成功/失败回调方法](#设备连接成功失败回调方法)
  - [设备断开连接回调方法](#设备断开连接回调方法)
  - [蓝牙系统错误回调方法](#蓝牙系统错误回调方法)
  - [获取蓝牙状态](#获取蓝牙状态)
  - [开始扫描设备](#开始扫描设备)
  - [停止扫描外设](#停止扫描外设)
  - [连接设备](#连接设备)
  - [断开连接设备，同时是否清除连接历史记录](#断开连接设备同时是否清除连接历史记录)
  - [获取当前连接的设备](#获取当前连接的设备)
  - [获取当前连接设备的名称](#获取当前连接设备的名称)
  - [获取当前连接设备的 mac 地址](#获取当前连接设备的-mac-地址)
  - [设备是否已连接](#设备是否已连接)
  - [设备是否初始化完成（初始化完成则可以进行通信交互）](#设备是否初始化完成初始化完成则可以进行通信交互)
  - [尝试重连上次连接，一般无需主动调用，SDK内部自动管理](#尝试重连上次连接一般无需主动调用sdk内部自动管理)
  - [获取指令队列当前是否空闲](#获取指令队列当前是否空闲)
  - [回调指令队列当前处于空闲](#回调指令队列当前处于空闲)

  </details>

- [设备功能标志位（FBFirmwareVersionObject）](#设备功能标志位fbfirmwareversionobject)
- [基础控制与查询API（FBAtCommand）](#基础控制与查询apifbatcommand)
  <details><summary>展开 78 项</summary>

  - [获取设备电量信息](#获取设备电量信息)
  - [获取设备版本信息](#获取设备版本信息)
  - [获取协议版本信息](#获取协议版本信息)
  - [获取设备MTU值](#获取设备mtu值)
  - [回复设备MTU值](#回复设备mtu值)
  - [设置当前系统类型](#设置当前系统类型)
  - [获取UTC时间](#获取utc时间)
  - [获取时区](#获取时区)
  - [同步UTC时间](#同步utc时间)
  - [设置时区](#设置时区)
  - [设置系统时间（同步UTC时间+设置时区）](#设置系统时间同步utc时间设置时区)
  - [设置时间显示模式](#设置时间显示模式)
  - [设置语言](#设置语言)
  - [设置距离单位](#设置距离单位)
  - [设置震动提醒开关](#设置震动提醒开关)
  - [设置抬腕亮屏开关](#设置抬腕亮屏开关)
  - [进入/退出拍照模式](#进入退出拍照模式)
  - [开启/关闭数据流](#开启关闭数据流)
  - [设置心率开关](#设置心率开关)
  - [切换低速连接/高速连接](#切换低速连接高速连接)
  - [收到设备即时拍照的回调](#收到设备即时拍照的回调)
  - [手机查找设备](#手机查找设备)
  - [收到设备确认被找到的回调](#收到设备确认被找到的回调)
  - [手机确认被找到](#手机确认被找到)
  - [收到设备查找手机的回调](#收到设备查找手机的回调)
  - [收到设备取消查找手机的回调](#收到设备取消查找手机的回调)
  - [收到蓝牙配对成功的回调](#收到蓝牙配对成功的回调)
  - [重启设备](#重启设备)
  - [恢复出厂设置](#恢复出厂设置)
  - [软关机](#软关机)
  - [启动OTA升级模式](#启动ota升级模式)
  - [安全确认](#安全确认)
  - [启动/退出自检模式](#启动退出自检模式)
  - [清除用户信息](#清除用户信息)
  - [清除运动数据](#清除运动数据)
  - [设置设备主动断开连接](#设置设备主动断开连接)
  - [界面跳转测试](#界面跳转测试)
  - [女性生理状态设定](#女性生理状态设定)
  - [获取未使用的 记事提醒/闹钟信息 ID](#获取未使用的-记事提醒闹钟信息-id)
  - [开启/退出短跑模式](#开启退出短跑模式)
  - [监听设备的定位请求](#监听设备的定位请求)
  - [OTA类型通知](#ota类型通知)
  - [进入/退出生产模式](#进入退出生产模式)
  - [监听设备端功能状态变更回调](#监听设备端功能状态变更回调)
  - [设置温度单位](#设置温度单位)
  - [获取亮屏时长](#获取亮屏时长)
  - [设置亮屏时长](#设置亮屏时长)
  - [切换至指定表盘](#切换至指定表盘)
  - [设置震动反馈](#设置震动反馈)
  - [获取设备当前绑定状态](#获取设备当前绑定状态)
  - [请求绑定设备](#请求绑定设备)
  - [请求解绑设备](#请求解绑设备)
  - [获取当天静息心率](#获取当天静息心率)
  - [获取指定提示功能](#获取指定提示功能)
  - [设置指定提示功能](#设置指定提示功能)
  - [获取当前运动状态](#获取当前运动状态)
  - [app端同步GPS运动状态到设备端](#app端同步gps运动状态到设备端)
  - [监听设备端GPS运动状态变更回调](#监听设备端gps运动状态变更回调)
  - [定时心率检测开关设置](#定时心率检测开关设置)
  - [定时血氧检测开关设置](#定时血氧检测开关设置)
  - [定时血压检测开关设置](#定时血压检测开关设置)
  - [定时精神压力检测开关设置](#定时精神压力检测开关设置)
  - [定时血糖检测开关设置](#定时血糖检测开关设置)
  - [定时血液成分检测开关设置](#定时血液成分检测开关设置)
  - [获取通话音频开关状态](#获取通话音频开关状态)
  - [设置通话音频开关状态](#设置通话音频开关状态)
  - [获取多媒体音频开关状态](#获取多媒体音频开关状态)
  - [设置多媒体音频开关状态](#设置多媒体音频开关状态)
  - [获取未使用的 日程信息 ID](#获取未使用的-日程信息-id)
  - [设置音量增益补偿](#设置音量增益补偿)
  - [GPS运动参数设定（兼容运动定位记录数据双精度）](#gps运动参数设定兼容运动定位记录数据双精度)
  - [设置离线语音唤醒开关状态](#设置离线语音唤醒开关状态)
  - [设置手电筒开关状态](#设置手电筒开关状态)
  - [获取内置表盘开关掩码](#获取内置表盘开关掩码)
  - [设置内置表盘开关掩码](#设置内置表盘开关掩码)
  - [启动/关闭游戏](#启动关闭游戏)
  - [气压校准](#气压校准)
  - [设置设备震动一次](#设置设备震动一次)

  </details>

- [记录报告同步API（FBBgCommand）](#记录报告同步apifbbgcommand)
  <details><summary>展开 96 项</summary>

  - [获取设备硬件信息](#获取设备硬件信息)
  - [获取当日实时测量数据](#获取当日实时测量数据)
  - [获取当前睡眠实时统计报告](#获取当前睡眠实时统计报告)
  - [获取当前睡眠实时状态记录](#获取当前睡眠实时状态记录)
  - [获取每日活动统计报告](#获取每日活动统计报告)
  - [获取整点活动统计报告](#获取整点活动统计报告)
  - [获取睡眠统计报告](#获取睡眠统计报告)
  - [获取睡眠状态记录](#获取睡眠状态记录)
  - [获取设备运动类型列表](#获取设备运动类型列表)
  - [获取运动记录列表](#获取运动记录列表)
  - [获取运动统计报告](#获取运动统计报告)
  - [获取心率记录](#获取心率记录)
  - [获取计步记录](#获取计步记录)
  - [获取血氧记录](#获取血氧记录)
  - [获取血压记录](#获取血压记录)
  - [获取运动详情记录](#获取运动详情记录)
  - [获取 运动统计报告+运动详情记录](#获取-运动统计报告运动详情记录)
  - [获取运动定位记录](#获取运动定位记录)
  - [获取运动高频心率记录(1秒1次)](#获取运动高频心率记录1秒1次)
  - [获取精神压力记录](#获取精神压力记录)
  - [获取手动测量数据记录](#获取手动测量数据记录)
  - [获取气压记录](#获取气压记录)
  - [获取血液成分记录](#获取血液成分记录)
  - [获取血糖记录](#获取血糖记录)
  - [获取指定的记录和报告](#获取指定的记录和报告)
  - [获取个人用户信息](#获取个人用户信息)
  - [设置个人用户信息](#设置个人用户信息)
  - [获取记事提醒/闹铃信息](#获取记事提醒闹铃信息)
  - [设置记事提醒/闹铃信息](#设置记事提醒闹铃信息)
  - [获取消息推送开关信息](#获取消息推送开关信息)
  - [设置消息推送开关信息](#设置消息推送开关信息)
  - [获取久坐提醒信息](#获取久坐提醒信息)
  - [设置久坐提醒信息](#设置久坐提醒信息)
  - [获取心率等级判定信息](#获取心率等级判定信息)
  - [设置心率等级判定信息](#设置心率等级判定信息)
  - [获取喝水提醒信息](#获取喝水提醒信息)
  - [设置喝水提醒信息](#设置喝水提醒信息)
  - [获取勿扰提醒信息](#获取勿扰提醒信息)
  - [设置勿扰提醒信息](#设置勿扰提醒信息)
  - [获取心率检测信息](#获取心率检测信息)
  - [设置心率检测信息](#设置心率检测信息)
  - [获取抬腕亮屏信息](#获取抬腕亮屏信息)
  - [设置抬腕亮屏信息](#设置抬腕亮屏信息)
  - [获取运动目标信息](#获取运动目标信息)
  - [设置运动目标信息](#设置运动目标信息)
  - [设置今日天气详情](#设置今日天气详情)
  - [设置未来天气预报信息](#设置未来天气预报信息)
  - [app推送手机定位信息](#app推送手机定位信息)
  - [获取女性生理周期信息](#获取女性生理周期信息)
  - [设置女性生理周期信息](#设置女性生理周期信息)
  - [获取心率异常提醒信息](#获取心率异常提醒信息)
  - [设置心率异常提醒信息](#设置心率异常提醒信息)
  - [GPS运动互联数据交互](#gps运动互联数据交互)
  - [获取联系人信息（常用联系人/紧急联系人）](#获取联系人信息常用联系人紧急联系人)
  - [设置联系人信息（常用联系人/紧急联系人）](#设置联系人信息常用联系人紧急联系人)
  - [读取片外 flash 空间数据（设备意外重启信息，供固件分析问题）](#读取片外-flash-空间数据设备意外重启信息供固件分析问题)
  - [请求获取设备日志（埋点数据，读取 OTA 缓存数据，总共 60K）](#请求获取设备日志埋点数据读取-ota-缓存数据总共-60k)
  - [读取指定路径下的文件数据](#读取指定路径下的文件数据)
  - [获取系统功能开关信息](#获取系统功能开关信息)
  - [设置系统功能开关信息](#设置系统功能开关信息)
  - [推送AGPS位置基础信息（经纬度UTC）](#推送agps位置基础信息经纬度utc)
  - [获取日程信息](#获取日程信息)
  - [设置日程信息](#设置日程信息)
  - [获取系统空间使用信息](#获取系统空间使用信息)
  - [获取列表文件信息](#获取列表文件信息)
  - [删除列表文件信息](#删除列表文件信息)
  - [读取文件数据（断点续传）](#读取文件数据断点续传)
  - [修改指定文件名称](#修改指定文件名称)
  - [获取当前使用的铃声信息](#获取当前使用的铃声信息)
  - [设置当前使用的铃声信息](#设置当前使用的铃声信息)
  - [获取离线语音信息](#获取离线语音信息)
  - [设置设备授权码](#设置设备授权码)
  - [唤起手表艾闪渠道Agent付费二维码界面](#唤起手表艾闪渠道agent付费二维码界面)
  - [获取鼾宝信息](#获取鼾宝信息)
  - [设置鼾宝信息](#设置鼾宝信息)
  - [获取鼾宝震动记录](#获取鼾宝震动记录)
  - [获取所有 NFC 卡片](#获取所有-nfc-卡片)
  - [获取 NFC 已激活的卡片](#获取-nfc-已激活的卡片)
  - [创建 NFC 复制卡](#创建-nfc-复制卡)
  - [设置 NFC 复制卡信息](#设置-nfc-复制卡信息)
  - [激活 NFC 卡片](#激活-nfc-卡片)
  - [修改 NFC 卡片](#修改-nfc-卡片)
  - [创建 NFC 空白卡](#创建-nfc-空白卡)
  - [禁用当前 NFC 卡片](#禁用当前-nfc-卡片)
  - [删除所有 NFC 卡片](#删除所有-nfc-卡片)
  - [删除 NFC 卡片](#删除-nfc-卡片)
  - [读取 NFC 卡片数据](#读取-nfc-卡片数据)
  - [设置手表 NFC 进入读卡模式](#设置手表-nfc-进入读卡模式)
  - [读取 NFC 秘钥的基础数据（待远程破解）](#读取-nfc-秘钥的基础数据待远程破解)
  - [设置 NFC 秘钥数据（已远程破解）](#设置-nfc-秘钥数据已远程破解)
  - [获取血压私人模式](#获取血压私人模式)
  - [设置血压私人模式](#设置血压私人模式)
  - [获取血液成分私人模式](#获取血液成分私人模式)
  - [设置血液成分私人模式](#设置血液成分私人模式)
  - [获取血糖私人模式](#获取血糖私人模式)
  - [设置血糖私人模式](#设置血糖私人模式)

  </details>

- [获取流数据API（FBAtCommand）](#获取流数据apifbatcommand)
  - [接收实时数据流](#接收实时数据流)
  - [接收实时游戏数据流](#接收实时游戏数据流)
- [OTA工具API（FBBluetoothOTA）](#ota工具apifbbluetoothota)
  - [属性](#属性-1)
  - [传入不同的OTAType进行OTA数据同步](#传入不同的otatype进行ota数据同步)
- [数据处理工具API（FBCustomDataTools）](#数据处理工具apifbcustomdatatools)
  <details><summary>展开 13 项</summary>

  - [生成自定义表盘bin文件数据](#生成自定义表盘bin文件数据)
  - [视频转码、创建GIF图、获取视频首帧图片](#视频转码创建gif图获取视频首帧图片)
  - [音频PCM格式转换成MP3格式](#音频pcm格式转换成mp3格式)
  - [TXT电子书UTF8编码](#txt电子书utf8编码)
  - [检查多项目自定义表盘空间是否足够](#检查多项目自定义表盘空间是否足够)
  - [单个组件中的控件数量](#单个组件中的控件数量)
  - [所有组件中的控件数量](#所有组件中的控件数量)
  - [生成多项目自定义表盘bin文件数据](#生成多项目自定义表盘bin文件数据)
  - [多个运动类型Bin文件压缩合并成一个Bin文件](#多个运动类型bin文件压缩合并成一个bin文件)
  - [生成AGPS星历bin文件数据（多个星历Bin文件合并成一个Bin文件）](#生成agps星历bin文件数据多个星历bin文件合并成一个bin文件)
  - [OTA文件增加文件信息（仅用于海思芯片方案）](#ota文件增加文件信息仅用于海思芯片方案)
  - [处理图片](#处理图片)
  - [NFC破解](#nfc破解)

  </details>

- [支付卡片API（FBPayCommand）](#支付卡片apifbpaycommand)
  <details><summary>展开 10 项</summary>

  - [使用前准备](#使用前准备)
  - [调用顺序](#调用顺序)
  - [错误码](#错误码)
  - [1. 监听与系统回调](#1-监听与系统回调)
  - [2. 登录](#2-登录)
  - [3. 卡片列表](#3-卡片列表)
  - [4. 支付密码](#4-支付密码)
  - [5. 添卡](#5-添卡)
  - [6. 卡片管理](#6-卡片管理)
  - [7. 解除关联与退出](#7-解除关联与退出)

  </details>

- [百度/AI相关API（FBBaiduCloudKit）](#百度ai相关apifbbaiducloudkit)
  <details><summary>展开 7 项</summary>

  - [属性](#属性-2)
  - [请求打开JS百度导航应用](#请求打开js百度导航应用)
  - [请求同步JS百度导航数据](#请求同步js百度导航数据)
  - [设备录音PCM数据回调](#设备录音pcm数据回调)
  - [设备动作类型回调](#设备动作类型回调)
  - [通知手表APP前后台状态、网络状态变更](#通知手表app前后台状态网络状态变更)
  - [请求同步数据至设备](#请求同步数据至设备)

  </details>

- [错误码枚举定义 FB_RET_CMD](#错误码枚举定义-fb_ret_cmd)
- [运动模式枚举定义 FB_MOTIONMODE](#运动模式枚举定义-fb_motionmode)

## 更新记录

| 版本号 | 发布日期 | 更新内容 | 备注 |
| :--- | :--- | :--- | :--- |
| V4.0.0 | 2026-12-29 | 1. 最低系统版本要求 iOS 16.0 及以上<br>2. 支持分模块集成：Core、RTK、HS、Pay 可单独安装，见「导入SDK」<br>3. 新增 支付卡片 功能模块，详见 FBPayCommand / FBPayCard<br>4. FBFirmwareVersionObject 新增标志位：是否支持英飞凌钱包支付 supportInfineonWalletPayment | Build 20261229001 |
| V3.3.7 | 2026-04-22 | 1. 睡眠状态记录（增加静息心率，仅部分设备支持） FBSleepStatusRecordModel<br>2. 修复海拔数值解析 |  |
| V3.3.6 | 2026-04-03 | 1. 兼容 RTK OTA 升级 |  |
| V3.3.5 | 2026-02-05 | 1. 生成自定义表盘返回参数由NSData改为FBCustomDialResult<br>2. Swift5 |  |
| V3.3.4 | 2025-12-10 | 1. 设置设备震动一次（增加震动等级） （FBAtCommand）fbSetDeviceVibrateOnceWithLevel:withBlock:<br>2. 鼾宝震动记录（增加佩戴状态，震动等级） （FBSnoreRecordModel）<br>3. 过滤鼾宝无效记录 |  |
| V3.3.3 | 2025-10-13 | 1. 设置设备震动一次 （FBAtCommand）fbSetDeviceVibrateOnceWithBlock: |  |
| V3.3.2 | 2025-09-13 | 1. 鼾宝震动记录增加血氧值 |  |
| V3.3.1 | 2025-09-05 | 1. 剔除部分依赖库 |  |
| V3.3.0 | 2025-08-14 | 1. FB_OTANOTIFICATION 新增类型:<br>&emsp;FB_OTANotification_DynamicClockDial_0<br>&emsp;FB_OTANotification_DynamicClockDial_1<br>&emsp;FB_OTANotification_CustomClockDial_AI<br>&emsp;FB_OTANotification_WeChatAvatar_Image<br>&emsp;FB_OTANotification_WeChat_Voice<br>2. FBFirmwareVersionObject 新增标志位:<br>&emsp;是否支持艾闪会议纪要二维码付款提示<br>&emsp;是否支持区分AI表盘和相册表盘<br>&emsp;是否支持消息bit位扩充<br>&emsp;是否支持NFC<br>&emsp;是否支持气压<br>&emsp;是否支持微信<br>&emsp;是否支持血液成份<br>&emsp;是否支持血糖<br>&emsp;是否支持日常血液成份检测开关控制<br>&emsp;是否支持日常血糖检测开关控制<br>&emsp;是否支持血液成份私人模式<br>&emsp;是否支持血糖私人模式<br>&emsp;是否支持血压私人模式<br>3. FBMessageModel类新增消息类型开关<br>&emsp;Postal<br>&emsp;Drive<br>&emsp;Prime Video<br>&emsp;Slack<br>&emsp;Spotify<br>&emsp;Uber<br>&emsp;Wynk Music<br>&emsp;Yahoo Mail<br>4. 8773自定义表盘图片资源size自适应缩放<br>5. EM_FUNC_SWITCH 新增类型:<br>&emsp;FS_NFC_REQUEST_NOTIFY(54)<br>&emsp;FS_AIR_PRESSURE_REQUEST(56)<br>&emsp;FS_NFC_R_START_NOTIFY(57)<br>&emsp;FS_NFC_R_FAILURE_NOTIFY(58)<br>&emsp;FS_NFC_R_SUCCESS_NOTIFY(59)<br>&emsp;FS_TIMING_BG_WARN(60)<br>&emsp;FS_TIMING_BC_WARN(61)<br>6. 新增NFC相关协议 （FBBgCommand）NFC...<br>7. 新增支持NFC破解算法 （FBCustomDataTools）nfcCrackingInputData:callback: 依赖slm_remote_iOS.framework<br>8. 新增气压校准协议 （FBAtCommand）fbAirPressureCalibration:withBlock:<br>9. 新增血糖相关协议 （FBBgCommand）BloodGlucose...<br>10. 新增血液成份相关协议 （FBBgCommand）BloodComponent...<br>11. 新增支持微信回复 (FBBaiduCloudKit) requestWeChatAuthenticationWithMac: 每次连接成功需要调用一次鉴权，其他的由SDK内部自动管理，依赖ChatEmpowerSDK.framework、Starscream.framework、SILKDecoder.framework<br>12. 新增 定时血糖检测开关设置协议 （FBAtCommand）fbTimingBloodGlucoseDetectionSwitchData:withBlock:<br>13. 新增 定时血液成份检测开关设置协议 （FBAtCommand）fbTimingBloodComponentDetectionSwitchData:withBlock:<br>14. 新增依赖 Google的Protocol Buffers数据序列化与反序列化 |  |
| V3.2.9 | 2025-06-18 | 1. 基于Xcode16.4编译以支持Swift6.1<br>2. RTK8773自定义表盘主背景由ARGB8565变更为RGB565<br>3. 新增唤起手表艾闪渠道Agent付费二维码界面 （FBBgCommand）fbBringsPaymentQRCodeWithUserid:withBlock:<br>4. 新增获取鼾宝信息 （FBBgCommand）fbGetSnoreWithBlock:<br>5. 新增设置鼾宝信息 （FBBgCommand）fbSetSnoreWithModel:withBlock:<br>6. 获取鼾宝震动记录 （FBBgCommand）fbGetSnoreRecordWithBlock: |  |
| V3.2.8 | 2025-05-16 | 1. 新增获取会议纪要列表 （FBBgCommand）fbGetListFileInfoWithType:withBlock:<br>2. 新增读取文件，支持断点续传 （FBBgCommand）fbReadFileDataName:resumeOffset:withBlock:<br>3. 新增修改指定文件名称 （FBBgCommand）fbSetFileDataName:replaceName:withBlock:<br>4. FB_OTANOTIFICATION 新增类型:<br>&emsp;FB_OTANotification_Download_Meeting<br>&emsp;FB_OTANotification_Album_Image<br>&emsp;FB_OTANotification_Avatar_Image<br>5. EM_FUNC_SWITCH 新增类型:<br>&emsp;FS_WEATHER_REQUEST_NOTIFY(53)<br>&emsp;FS_EXIT_GAME_NOTIFY(55)<br>6. 新增游戏(启动/关闭) （FBAtCommand）fbSetGameStart:withGameId:withBlock:<br>7. 新增游戏数据流 （FBAtCommand）fbGameStreamDataHandlerWithBlock:<br>8. 优化已知问题 |  |
| V3.2.7 | 2025-03-21 | 1. 新增支持获取、监听指令队列状态 FBBluetoothManager.h<br>2. 增加游泳运动记录更多详细数据 FBSportCaculateModel.h 和 FBRecordDetailsModel.h<br>3. 优化.txt文件编解码 （FBCustomDataTools）fbHandleEBookUTF8EncodingWithFilePath:callback:<br>4. EM_FUNC_SWITCH 新增类型:<br>&emsp;FS_DATA_SYNC_NOTIFY(51)<br>5. 新增获取离线语音信息 （FBBgCommand）fbGetOfflineVoiceInfoWithBlock:<br>6. 新增获取内置表盘开关掩码 （FBAtCommand）fbGetDialSwitchMaskWithBlock:<br>7. 新增设置内置表盘开关掩码 （FBAtCommand）fbSetDialSwitchMask:withBlock:<br>8. FB_OTANOTIFICATION 新增类型:<br>&emsp;FB_OTANotification_OfflineVoice_Package<br>9. 支持瑞昱RTK语音相关功能SDK<br>10. 支持音频格式opus解码pcm<br>11. 兼容 Swift 6<br>12. 优化已知问题 |  |
| V3.2.6 | 2025-01-17 | 1. ⚠️Fission_Sdk_iOS.framework最低系统版本要求 iOS13.0及以上<br>2. FBFirmwareVersionObject 新增标志位:<br>&emsp;是否支持音量增益补偿<br>&emsp;是否支持JSI通道<br>&emsp;NandFlashID<br>&emsp;NorFlashID<br>&emsp;是否支持离线语音<br>3. 新增"设置音量增益补偿"协议（FBAtCommand）fbSetVolumeGainData:withBlock:<br>4. 星历文件支持合成包同步<br>5. 支持双精度经纬度<br>6. 支持瑞昱8773 Chat/AI功能<br>7. 修复视频转码失败问题<br>8. 新增"GPS运动参数设定 (兼容运动定位记录数据双精度)"（FBAtCommand）fbSettingsGPSSportsParameterWithBlock:<br>9. 新增兼容固件bug，该值真实反馈是否支持JSI通道（FBBaiduCloudKit.sharedInstance.allowUsingJSI）YES支持<br>10. 新增是否使用新的JSI通道，该值真实反馈是否走JSI通道进行数传（FBBaiduCloudKit.sharedInstance.usingJSI）YES使用JSI通道<br>11. 新增"设置设备授权码"协议（FBBgCommand）fbSetDeviceAuthCodeWithList:withBlock:<br>12. 新增"设置离线语音唤醒开关状态"协议（FBAtCommand）fbSetOfflineVoiceData:withBlock:<br>13. 新增"设置手电筒开关状态"协议（FBAtCommand）fbSetFlashlightData:withBlock:<br>14. 变更"恢复出厂设置"协议（FBAtCommand）fbUpResetDeviceDataWithShutdown:withBlock:<br>15. EM_FUNC_SWITCH 新增类型:<br>&emsp;FS_OFFLINEVOICE_AUTH_NOTIFY(48)<br>&emsp;FS_OFFLINEVOICE_WARN_NOTIFY(49)<br>16. 修复已知自定义表盘问题<br>17. 优化连接超时问题<br>18. 优化数据解析 |  |
| V3.2.5 | 2024-11-06 | 1. 新增"读取指定路径下的某个文件数据"协议（FBBgCommand）fbReadDataFileWithPaths:withBlock:<br>2. FBFirmwareVersionObject 新增标志位:<br>&emsp;是否支持读取系统日志<br>&emsp;是否支持星历文件合成包<br>3. 修复已知的概率crash问题<br>4. 其他已知问题优化 |  |
| V3.2.4 | 2024-09-30 | 1. 新增推送消息提示铃声、来电铃声、闹钟铃声（仅部分手表支持: 支持铃声推送个数）<br>2. 修改"获取列表文件信息"协议（FBBgCommand）fbGetListFileInfoWithType:withBlock:<br>3. 修改"删除列表文件信息"协议（FBBgCommand）fbDeleteListFileInfoWithType:withList:withBlock:<br>4. 新增"获取当前使用的铃声信息"协议（FBBgCommand）fbGetCurrentRingtoneInfoWithBlock:<br>5. 新增"设置当前使用的铃声信息"协议（FBBgCommand）fbSetCurrentRingtoneInfoWithList:withBlock:<br>6. "功能开关状态同步"协议支持的类型更新<br>7. 其他已知问题优化 |  |
| V3.2.3 | 2024-09-20 | 1. 新增推送电子书、视频、音频（仅部分手表支持: 支持多媒体空间）<br>2. 新增"获取电子书列表文件信息"协议（FBBgCommand）fbGetEBookListFileInforWithBlock:<br>3. 新增"获取视频列表文件信息"协议（FBBgCommand）fbGetVideoListFileInforWithBlock:<br>4. 新增"获取音频列表文件信息"协议（FBBgCommand）fbGetAudioListFileInforWithBlock:<br>5. 新增"删除电子书列表文件信息"协议（FBBgCommand）fbDeleteEBookListFileInfor:withBlock:<br>6. 新增"删除视频列表文件信息"协议（FBBgCommand）fbDeleteVideoListFileInfor:withBlock:<br>7. 新增"删除音频列表文件信息"协议（FBBgCommand）fbDeleteAudioListFileInfor:withBlock:<br>8. 新增"正在同步数据，请稍后重试..."错误码FB_SYNCHRONIZING_DATA_TRY_AGAIN_LATER<br>9. 修改"获取指定记录和报告"协议，支持使用不同请求时间、返回总进度（FBBgCommand）fbGetSpecialRecordsAndReportsDataWithType:withBlock:<br>10. 优化数据解析性能问题 |  |
| V3.2.2 | 2024-08-22 | 1. ⚠️Fission_Sdk_iOS.framework最低系统版本要求由 iOS10.0+ 提高至 iOS12.1+<br>2. ⚠️不再支持x86_64(模拟器)。新增Framework库依赖:<br>&emsp;SCompressLib.framework<br>&emsp;MagicTool.framework<br>&emsp;Starscream.framework<br>&emsp;ffmpegKit-kit @link https://github.com/arthenica/ffmpeg-kit (参考pod 'ffmpeg-kit-ios-full', '~> 6.0' 最低系统版本要求12.1)<br>3. 新增运动类型: 141-151<br>4. FBFirmwareVersionObject 新增标志位:<br>&emsp;是否支持PATCH版本字段<br>&emsp;是否支持日程功能<br>&emsp;是否支持紧急联系人（SOS）<br>&emsp;是否支持今日天气显示城市名称<br>&emsp;是否支持JS应用<br>&emsp;支持常用联系人设置的个数<br>&emsp;支持紧急联系人设置的个数<br>&emsp;是否支持今日天气显示城市名称<br>&emsp;是否支持JS应用<br>&emsp;是否支持多媒体空间<br>&emsp;是否支持视频表盘<br>5. 新增"获取未使用的 日程信息 ID"协议（FBAtCommand）fbGetUnusedScheduleIDWithBlock:<br>6. 新增"获取日程信息"协议（FBBgCommand）fbGetScheduleInforWithBlock:<br>7. 新增"设置日程信息"协议（FBBgCommand）fbSetSchedulenforWithScheduleModel:withRemoved:withBlock:<br>8. 新增"获取紧急联系人信息"协议（FBBgCommand）fbGetEmergencyContactListWithBlock:<br>9. 新增"设置紧急联系人信息"协议（FBBgCommand）fbSetEmergencyContactListWithModel:withBlock:<br>10. 优化运动记录数据排序问题<br>11. 优化海思芯片OTA方案<br>12. 新增"OTA文件增加文件信息"（FBCustomDataTools）createFileName:withFileData:withOTAType:方法，当前此方法仅用于海思芯片方案<br>13. 自定义表盘兼容海思芯片方案，支持自定义视频表盘（FBCustomDataTools）fbGenerateCustomDialBinFileDataWithDialModel:<br>14. 支持百度相关: 语音识别、文字翻译、文心一言、文字生成语音、百度导航（文字导航）。详见 FBBaiduCloudKit 类<br>15. 支持系统麦克风的调用封装。详见 FBAudioRecorder 类。注意需要在 Info.plist 中添加 NSMicrophoneUsageDescription 权限<br>16. 新增"获取系统空间使用信息"协议（FBBgCommand）fbGetSystemSpaceUsageInforWithBlock:<br>17. 新增"获取表盘列表文件信息"协议（FBBgCommand）fbGetDialListFileInforWithBlock:<br>18. 新增"获取JS应用列表文件信息"协议（FBBgCommand）fbGetJsAppListFileInforWithBlock:<br>19. 新增"删除表盘列表文件信息"协议（FBBgCommand）fbDeleteDialListFileInfor:withBlock:<br>20. 新增"删除JS应用列表文件信息"协议（FBBgCommand）fbDeleteJsAppListFileInfor:withBlock:<br>21. 支持【支付宝】【乘车码】功能，SDK内部处理，外部无需任何调用<br>22. 新增支持瑞昱8773芯片<br>23. 优化自定义表盘图片抗锯齿<br>24. 优化已知问题 |  |
| V3.2.1 | 2024-01-22 | 1. 新增生成AGPS星历bin文件数据（FBCustomDataTools）fbGenerateAGPSEphemerisBinFileDataWithModel:<br>2. 适配兼容新协议版本的数据格式解析<br>3. FBFirmwareVersionObject 新增标志位:<br>&emsp;芯片厂商类型 (瑞昱、海思)<br>4. 不同芯片类型使用不同的OTA方法 (SDK内部已做区分，FBBluetoothOTA传入对应的otaType即可)<br>5. qz压缩算法增加crc校验和，以及其他优化<br>6. 优化已知问题 |  |
| V3.2.0 | 2023-12-15 | 1. 定位记录详情增加 公/英里 里程点<br>2. 修改翻译<br>3. 优化已知问题 |  |
| V3.1.9 | 2023-11-28 | 1. 优化绑定密钥缓存逻辑 |  |
| V3.1.8 | 2023-11-16 | 1. FBMacro.h调整枚举声明方式<br>2. 广播信息优化<br>3. OTA进度回调优化<br>4. 时间格式转换优化<br>5. 断开连接同时是否清除连接历史记录 disconnectPeripheralAndClearHistory:<br>6. 其他已知问题的优化 |  |
| V3.1.7 | 2023-10-10 | 1. FBFirmwareVersionObject 新增标志位:<br>&emsp;是否支持静息心率<br>&emsp;是否支持AGPS定位<br>2. 修复"获取运动定位记录"协议已知错误问题（FBBgCommand）fbGetMotionLocationRecordDataStartTime: forEndTime: withBlock: |  |
| V3.1.6 | 2023-08-24 | 1. EM_FUNC_SWITCH 新增类型:<br>&emsp;FS_AGPS_LOCATION_REQUEST(35)<br>&emsp;FS_AGPS_DATA_REQUEST(36)<br>2. FB_OTANOTIFICATION 新增OTA通知类型:<br>&emsp;FB_OTANotification_AGPS_Package(30)<br>3. 新增"推送AGPS位置基础信息(经纬度UTC)"协议（FBBgCommand）fbPushAGPSLocationInformation: withBlock:<br>4. 新增"同步AGPS定位数据"协议（FBBgCommand）fbSynchronizeAGPSPositioningData: withBlock:<br>5. FB_MOTIONMODE 新增运动类型:<br>&emsp;沙滩排球(140)<br>6. FB_LANGUAGES 新增语言类型:<br>&emsp;FB_SDK_ms(29)<br>&emsp;FB_SDK_sk(30)<br>&emsp;FB_SDK_my(31)<br>&emsp;FB_SDK_da(32)<br>6. SDK同时支持 真机、模拟器 编译运行（注意：模拟器无法使用蓝牙） |  |
| V3.1.5 | 2023-07-18 | 1. 修复"设置/获取 个人用户信息"协议已知错误问题<br>2. 新增"读取片外 flash 空间数据"协议，用于获取设备意外重启信息，供固件分析问题（FBBgCommand）fbReadOffChipFlashWithAddress: withLength: withBlock:<br>3. FBFirmwareVersionObject 新增:<br>&emsp;适配号，长整形（部分手表支持）Hardfault信息空间地址<br>&emsp;Hardfault信息空间尺寸<br>&emsp;系统参数空间地址<br>&emsp;系统参数空间尺寸<br>&emsp;是否支持带适配号验证的OTA通知指令<br>&emsp;是否支持hardfault信息和系統参数读取<br>&emsp;是否支持表盘CRC校验<br>4. EM_FUNC_SWITCH 新增类型:<br>&emsp;FS_TIMING_BP_WARN(33)<br>&emsp;FS_DEVICE_EXCEPTION_WARN(34)<br>5. 新增表盘数据校验（UTC或CRC）<br>6. 原厂OTA SDK更新至v1.4.9版本（RTKOTASDK.framework、RTKLEFoundation.framework）修改多包OTA文件顺序<br>7. FBTypeRecordModel 记录生成周期 参数名由原先 createTimes 改为 recordingCycle，避免歧义，并且单位统一为秒；新增参数<br>8. FBRecordDetailsModel 运动详情记录新增参数 一公里用时（一公里配速，单位秒）KilometerPace，一英里用时（一英里配速，单位秒）MilePace，仅部分设备支持，具体根据参数 记录格式定义（recordDefinition）而定<br>9. 自定义表盘抗锯齿切图更新<br>10. 优化记录/报告排序及其他已知问题 |  |
| V3.1.4 | 2023-05-18 | 1. 优化已知问题<br>2. 新增"自定义表盘支持抗锯齿"处理<br>3. FBFirmwareVersionObject 新增配置:<br>&emsp;是否支持系统功能开关的设定和获取大数据指令（0252H / 0352H）<br>&emsp;是否支持零星小睡<br>&emsp;是否支持自定义表盘抗锯齿<br>4. 新增尼泊尔语<br>5. 新增乌克兰语<br>6. 报告/记录 按时间戳由小到大排序<br>7. 广播信息中设配号兼容 |  |
| V3.1.3 | 2023-04-12 | 1. 新增"设备确认被找到"协议（FBAtCommand）fbUpDeviceConfirmedFoundDataWithBlock:<br>2. 新增"获取系统功能开关信息"协议（FBBgCommand）fbGetSystemFunctionSwitchInformationWithBlock:<br>3. 新增"设置系统功能开关信息"协议（FBBgCommand）fbSetSystemFunctionSwitchInformation: withBlock:<br>4. FBFirmwareVersionObject 新增配置:<br>&emsp;是否支持日常心率检测开关控制<br>&emsp;是否支持日常血氧检测开关控制<br>&emsp;是否支持日常血压检测开关控制<br>&emsp;是否支持日常精神压力检测开关控制<br>5. 新增二进制数据埋点log完整解析<br>6. OTA新增错误状态 FB_OTANotification_ERROR_Busy_Sport: 设备处于运动中，请结束运动后重试...<br>7. 修正"界面跳转测试"协议错误（FBAtCommand）fbUpInterfaceJumpTestCode: |  |
| V3.1.2 | 2023-04-03 | 1. 新增图片资源，自定义表盘，不同分辨率使用不同大小的切图 |  |
| V3.1.1 | 2023-03-29 | 1. 优化内部压缩算法<br>2. 修复"获取设备硬件信息"结构体版本错误问题<br>2. 新增"获取设备绑定状态"协议（FBAtCommand）fbGetBindingStatusRequestWithBlock:<br>3. 新增"获取当前运动状态"协议（FBAtCommand）fbGetCurrentExerciseStateStatusWithBlock: |  |
| V3.1.0 | 2023-03-24 | 1. FB_OTANOTIFICATION 新增OTA通知类型:<br>&emsp;FB_OTANotification_Multi_Dial_Built_in(200)<br>&emsp;FB_OTANotification_Multi_Sport_Built_in(201)<br>2. FBCustomDataTools「多个运动类型Bin文件压缩合并成一个Bin文件」压缩算法API调整（2048或4096）<br>3. 新增"获取设备运动类型列表"协议（FBBgCommand）fbGetListOfDeviceMotionTypesWithBlock:<br>4. 原厂OTA SDK更新: RTKOTASDK.framework |  |
| V3.0.9 | 2023-03-01 | 1. FBFirmwareVersionObject 新增配置:<br>&emsp;是否支持一次性推送多种运动模式<br>&emsp;支持一次性推送多种运动模式的个数，0不支持<br>2. 新增一次性推送多种运动模式协议<br>3. FB_OTANOTIFICATION 新增OTA通知类型:<br>&emsp;FB_OTANotification_Multi_Sport(9)<br>4. FBCustomDataTools 新增「多个运动类型Bin文件压缩合并成一个Bin文件」，配合「一次性推送多种运动模式」使用<br>5. FBBluetoothOTA 新增进度模型 FBProgressModel，兼容一个bin文件包含多个包时的升级进度问题<br>6. 修正部分地区使用冬/夏令时，时区无法设置导致时间错误问题<br>7. 绑定设备请求可传入Mac地址，但是建议传nil，SDK内部会为你管理绑定密钥<br>8. GPS运动控制增加错误码 FB_GPS_MOTION_STATE_NONE 本地无此运动信息<br>9. 优化搜索设备，使用数据模型 FBPeripheralModel<br>10. FB_MOTIONMODE 新增运动类型:<br>&emsp;法国式拳击(139) |  |
| V3.0.8 | 2023-02-11 | 1. 绑定请求超时时长由30s延长至60s<br>2. 新增获取设备log数据协议 |  |
| V3.0.7 | 2023-02-09 | 1. 优化设备搜索性能<br>2. 优化数据发送间隔<br>3. 新增"确认手机被找到"协议（FBAtCommand）fbUpPhoneConfirmedFoundDataWithBlock: |  |
| V3.0.6 | 2023-02-02 | 1. 修正set心率异常提醒参数合法性判断 |  |
| V3.0.5 | 2023-01-30 | 1. 修正获取血压记录协议<br>2. 新增获取运动高频心率记录(1秒1次)<br>3. 新增获取精神压力协议<br>4. 兼容获取手动测量记录协议<br>5. FBFirmwareVersionObject 新增配置<br>6. 自动同步系统时间（同步UTC时间 + 设置时区）、获取 运动统计报告+运动详情纪录<br>7. FB_RECORDTYPE 新增类型<br>8. FB_MULTIPLERECORDREPORTS 新增类型 |  |
| V3.0.4 | 2023-01-05 | 1. 新增get、set通话音频开关协议<br>2. 新增get、set多媒体音频开关协议<br>3. EM_FUNC_SWITCH 新增类型 |  |
| V3.0.3 | 2022-12-30 | 1. 新增定时心率、定时血氧、定时精神压力 检测开关设置协议<br>2. FBMessageModel 新增消息推送类型<br>3. FB_MOTIONMODE 新增运动类型 |  |
| V3.0.2 | 2022-12-14 | 1. 优化OTA通知问题<br>2. GPS运动互联控制增加 确认/取消 指令 |  |
| V3.0.1 | 2022-11-19 | 1. 广播信息解析：适配号兼容<br>2. 新增印地语、孟加拉语、乌尔都语、波斯语<br>3. 新增获取精神压力记录协议、血压协议暂不可用 |  |
| V3.0.0 | 2022-07-15 | 1. 优化已知问题<br>2. 重构block回调方式，修复block回调异常问题 |  |
| V2.0.0 | 2022-04-14 | 1. 优化已知问题<br>2. AT指令回调数据类型由NSDictionary字典转换为使用对象模型，详见各回调block<br>3. 增加自定义表盘压缩算法协议 |  |
| V1.0.0 | 2020-12-31 | &emsp;定义SDK基础架构，以及功能api接口，具体分为四类：<br>1. 蓝牙管理器（FBBluetoothManager）<br>2. AT协议指令集（FBAtCommand）<br>3. BG协议指令集（FBBgCommand）<br>4. OTA管理器（FBBluetoothOTA） | 首次发版 |

> 旧版本记录中的方法名为当时的名称，部分已更名或移除，请以下文各章节为准。

## 环境要求

- iOS 16.0 及以上操作系统
- 仅支持真机（arm64），不支持模拟器
- ARC
- 依赖 `CoreBluetooth.framework`、`Protobuf`（`~> 3.29`，CocoaPods 会自动安装）

## 导入SDK

SDK 分为以下模块，RTK、HS、Pay 均包含 Core：

| 模块 | 说明 | 默认安装 |
| :--- | :--- | :---: |
| Core | 基础模块：蓝牙连接、AT/BG 指令、OTA 管理 | ✅ |
| RTK | 瑞昱芯片：原厂 OTA、表盘 RLE 压缩、语音 | ✅ |
| HS | 海思芯片：表盘压缩、opus；以及 FFmpeg 音视频转码、NFC 破解 | ✅ |
| Pay | 支付卡片（英飞凌 Secora），需要 Firebase，由 App 自行安装，见[支付卡片API](#支付卡片apifbpaycommand) |  |

SDK 仅支持通过 CocoaPods 安装。

1、在 `Podfile` 中添加以下内容。默认安装 Core + RTK + HS：

```ruby
platform :ios, '16.0'

target 'YourApp' do
  use_frameworks!

  pod 'Fission_Sdk_iOS', :git => 'https://github.com/linwear/Fission_Sdk_iOS.git'
end
```

> ⚠️ 必须开启 `use_frameworks!`。SDK 依赖动态库形式的 Protobuf，否则启动时会报错 `Library not loaded: @rpath/Protobuf.framework/Protobuf`。

也可以只安装需要的模块，用以下内容替换上面的 `pod` 一行：

```ruby
# 仅 Core 基础模块
pod 'Fission_Sdk_iOS/Core', :git => 'https://github.com/linwear/Fission_Sdk_iOS.git'

# RTK 模块（包含Core基础）
pod 'Fission_Sdk_iOS/RTK', :git => 'https://github.com/linwear/Fission_Sdk_iOS.git'

# HS 模块（包含Core基础）
pod 'Fission_Sdk_iOS/HS', :git => 'https://github.com/linwear/Fission_Sdk_iOS.git'
```

需要支付卡片时，再加上 Pay 模块。Firebase 由 App 自行安装，可用 CocoaPods，或官方推荐的 Swift Package Manager：

```ruby
pod 'Fission_Sdk_iOS/Pay', :git => 'https://github.com/linwear/Fission_Sdk_iOS.git'
# CocoaPods 安装 Firebase：
pod 'Firebase/Core'
pod 'Firebase/Messaging'
```

Swift Package Manager：Xcode 中 `File > Add Package Dependencies`，仓库 `https://github.com/firebase/firebase-ios-sdk`，勾选 `FirebaseCore` 和 `FirebaseMessaging`。详见 [Firebase 接入说明](https://firebase.google.com/docs/ios/setup)。

2、运行 `pod install`，然后打开生成的 `.xcworkspace`。

### 检查模块是否已集成

未集成对应模块时，相关功能不可用，可以提前用以下函数判断：

```objective-c
// RTK 模块｜RTK module
BOOL FBSDKIsRTKOTAAvailable(void);

// HS 模块｜HS module
BOOL FBSDKIsHSCompressAvailable(void);

// Pay 模块｜Pay module
BOOL FBSDKIsPayAvailable(void);
```

## 设置蓝牙后台模式

后台运行模式，开启以下 Background Modes：

- `Uses Bluetooth LE accessories`

![Background Modes](Resources/007.png)

## 设置隐私权限

隐私数据使用说明，iOS需要app对使用的隐私数据提供可视化的文字说明描述，否则app无法启动，需要在 info plist 中添加以下使用描述：

- `Privacy - Bluetooth Peripheral Usage Description`
- `Privacy - Bluetooth Always Usage Description`
- `Privacy - Microphone Usage Description`（使用手机录音时需要，如 AI 语音）

![Privacy](Resources/008.png)

## 开始使用，导入头文件

由于SDK使用Objective-C与Swift混合开发。如果你的项目没有自动生成桥接头文件（Bridging Header），请手动创建一个。这里不对Bridging Header做过多叙述。

在使用SDK接口的源代码中，引入头文件即可使用相关API：

```objective-c
#import <Fission_Sdk_iOS/Fission_Sdk_iOS.h>
```

SDK 主要包含以下几类接口：

| 类 | 说明 |
| :--- | :--- |
| [`FBBluetoothManager`](#蓝牙管理器apifbbluetoothmanager) | 蓝牙管理器：扫描、连接、断开、状态监听 |
| [`FBAtCommand`](#基础控制与查询apifbatcommand) | AT指令集：基础控制与查询 |
| [`FBBgCommand`](#记录报告同步apifbbgcommand) | BG指令集：记录、报告等大数据 |
| [`FBBluetoothOTA`](#ota工具apifbbluetoothota) | OTA管理器：固件升级、在线表盘、自定义表盘、运动推送等，通过 `FB_OTANOTIFICATION` 参数区分类型 |
| [`FBCustomDataTools`](#数据处理工具apifbcustomdatatools) | 数据处理工具：生成表盘、运动、星历等 bin 文件 |
| [`FBPayCommand`](#支付卡片apifbpaycommand) | 支付卡片（Pay 模块） |
| [`FBBaiduCloudKit`](#百度ai相关apifbbaiducloudkit) | 百度导航、AI 语音 |

**代码示例1，初始化蓝牙管理器，设置回调监听：**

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

**代码示例2，扫描并连接设备：**

```objective-c
// 开始扫描｜Start scanning
[FBBluetoothManager.sharedInstance scanForPeripherals];

// 连接扫描到的设备｜Connect to a device that was found
[FBBluetoothManager.sharedInstance cancelScan];
[FBBluetoothManager.sharedInstance connectToPeripheral:peripheralModel.peripheral];
```

**代码示例3，请求绑定设备：**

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

**代码示例4，请求设备硬件信息：**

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

**代码示例5，固件升级：**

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

**代码示例6，生成并推送自定义表盘：**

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

完整用法请参考示例工程 `Example Demo`。

## 固定流程说明

```mermaid
flowchart TD
    A[发起连接] --> B{连接结果}
    B -- 失败 --> X[根据自身业务处理]
    B -- 成功 --> C[请求绑定设备]
    C --> D{绑定结果}
    D -- 失败 --> X
    D -- 成功 --> E[请求获取设备硬件信息]
    E --> F{获取结果}
    F -- 失败 --> X
    F -- 成功 --> G[完成：根据自身业务需求调用其他接口，如同步时间]
```

1. 发起连接
2. 连接成功，请求绑定设备
3. 绑定设备成功，请求获取设备硬件信息
4. 设备硬件信息请求成功，开始根据自身业务需求，调用其他协议接口

> Note：SDK底层部分功能处理依赖【设备硬件信息】，硬件功能相关信息 `FBAllConfigObject.firmwareConfig` 详见[设备功能标志位（`FBFirmwareVersionObject`）](#设备功能标志位fbfirmwareversionobject)。

## 蓝牙管理器API（FBBluetoothManager）

通过 `FBBluetoothManager.sharedInstance` 使用。

### 属性

| 属性 | 类型 | 说明 |
| :--- | :--- | :--- |
| `SDK_Language` | `FB_LANGUAGES` | SDK语言设置，默认跟随系统语言 |
| `FB_MTU` | `NSInteger` | MTU值，蓝牙连接成功后由设备与手机自动确认，默认初始化20（只读） |
| `protocolVersion` | `NSInteger` | 当前协议版本号（只读） |
| `isAutoReconnect` | `BOOL` | 断开是否自动重连，默认YES |
| `connect_readyTimedOut` | `uint8_t` | 连接设备、初始化超时时间（单位秒），至少90，默认90 |
| `sendTimerOut` | `uint8_t` | at指令、bg指令响应超时（单位秒），至少10，默认10 |
| `debugging` | `BOOL` | 调试模式（默认YES，即输出日志记录）。如需接收日志信息请实现监听方法 `[NSNotificationCenter.defaultCenter addObserver:self selector:@selector(logOutput:) name:FBLOGNOTIFICATIONOFOUTPUT object:nil]`，建议在初始化FBBluetoothManager前实现监听 |
| `allowNotificationKey` | `BOOL` | 是否允许 `CBConnectPeripheralOptionNotifyOnNotificationKey`，默认YES |

SDK 日志除了输出到控制台，也会通过通知 `FBLOGNOTIFICATIONOFOUTPUT` 发出，可用于保存日志。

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

### SDK 版本号

```objective-c
+ (NSString *)sdkVersion;
```

### SDK Build版本号

```objective-c
+ (NSString *)sdkBuild;
```

### 蓝牙状态改变回调方法

```objective-c
- (void)fbOnCentralManagerDidUpdateStateWithBlock:(FBOnCentralManagerDidUpdateStateBlock)fbBlock;

typedef void (^FBOnCentralManagerDidUpdateStateBlock)(CBCentralManager *central, CBManagerState state);
```

- `state`：蓝牙状态

### 扫描到设备回调方法

```objective-c
- (void)fbDiscoverPeripheralsWithBlock:(FBDiscoverPeripheralsBlock)fbBlock;

typedef void (^FBDiscoverPeripheralsBlock)(FBPeripheralModel *peripheralModel);
```

- `peripheralModel`：外围设备信息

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

### 设备连接成功/失败回调方法

```objective-c
- (void)fbOnConnectedAtChannelWithBlock:(FBOnConnectedAtChannelBlock)fbBlock;

typedef void (^FBOnConnectedAtChannelBlock)(CBCentralManager *central, CBPeripheral *peripheral, NSError * _Nullable error);
```

- `peripheral`：蓝牙设备对象

### 设备断开连接回调方法

```objective-c
- (void)fbOnDisconnectAtChannelWithBlock:(FBOnDisconnectAtChannelBlock)fbBlock;

typedef void (^FBOnDisconnectAtChannelBlock)(CBCentralManager *central, CBPeripheral *peripheral, NSError * _Nullable error);
```

- `peripheral`：蓝牙设备对象

### 蓝牙系统错误回调方法

```objective-c
- (void)fbBluetoothSystemErrorWithBlock:(FBBluetoothSystemErrorBlock)fbBlock;

typedef void (^FBBluetoothSystemErrorBlock)(id object1, id object2, NSError * _Nullable error);
```

- `object1`：设备对象1
- `object2`：设备对象2

### 获取蓝牙状态

```objective-c
- (CBManagerState)getFBCentralManagerDidUpdateState;
```

### 开始扫描设备

```objective-c
- (void)scanForPeripherals;
```

### 停止扫描外设

```objective-c
- (void)cancelScan;
```

### 连接设备

```objective-c
- (void)connectToPeripheral:(CBPeripheral * _Nonnull)peripheral;
```

- `peripheral`：连接的设备

### 断开连接设备，同时是否清除连接历史记录

NO不清除连接历史记录，仅仅是临时断开连接，不清除设备相关信息、密钥等数据，在需要的时候可调用 `tryLastConnection` 尝试恢复连接。YES清除连接历史记录，清除设备相关信息、密钥等数据，完全断开连接。

```objective-c
- (void)disconnectPeripheralAndClearHistory:(BOOL)clearHistory;
```

- `clearHistory`：清除连接历史记录

### 获取当前连接的设备

```objective-c
- (CBPeripheral * _Nullable)getConnectedPeripheral;
```

### 获取当前连接设备的名称

```objective-c
- (NSString * _Nullable)getConnectedDeviceName;
```

### 获取当前连接设备的 mac 地址

```objective-c
- (NSString * _Nullable)getConnectedDeviceMacAddress;
```

### 设备是否已连接

```objective-c
- (BOOL)IsTheDeviceConnected;
```

### 设备是否初始化完成（初始化完成则可以进行通信交互）

```objective-c
- (BOOL)IsTheDeviceReady;
```

### 尝试重连上次连接，一般无需主动调用，SDK内部自动管理

```objective-c
- (void)tryLastConnection;
```

### 获取指令队列当前是否空闲

```objective-c
- (BOOL)commandQueueIdle;
```

### 回调指令队列当前处于空闲

```objective-c
- (void)commandQueueIdleWithCallback:(FBCommandQueueIdleBlock)callback;

typedef void (^FBCommandQueueIdleBlock)(void);
```

## 设备功能标志位（FBFirmwareVersionObject）

不同设备支持的功能不同，调用接口前请通过 `FBAllConfigObject.firmwareConfig` 判断设备是否支持。首次绑定成功后，需要主动获取设备硬件信息（`fbGetHardwareInformationDataWithBlock:`），成功后才有值。

```objective-c
+ (FBFirmwareVersionObject *)firmwareConfig;
```

`BOOL` 类型的标志位，YES 表示支持，NO 表示不支持。

| 属性 | 类型 | 说明 |
| :--- | :--- | :--- |
| `updateUTC` | `NSInteger` | 最后一次更新时间，非0表示以下数据值有效 |
| `structVersion` | `NSInteger` | 结构体版本 |
| `chipManufacturer` | `FB_CHIPMANUFACTURERTYPE` | 芯片厂商 |
| `hardwareIdentifier` | `NSString *` | 硬件标志 |
| `mac` | `NSString *` | mac 地址 |
| `hardWareVersion` | `NSString *` | 硬件版本 |
| `firmwareVersion` | `NSString *` | 固件版本 |
| `UI_Version` | `NSString *` | UI版本 |
| `protocolVeriosn` | `NSString *` | 协议版本 |
| `deviceName` | `NSString *` | 设备名称 |
| `deviceID` | `NSInteger` | 设备ID |
| `deviceSN` | `NSString *` | 设备SN号 |
| `deviceIMEI` | `NSString *` | 设备IMEI号 |
| `firmwareUpdateTime` | `NSString *` | 固件更新日期 |
| `fitNumber` | `NSString *` | 适配号 |
| `QR_code` | `NSInteger` | 二维码信息 |
| `Mac_QR_code_version` | `NSInteger` | MAC二维码版本 |
| `display_model` | `NSInteger` | 显示屏型号 |
| `TP_model` | `NSInteger` | TP型号 |
| `shape` | `NSInteger` | 手表表盘形状。shape 手表表盘形状，0:长方形、1:圆形、2:正方形 |
| `watchDisplayWide` | `NSInteger` | 手表显示分辨率宽 |
| `watchDisplayHigh` | `NSInteger` | 手表显示分辨率高 |
| `watchDisplayRadius` | `NSInteger` | 手表显示圆角 |
| `dialThumbnailDisplayWide` | `NSInteger` | 表盘缩略图显示分辨率宽 |
| `dialThumbnailDisplayHigh` | `NSInteger` | 表盘缩略图显示分辨率高 |
| `dialThumbnailDisplayRadius` | `NSInteger` | 表盘缩略图显示圆角 |
| `audioTimeVersion` | `NSString *` | 音频库版本 |
| `adaptNumber` | `NSInteger` | 适配号，长整形（部分手表支持） |
| `hardfaultAddress` | `NSInteger` | Hardfault信息空间地址 |
| `hardfaultSize` | `NSInteger` | Hardfault信息空间尺寸 |
| `systemAddress` | `NSInteger` | 系统参数空间地址 |
| `systemSize` | `NSInteger` | 系统参数空间尺寸 |
| `nandFlashID` | `NSInteger` | nandFlashID |
| `norFlashID` | `NSInteger` | norFlashID |
| `useTimeZone` | `BOOL` | 是否需要使用时区补偿时间。NO：不使用时区（时区需设定为0），时区直接补偿到UTC中，所以记录时间戳实际采用RTC记录（RTC = UTC + 时区偏移秒）、YES：使用时区（时区需要正确设定），所有记录时间戳采用UTC记录 |
| `useCompress` | `BOOL` | 是否需要使用压缩算法（表盘）。NO：使用普通算法、YES：使用压缩算法 |
| `supportQuickReply` | `BOOL` | 是否支持来电快捷回复 |
| `supportGPS` | `BOOL` | 是否支持GPS互联 |
| `support_14days_Weather` | `BOOL` | 是否支持未来14天天气预报（与旧版相比，旧版本只支持未来5天天气预报） |
| `supportMoreSports` | `BOOL` | 是否支持更多种运动推送 |
| `supportMoreWeather` | `BOOL` | 是否支持更多天气类型（与旧版相比，增加「中雨、暴雨」） |
| `supportFavContacts` | `BOOL` | 是否支持同步常用联系人 |
| `favContactsCount` | `NSInteger` | 支持同步常用联系人个数 |
| `supportHrWarning` | `BOOL` | 是否支持运动心率预警 |
| `supportSportTarget` | `BOOL` | 是否支持运动目标设置 |
| `supportNotDisturb` | `BOOL` | 是否支持勿扰设置 |
| `supportBinding` | `BOOL` | 是否支持密钥绑定 |
| `supportPrivatePushDial` | `BOOL` | 是否支持使用私有协议推送在线表盘 |
| `supportWristScreen` | `BOOL` | 是否支持抬腕亮屏信息设置 |
| `supportCalls` | `BOOL` | 是否支持通话 |
| `supportSetAlarmClock` | `BOOL` | 是否支持APP设置 记事提醒/闹钟 |
| `supportDisplayRemarks` | `BOOL` | 是否支持 记事提醒/闹钟 显示备注 |
| `alarmMaximumCount` | `int` | 记事提醒/闹钟 最大支持个数。仅当上方参数 `supportSetAlarmClock` 为 true 时，此值才有效 |
| `support_ota_progress` | `BOOL` | 是否支持OTA进度反馈（固件/表盘/运动下载等） |
| `support_audio_call_switch` | `BOOL` | 是否支持音频和通话开关设置和获取 |
| `support_hr_spo2_stress_switch` | `BOOL` | 是否支持心率血氧精神压力开关设置 |
| `supportBloodPressure` | `BOOL` | 是否支持血压功能 |
| `supportMentalStress` | `BOOL` | 是否支持精神压力功能 |
| `supportMultipleSports` | `BOOL` | 是否支持一次性推送多种运动模式 |
| `supportMultipleSportsCount` | `NSInteger` | 支持一次性推送多种运动模式的个数，0不支持。与上述参数 `supportMultipleSports` 配合使用 |
| `supportHeartRateControl` | `BOOL` | 是否支持日常心率检测开关控制 |
| `supportBloodOxygenControl` | `BOOL` | 是否支持日常血氧检测开关控制 |
| `supportBloodPressureControl` | `BOOL` | 是否支持日常血压检测开关控制 |
| `supportMentalStressControl` | `BOOL` | 是否支持日常精神压力检测开关控制 |
| `supportSetSystemFunctionSwitch` | `BOOL` | 是否支持系统功能开关的设定和获取大数据指令（0252H / 0352H） |
| `supportSporadicNaps` | `BOOL` | 是否支持零星小睡 |
| `supportAntiAliasing` | `BOOL` | 是否支持自定义表盘抗锯齿 |
| `supportAdaptNumberVerifyOTA` | `BOOL` | 是否支持带适配号验证的OTA通知指令 |
| `support_hardfault_system_info` | `BOOL` | 是否支持hardfault信息和系統参数读取 |
| `support_dial_CRC_check` | `BOOL` | 是否支持表盘CRC校验 |
| `supportRestingHeartRate` | `BOOL` | 是否支持静息心率 |
| `supportAGPS` | `BOOL` | 是否支持AGPS定位 |
| `supportPatchVersion` | `BOOL` | 是否支持PATCH版本字段 |
| `supportSchedule` | `BOOL` | 是否支持日程功能 |
| `supportEmergencyContact` | `BOOL` | 是否支持紧急联系人设置 |
| `emergencyContactsCount` | `NSInteger` | 支持紧急联系人设置个数 |
| `supportWeatherCityName` | `BOOL` | 是否支持今日天气显示城市名称 |
| `supportJsApp` | `BOOL` | 是否支持JS应用 |
| `supportMultimediaSpace` | `BOOL` | 是否支持多媒体空间 |
| `supportVideoDial` | `BOOL` | 是否支持视频表盘 |
| `supportSetRingtone` | `BOOL` | 是否支持设置铃声 |
| `messageRingtoneCount` | `NSInteger` | 支持消息提示铃声推送个数 |
| `callRingtoneCount` | `NSInteger` | 支持来电铃声推送个数 |
| `alarmRingtoneCount` | `NSInteger` | 支持闹钟铃声推送个数 |
| `supportReadingSystemLog` | `BOOL` | 是否支持读取系统日志 |
| `supportEphemerisCompPackage` | `BOOL` | 是否支持星历文件合成包 |
| `supportVolumeGainCompensation` | `BOOL` | 是否支持音量增益补偿 |
| `supportJsiChannel` | `BOOL` | 是否支持JSI通道 |
| `supportOfflineVoice` | `BOOL` | 是否支持离线语音 |
| `socID` | `NSString *` | GOMORE授权码请求socID |
| `supportOpus` | `BOOL` | 是否支持opus格式音频 |
| `supportMeeting` | `BOOL` | 是否支持会议纪要 |
| `supportPhotoAlbum` | `BOOL` | 是否支持相册 |
| `supportEbooks` | `BOOL` | 是否支持电子书 |
| `supportMusic` | `BOOL` | 是否支持音乐 |
| `supportVideo` | `BOOL` | 是否支持视频 |
| `supportGames` | `BOOL` | 是否支持游戏 |
| `supportQR_AS_MTG` | `BOOL` | 是否支持艾闪会议纪要二维码付款提示 |
| `supportDiffDials` | `BOOL` | 是否支持区分AI表盘和相册表盘 |
| `supportMsgBitExpansion` | `BOOL` | 是否支持消息bit位扩充 |
| `supportNFC` | `BOOL` | 是否支持NFC |
| `supportAirPressure` | `BOOL` | 是否支持气压 |
| `supportWeChat` | `BOOL` | 是否支持微信 |
| `supportBloodComponents` | `BOOL` | 是否支持血液成分 |
| `supportBloodSugar` | `BOOL` | 是否支持血糖 |
| `supportBloodComponentControl` | `BOOL` | 是否支持日常血液成分检测开关控制 |
| `supportBloodSugarControl` | `BOOL` | 是否支持日常血糖检测开关控制 |
| `supportBloodComponentPrivate` | `BOOL` | 是否支持血液成分私人模式 |
| `supportBloodSugarPrivate` | `BOOL` | 是否支持血糖私人模式 |
| `supportBloodPressurePrivate` | `BOOL` | 是否支持血压私人模式 |
| `supportInfineonWalletPayment` | `BOOL` | 是否支持英飞凌钱包支付 |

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

## 基础控制与查询API（FBAtCommand）

通过 `FBAtCommand.sharedInstance` 使用。以下两种结果回调为通用定义，各接口不再重复说明：

```objective-c
// 设置（Set）结果回调，error 为 nil 时代表成功｜Set result callback. A nil error means success
typedef void (^FBResultCallBackBlock)(NSError * _Nullable error);

// 获取（Get）结果回调，responseObject 的含义见各接口｜Get result callback. For the meaning of responseObject, see each API
typedef void (^FBGet_AT_ResultCallBackBlock)(NSInteger responseObject, NSError * _Nullable error);
```

「收到…回调」「监听…」类接口用于注册回调，建议在 SDK 初始化时设置一次。

### 获取设备电量信息

```objective-c
- (void)fbReqBatteryStatusDataWithBlock:(FBReqBatteryStatusBlock _Nonnull)fbBlock;

typedef void (^FBReqBatteryStatusBlock)(FBBatteryInfoModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：设备电量信息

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

### 获取设备版本信息

```objective-c
- (void)fbReqDeviceVersionDataWithBlock:(FBReqDeviceVersionBlock _Nonnull)fbBlock;

typedef void (^FBReqDeviceVersionBlock)(FBDeviceVersionModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：设备版本信息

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

### 获取协议版本信息

```objective-c
- (void)fbReqProtocolVersionDataWithBlock:(FBReqProtocolVersionBlock _Nonnull)fbBlock;

typedef void (^FBReqProtocolVersionBlock)(NSString * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：协议版本信息

### 获取设备MTU值

SDK 在连接设备时已自动调用，一般无需主动调用。

```objective-c
- (void)fbGetConnectionMTUWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`：设备MTU值

### 回复设备MTU值

SDK 在连接设备时已自动调用，一般无需主动调用。

```objective-c
- (void)fbReqConnectionMTUData:(NSInteger)MTU withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `MTU`：MTU值

### 设置当前系统类型

SDK 在连接设备时已自动调用，一般无需主动调用。

```objective-c
- (void)fbUpSystemIdentificationWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 获取UTC时间

```objective-c
- (void)fbReqUTCTimeDataWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`：UTC时间（秒）

### 获取时区

```objective-c
- (void)fbReqTimezoneDataWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`：时区（分钟）

### 同步UTC时间

不建议使用，请改用 `fbAutomaticallySynchronizeSystemTimeWithBlock:`。

```objective-c
- (void)fbSynchronizeUTCTimeWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 设置时区

不建议使用，请改用 `fbAutomaticallySynchronizeSystemTimeWithBlock:`。

```objective-c
- (void)fbUpTimezoneMinuteData:(NSInteger)timeZoneMinute withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `timeZoneMinute`：时区偏移时间（单位分钟）

### 设置系统时间（同步UTC时间+设置时区）

内部同时调用【同步UTC时间】和【设置时区】两条协议，调用此方法后无需再单独调用。

```objective-c
- (void)fbAutomaticallySynchronizeSystemTimeWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 设置时间显示模式

```objective-c
- (void)fbUpTimeModeData:(FB_TIMEDISPLAYMODE)hoursMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `hoursMode`：时间显示模式

<a id="fb_timedisplaymode"></a>

```objective-c
/** 时间显示模式｜Time display mode */
typedef NS_ENUM (NSInteger, FB_TIMEDISPLAYMODE) {
    FB_TimeDisplayMode12Hours = 12,  //12小时制｜12 hour system
    FB_TimeDisplayMode24Hours = 24,  //24小时制｜24 hour system
};
```

### 设置语言

```objective-c
- (void)fbUpLanguageData:(FB_LANGUAGES)language withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `language`：语种

参考：[`FB_LANGUAGES`](#fb_languages)

### 设置距离单位

```objective-c
- (void)fbUpDistanceUnitData:(FB_DISTANCEUNIT)units withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `units`：距离单位

<a id="fb_distanceunit"></a>

```objective-c
/** 距离单位 ｜Distance unit */
typedef NS_ENUM (NSInteger, FB_DISTANCEUNIT) {
    FB_EnglishUnits = 0,  //英制单位｜English units
    FB_MetricUnit   = 1,  //公制单位｜Metric unit
};
```

### 设置震动提醒开关

```objective-c
- (void)fbUpShakeAlterSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`：NO:关 YES:开

### 设置抬腕亮屏开关

```objective-c
- (void)fbUpWristSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`：NO:关 YES:开

### 进入/退出拍照模式

```objective-c
- (void)fbUpTakePhotoStatusData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`：NO:退出 YES:进入

### 开启/关闭数据流

开启前请先通过 `fbStreamDataHandlerWithBlock:` 注册回调，用于接收流数据。

```objective-c
- (void)fbUpDataStreamData:(NSInteger)second withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `second`：数据返回时间间隔（单位秒） 0表示关闭

### 设置心率开关

```objective-c
- (void)fbUpHeartRateData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`：NO:关 YES:开

### 切换低速连接/高速连接

SDK 在同步大数据、OTA 前会自动切换到高速连接，一般无需主动调用。

```objective-c
- (void)fbUpHighAndLowSpeedConnectionWithSwitchMode:(BOOL)switchMode withBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`：NO:低速 YES:高速
- `responseObject`：当前连接速度，1：高速连接，0：低速连接

### 收到设备即时拍照的回调

当在设备上点击拍照，会通过此回调通知

```objective-c
- (void)fbUpTakePhotoClickDataWithBlock:(FBUpTakePhotoClickBlock _Nonnull)fbBlock;

typedef void (^FBUpTakePhotoClickBlock)(void);
```

### 手机查找设备

```objective-c
- (void)fbUpFindDeviceDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 收到设备确认被找到的回调

当手机查找到设备，在设备上点击确认时，会通过此回调通知

```objective-c
- (void)fbUpDeviceConfirmedFoundDataWithBlock:(FBDeviceConfirmationFoundBlock _Nonnull)fbBlock;

typedef void (^FBDeviceConfirmationFoundBlock)(void);
```

### 手机确认被找到

当设备成功查找到手机时，APP调用该方法可停止设备查找手机

```objective-c
- (void)fbUpPhoneConfirmedFoundDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 收到设备查找手机的回调

当在设备上点击查找手机，会通过此回调通知

```objective-c
- (void)fbUpFindPhoneDataWithBlock:(FBUpFindPhoneBlock _Nonnull)fbBlock;

typedef void (^FBUpFindPhoneBlock)(void);
```

### 收到设备取消查找手机的回调

当在设备上取消/放弃查找手机，会通过此回调通知

```objective-c
- (void)fbAbandonFindingPhoneWithBlock:(FBAbandonFindingPhoneBlock _Nonnull)fbBlock;

typedef void (^FBAbandonFindingPhoneBlock)(void);
```

### 收到蓝牙配对成功的回调

当设备与手机系统成功配对，会通过此回调通知

```objective-c
- (void)fbUpPairingCompleteDataWithBlock:(FBUpPairingCompleteBlock _Nonnull)fbBlock;

typedef void (^FBUpPairingCompleteBlock)(void);
```

### 重启设备

```objective-c
- (void)fbUpRebootDeviceDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 恢复出厂设置

```objective-c
- (void)fbUpResetDeviceDataWithShutdown:(BOOL)shutdown withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `shutdown`：恢复出厂设置后是否关机，NO开机，YES关机

### 软关机

```objective-c
- (void)fbUpSoftDownDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 启动OTA升级模式

```objective-c
- (void)fbUpOpenOTADataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 安全确认

```objective-c
- (void)fbUpSafetyConfirmDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 启动/退出自检模式

```objective-c
- (void)fbUpSelfTestData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`：NO:退出 YES:启动

### 清除用户信息

```objective-c
- (void)fbUpClearUserInfoDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 清除运动数据

```objective-c
- (void)fbUpClearSportDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 设置设备主动断开连接

```objective-c
- (void)fbUpDisConnectDataWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 界面跳转测试

```objective-c
- (void)fbUpInterfaceJumpTestCode:(NSInteger)interfaceCode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `interfaceCode`：指定界面代号

### 女性生理状态设定

```objective-c
- (void)fbUpFemalePhysiologicalStateData:(FB_FEMALEPHYSIOLOGICALSTATE)stateCode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `stateCode`：女性生理状态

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

### 获取未使用的 记事提醒/闹钟信息 ID

在app端新建记事提醒/闹钟信息时，需先调用该接口查询可用的ID。

```objective-c
- (void)fbGetUnusedClockIDWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`：可用ID

### 开启/退出短跑模式

开启后采集速度由一分钟一笔运动详情，改为一秒一次。

```objective-c
- (void)fbUpSprintMode:(FB_SPRINTMODE)mode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `mode`：关闭/开启

<a id="fb_sprintmode"></a>

```objective-c
/** 短跑模式 ｜Sprint mode */
typedef NS_ENUM (NSInteger, FB_SPRINTMODE) {
    FB_SPRINTMODE_OFF = 0,  //关闭｜Close
    FB_SPRINTMODE_ON  = 1,  //开启｜Open
};
```

### 监听设备的定位请求

app端接收到该回调时，需要主动上报一次定位信息给设备端。

```objective-c
- (void)fbUpPositioningSwitchWithBlock:(FBUpPositioningSwitchBlock _Nonnull)fbBlock;

typedef void (^FBUpPositioningSwitchBlock)(void);
```

相关接口：`fbPushMobileLocationInformationWithLongitude:withLatitude:withBlock:`

### OTA类型通知

```objective-c
- (void)fbUpOTANotificationWithType:(FB_OTANOTIFICATION)type withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `type`：OTA类型

参考：[`FB_OTANOTIFICATION`](#fb_otanotification)

### 进入/退出生产模式

```objective-c
- (void)fbUpProductionTestModeIsOpen:(BOOL)isOpen withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `isOpen`：YES:进入生产测试模式，NO:退出生产测试模式

### 监听设备端功能状态变更回调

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

### 设置温度单位

```objective-c
- (void)fbUpTemperatureUnitWithUnit:(FB_TEMPERATUREUNIT)unit withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `unit`：温度单位

<a id="fb_temperatureunit"></a>

```objective-c
/** 温度单位｜Temperature unit */
typedef NS_ENUM (NSInteger, FB_TEMPERATUREUNIT) {
    FB_Centigrade       = 0,  //摄氏度C｜Centigrade(C)
    FB_FahrenheitDegree = 1,  //华氏度F｜Fahrenheit degree(F)
};
```

### 获取亮屏时长

```objective-c
- (void)fbGetTheDurationOfBrightScreenWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`：亮屏时长（秒）

### 设置亮屏时长

```objective-c
- (void)fbSetTheDurationOfBrightScreenWithDuration:(int)duration withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `duration`：亮屏时间，单位秒

### 切换至指定表盘

如果超出系统的最大支持的表盘数，则返回系统能支持的最大表盘数

```objective-c
- (void)fbTogglesTheSpecifiedDialWithIndex:(int)index withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `index`：`index`：第index个内置表盘；`10+index`：第index个动态表盘；`20+index`：第index个自定义表盘

### 设置震动反馈

```objective-c
- (void)fbVibrationFeedbackSwitchWithMode:(BOOL)mode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `mode`：YES:开，NO:关

### 获取设备当前绑定状态

```objective-c
- (void)fbGetBindingStatusRequestWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`：设备绑定状态，0：未绑定，不为0：已绑定

### 请求绑定设备

```objective-c
- (void)fbBindDeviceRequest:(NSString * _Nullable)macAddress withBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `macAddress`：手表Mac地址，可不传，为nil时SDK内部处理，建议传nil
- `responseObject`：设备绑定结果：0拒绝绑定，1同意绑定，2已被绑定，3确认超时，4递交秘钥错误，5递交秘钥正确，6无需绑定

### 请求解绑设备

```objective-c
- (void)fbUnbindDeviceRequest:(NSString * _Nullable)macAddress withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `macAddress`：手表Mac地址，可不传，为nil时SDK内部处理，建议传nil

### 获取当天静息心率

```objective-c
- (void)fbGetRestingHeartRateOfTheDayWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`：当天静息心率

### 获取指定提示功能

```objective-c
- (void)fbGetPromptFunctionWithMode:(FB_PROMPTFUNCTION)mode withBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `mode`：指定的提示功能
- `responseObject`：提示阀值，大于0则进行提示，等于0则代表关闭

<a id="fb_promptfunction"></a>

```objective-c
/** 指定提示功能｜Specify prompt function */
typedef NS_ENUM (NSInteger, FB_PROMPTFUNCTION) {
    FB_ExerciseHeartRate = 1,  //运动心率超高提示｜Exercise heart rate ultra-high prompt
    // 更多... 待拓展｜More... To be expanded
};
```

### 设置指定提示功能

```objective-c
- (void)fbSetPromptFunctionWithMode:(FB_PROMPTFUNCTION)mode withThreshold:(NSInteger)threshold withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `mode`：指定的提示功能
- `threshold`：提示阀值，大于0则进行提示，等于0则关闭此类提示

参考：[`FB_PROMPTFUNCTION`](#fb_promptfunction)

### 获取当前运动状态

```objective-c
- (void)fbGetCurrentExerciseStateStatusWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`：运动状态，0：运动停止，1：运动进行中，2：运动暂停中，3：GPS运动进行中，4：GPS运动暂停中

### app端同步GPS运动状态到设备端

```objective-c
- (void)fbSynchronizationGPS_MotionWithModel:(FBGPSMotionActionModel *)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`：GPS运动状态信息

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

其中：[`FB_MOTIONMODE`](#运动模式枚举定义-fb_motionmode)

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

### 监听设备端GPS运动状态变更回调

```objective-c
- (void)fbGPS_MotionWatchStatusChangeCallbackWithBlock:(FBGPSMotionWatchStatusChangeBlock _Nonnull)fbBlock;

typedef void (^FBGPSMotionWatchStatusChangeBlock)(FBGPSMotionActionModel * _Nullable responseObject);
```

- `responseObject`：GPS运动状态信息

参考：[`FBGPSMotionActionModel`](#fbgpsmotionactionmodel)

### 定时心率检测开关设置

```objective-c
- (void)fbTimingHeartRateDetectionSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`：NO:关 YES:开

### 定时血氧检测开关设置

```objective-c
- (void)fbTimingBloodOxygenDetectionSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`：NO:关 YES:开

### 定时血压检测开关设置

```objective-c
- (void)fbTimingBloodPressureDetectionSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`：NO:关 YES:开

### 定时精神压力检测开关设置

```objective-c
- (void)fbTimingStressDetectionSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`：NO:关 YES:开

### 定时血糖检测开关设置

```objective-c
- (void)fbTimingBloodGlucoseDetectionSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`：NO:关 YES:开

### 定时血液成分检测开关设置

```objective-c
- (void)fbTimingBloodComponentDetectionSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`：NO:关 YES:开

### 获取通话音频开关状态

```objective-c
- (void)fbGetCallAudioSwitchWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`：0:关 1:开

### 设置通话音频开关状态

```objective-c
- (void)fbSetCallAudioSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`：NO:关 YES:开

### 获取多媒体音频开关状态

```objective-c
- (void)fbGetMultimediaAudioSwitchWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`：0:关 1:开

### 设置多媒体音频开关状态

```objective-c
- (void)fbSetMultimediaAudioSwitchData:(BOOL)switchMode withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMode`：NO:关 YES:开

### 获取未使用的 日程信息 ID

在app端新建日程信息时，需先调用该接口查询可用的ID。

```objective-c
- (void)fbGetUnusedScheduleIDWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`：可用ID

### 设置音量增益补偿

```objective-c
- (void)fbSetVolumeGainData:(NSInteger)volumeGain withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `volumeGain`：音量增益补偿，0不补偿

### GPS运动参数设定（兼容运动定位记录数据双精度）

```objective-c
- (void)fbSettingsGPSSportsParameterWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 设置离线语音唤醒开关状态

```objective-c
- (void)fbSetOfflineVoiceData:(BOOL)status withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `status`：开关状态，NO关，YES开

### 设置手电筒开关状态

```objective-c
- (void)fbSetFlashlightData:(BOOL)status withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `status`：开关状态，NO关，YES开

### 获取内置表盘开关掩码

```objective-c
- (void)fbGetDialSwitchMaskWithBlock:(FBGet_AT_ResultCallBackBlock _Nonnull)fbBlock;
```

- `responseObject`：开关掩码，枚举值FB_DIALSWITCHMASKTYPE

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

### 设置内置表盘开关掩码

```objective-c
- (void)fbSetDialSwitchMask:(FB_DIALSWITCHMASKTYPE)switchMask withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchMask`：开关掩码，枚举值FB_DIALSWITCHMASKTYPE

参考：[`FB_DIALSWITCHMASKTYPE`](#fb_dialswitchmasktype)

### 启动/关闭游戏

```objective-c
- (void)fbSetGameStart:(BOOL)start withGameId:(NSString * _Nonnull)gameId withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `start`：YES开启游戏/NO关闭游戏
- `gameId`：游戏ID

### 气压校准

```objective-c
- (void)fbAirPressureCalibration:(NSInteger)airPressure withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `airPressure`：气压值(单位Pa)

### 设置设备震动一次

```objective-c
- (void)fbSetDeviceVibrateOnceWithLevel:(FB_DEVICEVIBRATELEVEL)level withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `level`：震动等级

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

> `fbResetMACaddressWithBlock:`、`fbReadingWithTotalCount:withCurrentIndex:withBlock:` 仅供内部使用，请勿调用。

## 记录报告同步API（FBBgCommand）

通过 `FBBgCommand.sharedInstance` 使用。设置类接口的结果回调为 `FBResultCallBackBlock`。获取类接口的回调有以下通用参数，各接口不再重复说明：

- `status`：状态码 [`FB_RET_CMD`](#错误码枚举定义-fb_ret_cmd)，`FB_INDATATRANSMISSION` 为传输中，`FB_DATATRANSMISSIONDONE` 为传输完成，此时 `responseObject` 才有值
- `progress`：当前进度 0～1
- `error`：错误信息，为 nil 时代表没有错误

### 获取设备硬件信息

⚠️ 绑定成功后请先调用此接口，成功后再调用其他接口。

该接口请求成功时，内部会自动更新 `FBFirmwareVersionObject` 本地缓存，更多信息请查看 `FBAllConfigObject.firmwareConfig`

```objective-c
- (void)fbGetHardwareInformationDataWithBlock:(FBGetHardwareInformationBlock _Nonnull)fbBlock;

typedef void (^FBGetHardwareInformationBlock)(FB_RET_CMD status, float progress, FBDeviceInfoModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：设备硬件信息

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

其中：[`FB_CHIPMANUFACTURERTYPE`](#fb_chipmanufacturertype)

### 获取当日实时测量数据

```objective-c
- (void)fbGetCurrentDayActivityDataWithBlock:(FBGetCurrentDayActivityDataBlock _Nonnull)fbBlock;

typedef void (^FBGetCurrentDayActivityDataBlock)(FB_RET_CMD status, float progress, FBCurrentDataModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：当日实时测量数据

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

### 获取当前睡眠实时统计报告

返回的是正在进行中的睡眠数据。睡眠结束后会生成正式报告，请使用 `fbGetSleepStatisticsReportDataStartTime:forEndTime:withBlock:` 获取。

```objective-c
- (void)fbGetCurrentSleepStatisticsReportDataWithBlock:(FBGetSleepStatisticsReportBlock _Nonnull)fbBlock;

typedef void (^FBGetSleepStatisticsReportBlock)(FB_RET_CMD status, float progress, NSArray <FBSleepCaculateReportModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：睡眠统计报告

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

### 获取当前睡眠实时状态记录

返回的是正在进行中的睡眠数据。睡眠结束后会生成正式记录，请使用 `fbGetSleepStateRecordingDataStartTime:forEndTime:withBlock:` 获取。

```objective-c
- (void)fbGetCurrentSleepStateRecordingDataWithBlock:(FBGetSleepStateRecordingBlock _Nonnull)fbBlock;

typedef void (^FBGetSleepStateRecordingBlock)(FB_RET_CMD status, float progress, NSArray <FBSleepStatusRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：睡眠状态记录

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

### 获取每日活动统计报告

```objective-c
- (void)fbGetDailyActivityDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetDailyActivityDataBlock _Nonnull)fbBlock;

typedef void (^FBGetDailyActivityDataBlock)(FB_RET_CMD status, float progress, NSArray <FBDayActivityModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：每日活动统计报告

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

其中：[`FB_CURRENTSTRESSRANGE`](#fb_currentstressrange)

### 获取整点活动统计报告

```objective-c
- (void)fbGetHourlyActivityDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetHourlyActivityDataBlock _Nonnull)fbBlock;

typedef void (^FBGetHourlyActivityDataBlock)(FB_RET_CMD status, float progress, NSArray <FBHourReportModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：整点活动统计报告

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

### 获取睡眠统计报告

```objective-c
- (void)fbGetSleepStatisticsReportDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetSleepStatisticsReportBlock _Nonnull)fbBlock;

typedef void (^FBGetSleepStatisticsReportBlock)(FB_RET_CMD status, float progress, NSArray <FBSleepCaculateReportModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：睡眠统计报告

参考：[`FBSleepCaculateReportModel`](#fbsleepcaculatereportmodel)

### 获取睡眠状态记录

```objective-c
- (void)fbGetSleepStateRecordingDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetSleepStateRecordingBlock _Nonnull)fbBlock;

typedef void (^FBGetSleepStateRecordingBlock)(FB_RET_CMD status, float progress, NSArray <FBSleepStatusRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：睡眠状态记录

参考：[`FBSleepStatusRecordModel`](#fbsleepstatusrecordmodel)

### 获取设备运动类型列表

```objective-c
- (void)fbGetListOfDeviceMotionTypesWithBlock:(FBGetMotionTypesListBlock _Nonnull)fbBlock;

typedef void (^FBGetMotionTypesListBlock)(FB_RET_CMD status, float progress, FBMotionTypesListModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：设备运动类型列表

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

其中：[`FB_MOTIONMODE`](#运动模式枚举定义-fb_motionmode)

### 获取运动记录列表

```objective-c
- (void)fbGetMotionRecordListDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetMotionRecordListBlock _Nonnull)fbBlock;

typedef void (^FBGetMotionRecordListBlock)(FB_RET_CMD status, float progress, NSArray <FBSportRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：运动记录列表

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

其中：[`FB_MOTIONMODE`](#运动模式枚举定义-fb_motionmode)

### 获取运动统计报告

```objective-c
- (void)fbGetSportsDataReportDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetSportsDataReportBlock _Nonnull)fbBlock;

typedef void (^FBGetSportsDataReportBlock)(FB_RET_CMD status, float progress, NSArray <FBSportCaculateModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：运动统计报告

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

其中：[`FB_MOTIONMODE`](#运动模式枚举定义-fb_motionmode)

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

### 获取心率记录

```objective-c
- (void)fbGetHeartRateRecordDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetHeartRateRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetHeartRateRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：心率记录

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

其中：[`FB_RECORDTYPE`](#fb_recordtype)、[`FB_CURRENTSTRESSRANGE`](#fb_currentstressrange)、[`FB_SWIMMINGSTROKES`](#fb_swimmingstrokes)

### 获取计步记录

```objective-c
- (void)fbGetStepCountRecordDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetStepCountRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetStepCountRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：计步记录

参考：[`FBTypeRecordModel`](#fbtyperecordmodel)

### 获取血氧记录

```objective-c
- (void)fbGetBloodOxygenRecordDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetBloodOxygenRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetBloodOxygenRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：血氧记录

参考：[`FBTypeRecordModel`](#fbtyperecordmodel)

### 获取血压记录

```objective-c
- (void)fbGetBloodPressureRecordsDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetBloodPressureRecordsBlock _Nonnull)fbBlock;

typedef void (^FBGetBloodPressureRecordsBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：血压记录

参考：[`FBTypeRecordModel`](#fbtyperecordmodel)

### 获取运动详情记录

```objective-c
- (void)fbGetExerciseDetailsDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetExerciseDetailsBlock _Nonnull)fbBlock;

typedef void (^FBGetExerciseDetailsBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：运动详情记录

参考：[`FBTypeRecordModel`](#fbtyperecordmodel)

### 获取 运动统计报告+运动详情记录

内部同时获取【运动统计报告】和【运动详情记录】，并匹配为完整的运动详细报告。

```objective-c
- (void)fbGetSportsStatisticsDetailsReportsWithStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetSportsStatisticsDetailsRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetSportsStatisticsDetailsRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBSportsStatisticsDetailsRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：运动统计报告+运动详情纪录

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

其中：[`FBSportCaculateModel`](#fbsportcaculatemodel)、[`FBRecordDetailsModel`](#fbrecorddetailsmodel)

### 获取运动定位记录

```objective-c
- (void)fbGetMotionLocationRecordDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetMotionLocationRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetMotionLocationRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：运动定位记录

参考：[`FBTypeRecordModel`](#fbtyperecordmodel)

### 获取运动高频心率记录(1秒1次)

```objective-c
- (void)fbExerciseHighFrequencyHeartRateRecordsDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetExerciseHFHRRecordsBlock _Nonnull)fbBlock;

typedef void (^FBGetExerciseHFHRRecordsBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：运动高频心率记录

参考：[`FBTypeRecordModel`](#fbtyperecordmodel)

### 获取精神压力记录

```objective-c
- (void)fbGetStressRecordsDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetStressRecordsBlock _Nonnull)fbBlock;

typedef void (^FBGetStressRecordsBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：精神压力记录

参考：[`FBTypeRecordModel`](#fbtyperecordmodel)

### 获取手动测量数据记录

```objective-c
- (void)fbGetManualMeasurementDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetManualMeasureDataBlock _Nonnull)fbBlock;

typedef void (^FBGetManualMeasureDataBlock)(FB_RET_CMD status, float progress, NSArray <FBManualMeasureDataModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：手动测量数据记录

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

其中：[`FB_CURRENTSTRESSRANGE`](#fb_currentstressrange)

### 获取气压记录

```objective-c
- (void)fbGetAirPressureRecordsDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetAirPressureRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetAirPressureRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：气压记录

参考：[`FBTypeRecordModel`](#fbtyperecordmodel)

### 获取血液成分记录

```objective-c
- (void)fbGetBloodComponentRecordsDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetBloodComponentRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetBloodComponentRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：血液成分记录

参考：[`FBTypeRecordModel`](#fbtyperecordmodel)

### 获取血糖记录

```objective-c
- (void)fbGetBloodGlucoseRecordsDataStartTime:(NSInteger)startTime forEndTime:(NSInteger)endTime withBlock:(FBGetBloodGlucoseRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetBloodGlucoseRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBTypeRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `startTime`：开始时间，秒（时间戳）
- `endTime`：结束时间，秒（时间戳）
- `responseObject`：血糖记录

参考：[`FBTypeRecordModel`](#fbtyperecordmodel)

### 获取指定的记录和报告

一次请求多种记录和报告，每种类型可使用不同的起止时间。按顺序逐个获取，某一类型完成时 `status` 为 `FB_DATATRANSMISSIONDONE`，此时 `responseObject` 的类型与单独获取该类型数据的接口一致；`progress` 为总进度，全部完成时为 1。某一类型失败不影响其他类型。`recordType` 为 `FB_MULTIPLERECORDREPORTS_ERROR` 时表示整个请求失败。

```objective-c
- (void)fbGetSpecialRecordsAndReportsDataWithType:(NSArray <FBReqHistoryModel *> * _Nonnull)recordTypes withBlock:(FBGetSpecialRecordsAndReportsBlock _Nonnull)fbBlock;

typedef void (^FBGetSpecialRecordsAndReportsBlock)(FB_RET_CMD status, FB_MULTIPLERECORDREPORTS recordType, id _Nullable responseObject, float progress, NSError * _Nullable error);
```

- `recordTypes`：请求历史记录类型
- `recordType`：当前返回的记录报告类型
- `responseObject`：当前返回记录报告数据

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

**代码示例，一次获取心率记录和睡眠统计报告：**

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

### 获取个人用户信息

```objective-c
- (void)fbGetPersonalUserInforWithBlock:(FBGetPersonalUserInforBlock _Nonnull)fbBlock;

typedef void (^FBGetPersonalUserInforBlock)(FB_RET_CMD status, float progress, FBUserInforModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：个人用户信息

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

### 设置个人用户信息

```objective-c
- (void)fbSetPersonalUserInforWithUserModel:(FBUserInforModel * _Nonnull)userModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `userModel`：个人用户信息

参考：[`FBUserInforModel`](#fbuserinformodel)

### 获取记事提醒/闹铃信息

```objective-c
- (void)fbGetClockInforWithBlock:(FBGetClockInforBlock _Nonnull)fbBlock;

typedef void (^FBGetClockInforBlock)(FB_RET_CMD status, float progress, NSArray <FBAlarmClockModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：记事提醒/闹钟信息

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

### 设置记事提醒/闹铃信息

```objective-c
- (void)fbSetClockInforWithClockModel:(FBAlarmClockModel * _Nonnull)clockModel withRemoved:(BOOL)isRemoved withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `clockModel`：记事提醒/闹钟信息
- `isRemoved`：是否移除，YES:移除该记事提醒/闹铃信息，NO:添加或修改该记事提醒/闹铃信息

参考：[`FBAlarmClockModel`](#fbalarmclockmodel)

### 获取消息推送开关信息

```objective-c
- (void)fbGetMessagePushSwitchWithBlock:(FBGetMessagePushSwitchBlock _Nonnull)fbBlock;

typedef void (^FBGetMessagePushSwitchBlock)(FB_RET_CMD status, float progress, FBMessageModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：消息推送开关信息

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

### 设置消息推送开关信息

```objective-c
- (void)fbSetMessagePushSwitchWithData:(FBMessageModel *)messageModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `messageModel`：消息推送开关信息

参考：[`FBMessageModel`](#fbmessagemodel)

### 获取久坐提醒信息

```objective-c
- (void)fbGetLongSitInforWithBlock:(FBGetLongSitInforBlock _Nonnull)fbBlock;

typedef void (^FBGetLongSitInforBlock)(FB_RET_CMD status, float progress, FBLongSitModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：久坐提醒信息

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

### 设置久坐提醒信息

```objective-c
- (void)fbSetLongSitInforWithModel:(FBLongSitModel * _Nonnull)longSitModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `longSitModel`：久坐提醒信息

参考：[`FBLongSitModel`](#fblongsitmodel)

### 获取心率等级判定信息

```objective-c
- (void)fbGetHeartRateInforWithBlock:(FBGetHeartRateInforBlock _Nonnull)fbBlock;

typedef void (^FBGetHeartRateInforBlock)(FB_RET_CMD status, float progress, FBHeartRateRatingModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：心率等级判定信息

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

### 设置心率等级判定信息

```objective-c
- (void)fbSetHeartRateInforWithModel:(FBHeartRateRatingModel * _Nonnull)heartAlgoModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `heartAlgoModel`：心率等级判定信息

参考：[`FBHeartRateRatingModel`](#fbheartrateratingmodel)

### 获取喝水提醒信息

```objective-c
- (void)fbGetDrinkWaterWithBlock:(FBGetDrinkWaterBlock _Nonnull)fbBlock;

typedef void (^FBGetDrinkWaterBlock)(FB_RET_CMD status, float progress, FBWaterClockModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：喝水提醒信息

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

### 设置喝水提醒信息

```objective-c
- (void)fbSetDrinkWaterWithModel:(FBWaterClockModel * _Nonnull)drinkWaterModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `drinkWaterModel`：喝水提醒信息

参考：[`FBWaterClockModel`](#fbwaterclockmodel)

### 获取勿扰提醒信息

```objective-c
- (void)fbGetNotDisturbWithBlock:(FBGetNotDisturbBlock _Nonnull)fbBlock;

typedef void (^FBGetNotDisturbBlock)(FB_RET_CMD status, float progress, FBNotDisturbModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：勿扰提醒信息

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

### 设置勿扰提醒信息

```objective-c
- (void)fbSetNotDisturbWithModel:(FBNotDisturbModel * _Nonnull)notDisturbModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `notDisturbModel`：勿扰提醒信息

参考：[`FBNotDisturbModel`](#fbnotdisturbmodel)

### 获取心率检测信息

```objective-c
- (void)fbGetHeartTestPeriodsWithBlock:(FBGetHeartTestPeriodsBlock _Nonnull)fbBlock;

typedef void (^FBGetHeartTestPeriodsBlock)(FB_RET_CMD status, float progress, FBHrCheckModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：心率检测信息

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

### 设置心率检测信息

```objective-c
- (void)fbSetHeartTestPeriodsWithModel:(FBHrCheckModel * _Nonnull)hrCheckModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `hrCheckModel`：心率检测信息

参考：[`FBHrCheckModel`](#fbhrcheckmodel)

### 获取抬腕亮屏信息

```objective-c
- (void)fbGetWristTimeWithBlock:(FBGetWristTimeBlock _Nonnull)fbBlock;

typedef void (^FBGetWristTimeBlock)(FB_RET_CMD status, float progress, FBWristModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：抬腕亮屏信息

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

### 设置抬腕亮屏信息

```objective-c
- (void)fbSetWristTimeWithModel:(FBWristModel * _Nonnull)wristModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `wristModel`：抬腕亮屏信息

参考：[`FBWristModel`](#fbwristmodel)

### 获取运动目标信息

```objective-c
- (void)fbGetSportsTagargetWithBlock:(FBGetSportsTagargetBlock _Nonnull)fbBlock;

typedef void (^FBGetSportsTagargetBlock)(FB_RET_CMD status, float progress, FBSportTargetModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：运动目标信息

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

### 设置运动目标信息

```objective-c
- (void)fbSetSportsTagargetWithModel:(FBSportTargetModel * _Nonnull)sportTargetModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `sportTargetModel`：运动目标信息

参考：[`FBSportTargetModel`](#fbsporttargetmodel)

### 设置今日天气详情

```objective-c
- (void)fbPushTodayWeatherDetailsWithModel:(FBWeatherDetailsModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`：今日天气详情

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

### 设置未来天气预报信息

```objective-c
- (void)fbPushWeatherMessageWithModel:(NSArray <FBWeatherModel *> *)weatherArray withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `weatherArray`：未来天气预报信息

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

其中：[`FB_WEATHER`](#fb_weather)、[`FB_AIRLEVEL`](#fb_airlevel)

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

### app推送手机定位信息

⚠️ 此接口已废弃（`API_DEPRECATED`）。

```objective-c
- (void)fbPushMobileLocationInformationWithLongitude:(float)longitude withLatitude:(float)latitude withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `longitude`：经度
- `latitude`：纬度

### 获取女性生理周期信息

```objective-c
- (void)fbGetFemaleCircadianCycleWithBlock:(FBGetFemaleCircadianCycleBlock _Nonnull)fbBlock;

typedef void (^FBGetFemaleCircadianCycleBlock)(FB_RET_CMD status, float progress, FBFemalePhysiologyModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：女性生理周期信息

参考：[`FBFemalePhysiologyModel`](#fbfemalephysiologymodel)

### 设置女性生理周期信息

```objective-c
- (void)fbSetFemaleCircadianCycleWithModel:(FBFemalePhysiologyModel * _Nonnull)physiologyModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `physiologyModel`：女性生理周期信息

参考：[`FBFemalePhysiologyModel`](#fbfemalephysiologymodel)

### 获取心率异常提醒信息

```objective-c
- (void)fbGetAbnormalHeartRateReminderWithBlock:(FBGetAbnormalHeartRateReminderBlock _Nonnull)fbBlock;

typedef void (^FBGetAbnormalHeartRateReminderBlock)(FB_RET_CMD status, float progress, FBHrReminderModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：心率异常提醒信息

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

### 设置心率异常提醒信息

```objective-c
- (void)fbSetAbnormalHeartRateReminderWithModel:(FBHrReminderModel * _Nonnull)hrReminderModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `hrReminderModel`：心率异常提醒信息

参考：[`FBHrReminderModel`](#fbhrremindermodel)

### GPS运动互联数据交互

```objective-c
- (void)fbGPSMotionInterconnectionWithModel:(FBMotionInterconnectionModel * _Nonnull)model withBlock:(FBMotionInterconnectionBlock _Nonnull)fbBlock;

typedef void (^FBMotionInterconnectionBlock)(FB_RET_CMD status, float progress, FBMotionInterconnectionModel * _Nullable responseObject, NSError * _Nullable error);
```

- `model`：GPS运动互联交流信息
- `responseObject`：GPS运动互联数据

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

其中：[`FB_MOTIONMODE`](#运动模式枚举定义-fb_motionmode)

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

### 获取联系人信息（常用联系人/紧急联系人）

支持的联系人个数见 `FBAllConfigObject.firmwareConfig` 的 `favContactsCount`、`emergencyContactsCount`。

```objective-c
- (void)fbGetContactListWithType:(FB_CONTACTTYPE)type withBlock:(FBGetContactListBlock _Nonnull)fbBlock;

typedef void (^FBGetContactListBlock)(FB_RET_CMD status, float progress, NSArray <FBContactModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `type`：联系人类型
- `responseObject`：联系人信息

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

### 设置联系人信息（常用联系人/紧急联系人）

```objective-c
- (void)fbSetContactListWithType:(FB_CONTACTTYPE)type withList:(NSArray <FBContactModel *> *)modelList withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `type`：联系人类型
- `modelList`：联系人信息

参考：[`FB_CONTACTTYPE`](#fb_contacttype)、[`FBContactModel`](#fbcontactmodel)

### 读取片外 flash 空间数据（设备意外重启信息，供固件分析问题）

```objective-c
- (void)fbReadOffChipFlashWithHardfault:(BOOL)hardfault withBlock:(FBRequestDeviceLogsPathBlock _Nonnull)fbBlock;

typedef void (^FBRequestDeviceLogsPathBlock)(FB_RET_CMD status, float progress, NSString * _Nullable responseObject, NSError * _Nullable error);
```

- `hardfault`：YES:读取Hardfault参数信息，NO:读取系统参数信息
- `responseObject`：文件路径

### 请求获取设备日志（埋点数据，读取 OTA 缓存数据，总共 60K）

```objective-c
- (void)fbRequestDeviceLogsWithBlock:(FBRequestDeviceLogsPathBlock _Nonnull)fbBlock;

typedef void (^FBRequestDeviceLogsPathBlock)(FB_RET_CMD status, float progress, NSString * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：文件路径

### 读取指定路径下的文件数据

```objective-c
- (void)fbReadDataFileWithPaths:(NSArray <NSString *> * _Nonnull)paths withBlock:(FBRequestDeviceLogsPathArrayBlock _Nonnull)fbBlock;

typedef void (^FBRequestDeviceLogsPathArrayBlock)(FB_RET_CMD status, float progress, NSArray <NSString *> * _Nullable responseObject, NSError * _Nullable error);
```

- `paths`：指定的文件路径数组
- `responseObject`：文件路径数组

### 获取系统功能开关信息

```objective-c
- (void)fbGetSystemFunctionSwitchInformationWithBlock:(FBRequestSystemFunctionSwitchInfoBlock _Nonnull)fbBlock;

typedef void (^FBRequestSystemFunctionSwitchInfoBlock)(FB_RET_CMD status, float progress, FBSystemFunctionSwitchModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：系统功能开关信息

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

### 设置系统功能开关信息

```objective-c
- (void)fbSetSystemFunctionSwitchInformation:(FBSystemFunctionSwitchModel * _Nonnull)switchModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `switchModel`：系统功能开关信息

参考：[`FBSystemFunctionSwitchModel`](#fbsystemfunctionswitchmodel)

### 推送AGPS位置基础信息（经纬度UTC）

```objective-c
- (void)fbPushAGPSLocationInformation:(FBAGPSLocationModel * _Nonnull)locationModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `locationModel`：AGPS位置信息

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

### 获取日程信息

```objective-c
- (void)fbGetScheduleInforWithBlock:(FBGetScheduleInforBlock _Nonnull)fbBlock;

typedef void (^FBGetScheduleInforBlock)(FB_RET_CMD status, float progress, NSArray <FBScheduleModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：日程信息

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

其中：[`FB_ALARMCATEGORY`](#fb_alarmcategory)

### 设置日程信息

```objective-c
- (void)fbSetSchedulenforWithScheduleModel:(FBScheduleModel * _Nonnull)scheduleModel withRemoved:(BOOL)isRemoved withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `scheduleModel`：日程信息
- `isRemoved`：是否移除，YES:移除日程信息，NO:添加或修改该日程信息

参考：[`FBScheduleModel`](#fbschedulemodel)

### 获取系统空间使用信息

```objective-c
- (void)fbGetSystemSpaceUsageInfoWithBlock:(FBGetSystemSpaceInfoBlock _Nonnull)fbBlock;

typedef void (^FBGetSystemSpaceInfoBlock)(FB_RET_CMD status, float progress, FBSystemSpaceModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：系统空间信息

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

### 获取列表文件信息

```objective-c
- (void)fbGetListFileInfoWithType:(FB_LISTFILEINFORTYPE)type withBlock:(FBGetListFileInfoBlock _Nonnull)fbBlock;

typedef void (^FBGetListFileInfoBlock)(FB_RET_CMD status, float progress, NSArray <FBListFileInfoModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `type`：列表文件类型
- `responseObject`：列表文件信息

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

### 删除列表文件信息

```objective-c
- (void)fbDeleteListFileInfoWithType:(FB_LISTFILEINFORTYPE)type withList:(NSArray <FBListFileInfoModel *> * _Nonnull)modelList withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `type`：列表文件类型
- `modelList`：列表文件信息

参考：[`FB_LISTFILEINFORTYPE`](#fb_listfileinfortype)、[`FBListFileInfoModel`](#fblistfileinfomodel)

### 读取文件数据（断点续传）

可用于下载会议纪要等文件，文件名称通过 `fbGetListFileInfoWithType:withBlock:` 获取。

```objective-c
- (void)fbReadFileDataName:(NSString * _Nonnull)fileName resumeOffset:(NSInteger)resumeOffset withBlock:(FBGetResumeDownloadFileBlock _Nonnull)fbBlock;

typedef void (^FBGetResumeDownloadFileBlock)(FB_RET_CMD status, float progress, FBResumeDownloadFileModel * _Nullable responseObject, NSError * _Nullable error);
```

- `fileName`：文件名称
- `resumeOffset`：断点续传偏移位置，首次为0，续传为已接收的数据长度
- `responseObject`：文件信息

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

### 修改指定文件名称

```objective-c
- (void)fbSetFileDataName:(NSString * _Nonnull)fileName replaceName:(NSString * _Nonnull)replaceName withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `fileName`：文件名称
- `replaceName`：修改替换的名称

### 获取当前使用的铃声信息

```objective-c
- (void)fbGetCurrentRingtoneInfoWithBlock:(FBGetRingtoneInfoBlock _Nonnull)fbBlock;

typedef void (^FBGetRingtoneInfoBlock)(FB_RET_CMD status, float progress, NSArray <FBRingtoneInfoModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：铃声信息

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

其中：[`FBListFileInfoModel`](#fblistfileinfomodel)

<a id="fb_ringtonetype"></a>

```objective-c
/** 铃声类型｜Ringtone types */
typedef NS_ENUM (NSInteger, FB_RINGTONETYPE) {
    FB_RINGTONETYPE_MESSAGE   = 0,     //消息提示音｜Message alert tone
    FB_RINGTONETYPE_CALL      = 1,     //来电铃声｜Incoming call ringtone
    FB_RINGTONETYPE_ALARM     = 10,    //闹钟铃声｜Alarm ringtone
};
```

### 设置当前使用的铃声信息

```objective-c
- (void)fbSetCurrentRingtoneInfoWithList:(NSArray <FBRingtoneInfoModel *> * _Nonnull)modelList withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `modelList`：铃声信息

参考：[`FBRingtoneInfoModel`](#fbringtoneinfomodel)

### 获取离线语音信息

```objective-c
- (void)fbGetOfflineVoiceInfoWithBlock:(FBGetOfflineVoiceInfoBlock _Nonnull)fbBlock;

typedef void (^FBGetOfflineVoiceInfoBlock)(FB_RET_CMD status, float progress, FBOfflineVoiceInfoModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：离线语音信息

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

### 设置设备授权码

```objective-c
- (void)fbSetDeviceAuthCodeWithList:(NSArray <FBDeviceAuthCodeModel *> * _Nonnull)modelList withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `modelList`：设备授权码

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

### 唤起手表艾闪渠道Agent付费二维码界面

```objective-c
- (void)fbBringsPaymentQRCodeWithUserid:(NSString * _Nonnull)userid withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `userid`：用户唯一ID

### 获取鼾宝信息

```objective-c
- (void)fbGetSnoreWithBlock:(FBGetSnoreBlock _Nonnull)fbBlock;

typedef void (^FBGetSnoreBlock)(FB_RET_CMD status, float progress, FBSnoreModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：鼾宝信息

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

其中：[`FB_DEVICEVIBRATELEVEL`](#fb_devicevibratelevel)

### 设置鼾宝信息

```objective-c
- (void)fbSetSnoreWithModel:(FBSnoreModel * _Nonnull)snoreModel withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `snoreModel`：鼾宝信息

参考：[`FBSnoreModel`](#fbsnoremodel)

### 获取鼾宝震动记录

```objective-c
- (void)fbGetSnoreRecordWithBlock:(FBGetSnoreRecordBlock _Nonnull)fbBlock;

typedef void (^FBGetSnoreRecordBlock)(FB_RET_CMD status, float progress, NSArray <FBSnoreRecordModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：鼾宝记录信息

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

其中：[`FB_DEVICEVIBRATELEVEL`](#fb_devicevibratelevel)

### 获取所有 NFC 卡片

```objective-c
- (void)fbGetAllNFCCardsWithBlock:(FBGetAllNFCCardsBlock _Nonnull)fbBlock;

typedef void (^FBGetAllNFCCardsBlock)(FB_RET_CMD status, float progress, NSArray <FBNFCCardModel *> * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：所有NFC卡片信息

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

### 获取 NFC 已激活的卡片

```objective-c
- (void)fbGetNFCActivatedCardWithBlock:(FBGetNFCCardBlock _Nonnull)fbBlock;

typedef void (^FBGetNFCCardBlock)(FB_RET_CMD status, float progress, FBNFCCardModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：已激活的卡片信息

参考：[`FBNFCCardModel`](#fbnfccardmodel)

### 创建 NFC 复制卡

```objective-c
- (void)fbCreateNFCCloneCard:(FBNFCCardModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`：卡片信息

参考：[`FBNFCCardModel`](#fbnfccardmodel)

### 设置 NFC 复制卡信息

```objective-c
- (void)fbSetNFCCloneCard:(FBNFCCardModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`：卡片信息

参考：[`FBNFCCardModel`](#fbnfccardmodel)

### 激活 NFC 卡片

```objective-c
- (void)fbActivateNFCCard:(NSString * _Nonnull)uid withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `uid`：卡片UID

### 修改 NFC 卡片

```objective-c
- (void)fbModifyNFCCard:(FBNFCCardModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`：卡片信息

参考：[`FBNFCCardModel`](#fbnfccardmodel)

### 创建 NFC 空白卡

```objective-c
- (void)fbCreateNFCBlankCard:(FBNFCCardModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`：卡片信息

参考：[`FBNFCCardModel`](#fbnfccardmodel)

### 禁用当前 NFC 卡片

```objective-c
- (void)fbDisableNFCCardWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 删除所有 NFC 卡片

```objective-c
- (void)fbDeleteAllNFCCardsWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 删除 NFC 卡片

```objective-c
- (void)fbDeleteNFCCard:(NSString * _Nonnull)uid withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `uid`：卡片UID

### 读取 NFC 卡片数据

```objective-c
- (void)fbReadNFCCardRawData:(NSString * _Nonnull)uid withBlock:(FBGetNFCCardBlock _Nonnull)fbBlock;

typedef void (^FBGetNFCCardBlock)(FB_RET_CMD status, float progress, FBNFCCardModel * _Nullable responseObject, NSError * _Nullable error);
```

- `uid`：卡片UID
- `responseObject`：NFC卡片信息

参考：[`FBNFCCardModel`](#fbnfccardmodel)

### 设置手表 NFC 进入读卡模式

```objective-c
- (void)fbSetNFCCardReaderModeWithBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

### 读取 NFC 秘钥的基础数据（待远程破解）

```objective-c
- (void)fbReadNFCBasicKeyDataWithBlock:(FBReadNFCBasicDataBlock _Nonnull)fbBlock;

typedef void (^FBReadNFCBasicDataBlock)(FB_RET_CMD status, float progress, NSData * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：NFC秘钥基础数据

### 设置 NFC 秘钥数据（已远程破解）

```objective-c
- (void)fbSetNFCKeyData:(NSData * _Nonnull)keyData withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `keyData`：秘钥数据

### 获取血压私人模式

```objective-c
- (void)fbGetBloodPressurePrivateModeWithBlock:(FBGetBloodPressureBlock _Nonnull)fbBlock;

typedef void (^FBGetBloodPressureBlock)(FB_RET_CMD status, float progress, FBBloodPressureModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：血压私人模式信息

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

### 设置血压私人模式

```objective-c
- (void)fbSetBloodPressurePrivateMode:(FBBloodPressureModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`：血压私人模式信息

参考：[`FBBloodPressureModel`](#fbbloodpressuremodel)

### 获取血液成分私人模式

```objective-c
- (void)fbGetBloodCompositionPrivateModeWithBlock:(FBGetBloodCompositionBlock _Nonnull)fbBlock;

typedef void (^FBGetBloodCompositionBlock)(FB_RET_CMD status, float progress, FBBloodCompositionModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：血液成分私人模式信息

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

### 设置血液成分私人模式

```objective-c
- (void)fbSetBloodCompositionPrivateMode:(FBBloodCompositionModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`：血液成分私人模式信息

参考：[`FBBloodCompositionModel`](#fbbloodcompositionmodel)

### 获取血糖私人模式

```objective-c
- (void)fbGetBloodSugarPrivateModeWithBlock:(FBGetBloodSugarBlock _Nonnull)fbBlock;

typedef void (^FBGetBloodSugarBlock)(FB_RET_CMD status, float progress, FBBloodSugarModel * _Nullable responseObject, NSError * _Nullable error);
```

- `responseObject`：血糖私人模式信息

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

### 设置血糖私人模式

```objective-c
- (void)fbSetBloodSugarPrivateMode:(FBBloodSugarModel * _Nonnull)model withBlock:(FBResultCallBackBlock _Nonnull)fbBlock;
```

- `model`：血糖私人模式信息

参考：[`FBBloodSugarModel`](#fbbloodsugarmodel)

> 以下接口为内部使用，请改用 [`FBBluetoothOTA`](#ota工具apifbbluetoothota) 并传入对应的 OTA 类型：`fbSynchronizeTheCustomDialData:otaType:withBlock:`、`fbSynchronousOnlineDialData:otaType:withBlock:`、`fbPushCustomMotionCategoryData:withBlock:`、`fbPushCustomMultipleMotionCategoryData:withOTAType:withBlock:`、`fbSynchronizeAGPSEphemerisData:withBlock:`、`fbSynchronousSubpackageCompressData:withOtaType:withBlock:`。

## 获取流数据API（FBAtCommand）

### 接收实时数据流

调用 `fbUpDataStreamData:withBlock:` 开启数据流后，有数据更新时，设备会按设定的时间间隔通过此回调返回数据。

```objective-c
- (void)fbStreamDataHandlerWithBlock:(FBStreamDataHandlerBlock _Nonnull)fbBlock;

typedef void (^FBStreamDataHandlerBlock)(FBStreamDataModel * responseObject);
```

- `responseObject`：实时数据流信息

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

其中：[`FB_CURRENTHEARTRANGE`](#fb_currentheartrange)

### 接收实时游戏数据流

调用 `fbSetGameStart:withGameId:withBlock:` 启动游戏后，设备通过此回调返回实时游戏数据。

```objective-c
- (void)fbGameStreamDataHandlerWithBlock:(FBGameStreamDataHandlerBlock _Nonnull)fbBlock;

typedef void (^FBGameStreamDataHandlerBlock)(FBGameStreamDataModel * responseObject);
```

- `responseObject`：实时游戏数据流信息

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

## OTA工具API（FBBluetoothOTA）

通过 `FBBluetoothOTA.sharedInstance` 使用。⚠️ 为避免变砖，请先确认项目是否支持对应的 OTA 类型。

### 属性

| 属性 | 类型 | 说明 |
| :--- | :--- | :--- |
| `sendTimerOut` | `uint8_t` | OTA升级响应超时（单位秒），至少30，默认30，部分OTA可能会多次重启设备，可能需要将此值设置大一些 |
| `isCheckPower` | `BOOL` | OTA升级是否检查电量，电量应不低于30%，默认YES |
| `hasReorderedFiles` | `BOOL` | 指示升级文件是否重新排序，YES重新排序，NO使用原厂默认排序，默认YES重新排序 |

### 传入不同的OTAType进行OTA数据同步

```objective-c
- (void)fbStartCheckingOTAWithBinFileData:(NSData * _Nonnull)binFile withOTAType:(FB_OTANOTIFICATION)OTAType withBlock:(FBSetOtaUpgradeManagerBlock _Nonnull)fbBlock;

typedef void (^FBSetOtaUpgradeManagerBlock)(FB_RET_CMD status, FBProgressModel * _Nullable progress, FBOTADoneModel * _Nullable responseObject, NSError * _Nullable error);
```

- `binFile`：bin文件
- `OTAType`：OTA类型
- `responseObject`：OTA完成信息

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

传入的bin文件数据需满足以下条件之一：

1. Realtek Tool生成的单个bin的MP格式文件
2. Realtek Pack Tool（Windows）打包生成的包含多个bin的打包文件
3. 旧版本实现的纯bin文件（不推荐）
4. 自定义表盘bin文件，使用 `fbGenerateCustomDialBinFileDataWithDialModel:` 或 `fbGenerateMultiProjectCustomDialBinFileDataWithDialsModel:` 生成
5. 多运动类型压缩bin文件，使用 `fbGenerateCustomMultipleMotionBinFileDataWithItems:isBuilt_in:` 生成
6. 如果 `FBAllConfigObject.firmwareConfig.chipManufacturer == FB_CHIPMANUFACTURERTYPE_HISI`（海思芯片），无论什么bin文件类型，都需要先使用 `createFileName:withFileData:withOTAType:` 增加文件信息

## 数据处理工具API（FBCustomDataTools）

`-` 开头的方法通过 `FBCustomDataTools.sharedInstance` 使用，`+` 开头的方法直接用类名调用。

### 生成自定义表盘bin文件数据

```objective-c
- (FBCustomDialResult *)fbGenerateCustomDialBinFileDataWithDialModel:(FBCustomDialModel * _Nonnull)dialModel;
```

- `dialModel`：自定义表盘参数模型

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

### 视频转码、创建GIF图、获取视频首帧图片

依赖 HS 模块中的 FFmpeg。用于制作视频表盘时，把返回的 `finalVideoPath` 赋值给 `FBCustomDialModel.dialVideoPath`。

```objective-c
+ (void)fbHandleVideoDialWithPath:(NSString * _Nonnull)videoPath
                      contentMode:(FB_VIDEOCONTENTMODE)contentMode
                        scaleRect:(CGRect)scaleRect
                        timeRange:(NSRange)timeRange
                       clearAudio:(BOOL)clearAudio
                         callback:(void(^)(FBCustomDialVideoModel * _Nullable videoModel, NSError * _Nullable error))callback;
```

- `videoPath`：将要处理的视频路径
- `contentMode`：显示模式
- `scaleRect`：裁剪矩形范围，仅FB_VIDEOCONTENTMODE_SCALETORECT模式有效；其他模式置CGRectZero即可
- `timeRange`：裁剪时间范围，location:起始秒，length:时长；不裁剪全置0即可
- `clearAudio`：视频是否去除音频（如果视频用于制作表盘，那么应该设置为YES）
- `callback`：结果回调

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

### 音频PCM格式转换成MP3格式

依赖 HS 模块中的 FFmpeg。

```objective-c
+ (void)fbHandleAudioPCMToMP3:(NSData *)pcmData
                   sampleRate:(int)sampleRate
                     channels:(int)channels
                     callback:(void(^)(NSData * _Nullable mp3Data, double duration, NSError * _Nullable error))callback;
```

- `pcmData`：PCM数据，位深16位
- `sampleRate`：PCM采样率
- `channels`：PCM声道数，1表示单声道，2表示立体声
- `callback`：回调，duration单位秒

### TXT电子书UTF8编码

```objective-c
+ (void)fbHandleEBookUTF8EncodingWithFilePath:(NSString * _Nonnull)eBookFilePath
                                 callback:(void(^)(NSData * _Nullable eBookData, NSError * _Nullable error))callback;
```

- `eBookFilePath`：将要处理的电子书TXT文件路径
- `callback`：结果回调，`eBookData` 为UTF8编码后的数据

### 检查多项目自定义表盘空间是否足够

由于表盘内存空间有限，自定义内容最多不能超过16个控件，不同样式所占用的控件个数都有所不同。添加自定义内容前需要检查表盘空间是否足够。

返回值：YES溢出，NO正常

```objective-c
+ (BOOL)checkForOverflow:(NSArray <FBCustomDialItem *> *)items;
```

- `items`：自定义的选项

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

### 单个组件中的控件数量

返回值：控件的数量

```objective-c
+ (int)numberOfControlsInSingleItem:(FBCustomDialItem *)item;
```

- `item`：自定义的选项

参考：[`FBCustomDialItem`](#fbcustomdialitem)

### 所有组件中的控件数量

返回值：控件的数量

```objective-c
+ (int)numberOfControlsInAllItems:(NSArray <FBCustomDialItem *> *)items;
```

- `items`：自定义的选项

参考：[`FBCustomDialItem`](#fbcustomdialitem)

### 生成多项目自定义表盘bin文件数据

```objective-c
- (NSData *)fbGenerateMultiProjectCustomDialBinFileDataWithDialsModel:(FBMultipleCustomDialsModel * _Nonnull)dialsModel;
```

- `dialsModel`：自定义表盘参数模型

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

其中：[`FBCustomDialItem`](#fbcustomdialitem)

### 多个运动类型Bin文件压缩合并成一个Bin文件

具体支持的 items 最大个数不能超过 `FBAllConfigObject.firmwareConfig.supportMultipleSportsCount` 设备支持个数

根据 `FBAllConfigObject.firmwareConfig.supportMultipleSports` 来标识需要使用压缩合并，再去启动OTA

```objective-c
- (NSData *)fbGenerateCustomMultipleMotionBinFileDataWithItems:(NSArray <NSData *> * _Nonnull)items isBuilt_in:(FB_OTANOTIFICATION)isBuilt_in;
```

- `items`：自定义运动类型bin文件数组
- `isBuilt_in`：OTA类型。`FB_OTANotification_Multi_Sport`：推送自定义多运动；`FB_OTANotification_Multi_Sport_Built_in`：厂线推送内置多运动。不支持其他值

参考：[`FB_OTANOTIFICATION`](#fb_otanotification)

### 生成AGPS星历bin文件数据（多个星历Bin文件合并成一个Bin文件）

```objective-c
- (NSData *)fbGenerateAGPSEphemerisBinFileDataWithModel:(FBAGPSEphemerisModel* _Nonnull)ephemerisModel;
```

- `ephemerisModel`：AGPS星历bin文件参数模型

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

### OTA文件增加文件信息（仅用于海思芯片方案）

```objective-c
+ (NSData *)createFileName:(NSString * _Nonnull)fileName withFileData:(NSData * _Nonnull)fileData withOTAType:(FB_OTANOTIFICATION)OTAType;
```

- `fileName`：文件完整名称（包含.文件后缀）
- `fileData`：原始文件数据
- `OTAType`：OTA类型

参考：[`FB_OTANOTIFICATION`](#fb_otanotification)

⚠️ `fileName` 必须严格遵守以下文件命名规则。`L******` 中的 `******` 为文件大小，`xxxxxxxxxx` 为时间戳：

| OTA类型 | 文件名称 | 说明 |
| :--- | :--- | :--- |
| `FB_OTANotification_Firmware` | `update.fwpkg` | 固定命名 |
| `FB_OTANotification_ClockDial` | `Dial_online_L******_xxxxxxxxxx_AAAA.bin` | `AAAA`为唯一ID |
| `FB_OTANotification_CustomClockDial` | `Dial_photo_L******_xxxxxxxxxx.bin` |  |
| `FB_OTANotification_AGPS_Ephemeris` | - | 无需重新命名，即用原始文件的名称 |
| `FB_OTANotification_JS_App` | `JS_AAAA_BBBB_L******_xxxxxxxxxx.bin` | `AAAA`为应用唯一ID，`BBBB`为版本号 |
| `FB_OTANotification_eBooks` | `EBooks_L******_xxxxxxxxxx_AAAA_BBBB.txt` | `AAAA`为唯一ID，`BBBB`为显示名称 |
| `FB_OTANotification_Video` | `Video_L******_xxxxxxxxxx_AAAA_BBBB.mp4` | `AAAA`为唯一ID，`BBBB`为显示名称 |
| `FB_OTANotification_Music` | `Music_L******_xxxxxxxxxx_AAAA_BBBB.mp3` | `AAAA`为唯一ID，`BBBB`为显示名称 |
| `FB_OTANotification_Ring_Message` | `MessSound_L******_xxxxxxxxxx_AAAA_BBBB.mp3` | `AAAA`为唯一ID，`BBBB`为显示名称 |
| `FB_OTANotification_Ring_Call` | `CallSound_L******_xxxxxxxxxx_AAAA_BBBB.mp3` | `AAAA`为唯一ID，`BBBB`为显示名称 |
| `FB_OTANotification_Ring_Alarm` | `ClockSound_L******_xxxxxxxxxx_AAAA_BBBB.mp3` | `AAAA`为唯一ID，`BBBB`为显示名称 |
| `FB_OTANotification_OfflineVoice_Package` | - | 无需重新命名，即用原始文件的名称 |
| `FB_OTANotification_Album_Image` | `Photo_L******_xxxxxxxxxx.bin` |  |
| `FB_OTANotification_Avatar_Image` | `Avatar_L******_xxxxxxxxxx.bin` |  |
| `FB_OTANotification_WeChatAvatar_Image` | `Wechat_L******_wechat_avatar.bin` |  |
| `FB_OTANotification_WeChat_Voice` | `WeChatVoice_L******_AAAA_xxxxxxxxxx.mp3` | `AAAA`为消息序列号，`xxxxxxxxxx`为消息时间戳 |

### 处理图片

```objective-c
+ (NSData *)processingImage:(UIImage * _Nonnull)image ratio:(float)ratio;
```

- `image`：待处理的图片
- `ratio`：处理的比例，1则默认按手表分辨率处理

### NFC破解

依赖 HS 模块中的 `slm_remote_iOS.framework`。输入数据来自 `fbReadNFCBasicKeyDataWithBlock:`，破解结果通过 `fbSetNFCKeyData:withBlock:` 发给手表。

```objective-c
+ (void)nfcCrackingInputData:(NSData *)inputData callback:(void(^)(NSData *outputData))callback;
```

- `inputData`：待破解的数据
- `callback`：结果回调，`outputData` 为破解后的数据

## 支付卡片API（FBPayCommand）

支付卡片功能需要安装 `Fission_Sdk_iOS/Pay` 模块。通过 `FBPayCommand.sharedInstance` 使用，接口按调用顺序排列。调用前先确认 `FBAllConfigObject.firmwareConfig.supportInfineonWalletPayment` 为 YES。

### 使用前准备

1. 把英飞凌提供的 `config.plist` 加入 App target。地址、OEM、分组和型号都从这里读取。
2. 英飞凌要求 App 集成 Firebase（FirebaseCore、FirebaseMessaging）。Firebase 由 App 自行安装，可用 CocoaPods，或官方推荐的 Swift Package Manager，以下由 App 完成：
   - 安装 Firebase。CocoaPods 添加 `Firebase/Core` 和 `Firebase/Messaging`；Swift Package Manager 添加仓库 `https://github.com/firebase/firebase-ios-sdk`，勾选 `FirebaseCore` 和 `FirebaseMessaging`。
   - 把 `GoogleService-Info.plist` 加入 App target，其中的 `BUNDLE_ID` 要和 App 一致。文件从 Firebase 控制台或英飞凌 PORTAL 获取。
   - 在 Firebase 控制台上传 APNs 密钥，工程开启 `Push Notifications`，以及 `Background Modes` 里的 `Remote notifications`。
   - App 启动时调用 `[FIRApp configure]` 和 `registerForRemoteNotifications`，拿到 device token 后赋给 `[FIRMessaging messaging].APNSToken`。
   - 登录前用 `[[FIRMessaging messaging] tokenWithCompletion:]` 取 FCM token，登录时传入。
   - 登录后用 `[[FIRMessaging messaging] subscribeToTopic:]` 订阅 `fbPayPushTopics` 返回的 topic，否则可能收不到解除关联和强制退出的推送。
   - 收到的推送原样转给 `fbPayForwardRemoteNotificationToSecora:completion:`。开卡、交易记录、云端删卡、解除关联和强制退出都要用到推送。
3. 英飞凌要求开启 App Attest。在 Apple Developer 中为对应 App ID 勾选 `App Attest`，在 Xcode 的 `Signing & Capabilities` 中添加 `App Attest`，并在对应 `xxx.entitlements` 中把 `App Attest Environment` 设为 `production`。

![App ID App Attest](Resources/009.png)

![Xcode App Attest](Resources/010.png)

```xml
<key>com.apple.developer.devicecheck.appattest-environment</key>
<string>production</string>
```

4. 在 `Info.plist` 的 `CFBundleURLTypes` 注册 URL Scheme，用于银行验证后回到 App。有多个时，SDK 使用第一个。
5. 调用支付接口前，先确认 `FBAllConfigObject.firmwareConfig.supportInfineonWalletPayment` 为 YES。

**代码示例，在 AppDelegate 中接入 Firebase 和系统回调：**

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

### 调用顺序

1. **监听与系统回调**：App 启动后尽早注册监听，并接好推送和 URL 回调。
2. **登录**：`fbPayHasWalletSession` 为 NO 时，`fbPayPrepareLoginWithBlock:` → App 拉起 Apple、Google 或 Cognito 登录 → 取 FCM token → `fbPayLoginWithIdToken:fcmToken:email:block:` → 订阅 `fbPayPushTopics` 返回的 topic。
3. **卡片列表**：登录并连上手表后调用 `fbPayRefreshCardsWithBlock:`，每次重新连接后也要调用。
4. **支付密码**：添卡前必须先设置。
5. **添卡**：按 5.1 → 5.7 依次调用，5.5、5.6 仅在需要验证时调用。中途结束调用 `fbPayStopAddCardCancelled:block:`。
6. **卡片管理**：同步修改、删除、清空。
7. **出厂重置脚本**：登录并连上手表后，调用 `fbPayPushFactoryResetScriptWithBlock:` 把安全单元出厂重置脚本存到手表。脚本只存储，恢复出厂时由手表本地执行。
8. **解除关联与退出**：需要解除关联时，先 `fbPayUnlinkDeviceWithBlock:` 再 `fbPayLogoutWithBlock:`，退出后取消订阅 topic。只断开蓝牙不会解除关联。

```mermaid
flowchart TD
    A[5.1 开始添卡] --> B[5.2 录卡]
    B --> C[5.3 检查资格并获取条款]
    C --> D[5.4 接受条款后开通]
    D --> E{需要验证?}
    E -- 是 --> F[5.5 选择验证方式]
    F --> G[5.6 验证后继续开通]
    G --> H[5.7 完成添卡]
    E -- 否 --> H
```

**代码示例，开始添卡并处理常见错误：**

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

### 错误码

| 常量 | 说明 |
| :--- | :--- |
| `FBPayPasscodeRequiredCode` | 安全单元还没有支付密码。先调 `fbPayNotifyPin:block:` 设密，再重新添卡 |
| `FBPayPasscodeBlockedCode` | 支付密码已被锁死 |
| `FBPayDeviceLinkedToOtherUserCode` | 手表还关联着其他支付账号。用户确认后调 `fbPayTransferDeviceWithBlock:`，再重新刷新或添卡 |
| `FBPayVerificationUnavailableCode` | 本机没有这张卡的验证方式，不能继续验证，只能删除后重新添加 |

结果回调的通用定义，`error` 为 nil 时代表成功：

```objective-c
typedef void (^FBPayResultBlock)(NSError * _Nullable error);
```

### 1. 监听与系统回调

#### 监听卡片列表变化

卡片列表变化，包括手表发起的删卡、清空和设默认卡。传 nil 取消监听

```objective-c
- (void)fbPayOnCardsChanged:(nullable FBPayCardsChangedBlock)block;

typedef void (^FBPayCardsChangedBlock)(NSArray<FBPayCard *> * _Nullable cards, NSError * _Nullable error);
```

- `cards`：当前已同步到手表的卡片
- `error`：错误信息，为 nil 时代表成功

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

#### 监听手表请求添卡

手表请求添卡，收到后调 `fbPayBeginAddCardWithBlock:` 进入添卡流程，不能添卡时调 `fbPayStopAddCardCancelled:block:`。传 nil 取消监听

```objective-c
- (void)fbPayOnWatchAddCard:(nullable FBPayWatchAddCardBlock)block;

typedef void (^FBPayWatchAddCardBlock)(void);
```

#### 监听手表发起的支付操作

手表发起删卡、清空或设默认卡时回调，用来显示和关闭加载提示。收到手表指令就回调开始；如果要等前面的支付任务，轮到执行时会再回调一次开始。结束只回调一次，在 `fbPayOnCardsChanged:` 之前。传 nil 取消监听

```objective-c
- (void)fbPayOnWatchOperation:(nullable FBPayWatchOperationBlock)block;

typedef void (^FBPayWatchOperationBlock)(FB_PAYWATCHOPERATION operation, BOOL finished, NSError * _Nullable error);
```

- `operation`：操作类型
- `finished`：NO 表示开始，YES 表示结束
- `error`：结束时的错误信息，为 nil 时代表成功

<a id="fb_paywatchoperation"></a>

```objective-c
/** 手表发起的支付操作｜Payment operation started on the watch */
typedef NS_ENUM(NSInteger, FB_PAYWATCHOPERATION) {
    FB_PAYWATCHOPERATION_DELETECARD = 1, //删除一张卡｜Delete one card
    FB_PAYWATCHOPERATION_CLEARCARDS = 2, //清除全部卡｜Delete all cards
    FB_PAYWATCHOPERATION_SETDEFAULT = 3, //设置默认卡｜Set the default card
};
```

#### 监听支付账号被强制退出

本机支付账号被强制退出时回调，例如登录的设备数超过上限。只在推送针对本机时回调。传 nil 取消监听

收到后调用 `fbPayLogoutWithBlock:`，再提示用户重新登录。这时即使退出返回错误，本地会话也会清除。App 可能在后台被推送唤醒，要在启动时就注册

```objective-c
- (void)fbPayOnDeviceLogout:(nullable FBPayDeviceLogoutBlock)block;

typedef void (^FBPayDeviceLogoutBlock)(NSString * _Nullable reason, NSString * _Nullable message);
```

- `reason`：原因代码，例如 `MAX_DEVICE_LIMIT_REACHED`，可能为空
- `message`：提示文字，可能为空

**代码示例：**

```objective-c
[FBPayCommand.sharedInstance fbPayOnDeviceLogout:^(NSString * _Nullable reason, NSString * _Nullable message) {
    [FBPayCommand.sharedInstance fbPayLogoutWithBlock:^(NSError * _Nullable error) {
        // 取消订阅 topic，提示用户重新登录
    }];
}];
```

#### 转发远端推送

把远端推送交给 Secora，在 `application:didReceiveRemoteNotification:fetchCompletionHandler:` 里调用。Firebase 的接入见「使用前准备」

删卡和解除关联会接着拉取删除脚本并在手表上执行。和本机手表无关的解除关联推送会忽略。handled 为 YES 表示本地卡片、设备或登录状态有变化

```objective-c
+ (void)fbPayForwardRemoteNotificationToSecora:(NSDictionary *)userInfo
                                     completion:(void (^ _Nullable)(BOOL handled))completion;
```

#### 处理银行验证回调URL

银行应用或网页通过 URL Scheme 回到 App 时调用。返回 YES 表示这是添卡验证回调

```objective-c
+ (BOOL)fbPayHandleIssuerCallbackURL:(NSURL *)url;
```

### 2. 登录

#### 是否已有钱包会话

本地是否还有钱包会话。退出登录后为 NO

```objective-c
+ (BOOL)fbPayHasWalletSession;
```

#### 登录前的准备

登录前的准备，每次拉起登录界面之前调用

nonce 不为空时必须写进登录请求：Apple 写 `ASAuthorizationAppleIDRequest.nonce`，Google 写 Sign-In nonce，Cognito 写 `clientMetadata.nonce`。设备证明关闭时 nonce 为空

```objective-c
- (void)fbPayPrepareLoginWithBlock:(void (^)(NSString * _Nullable nonce, NSError * _Nullable error))block;
```

#### 登录支付账号

用 identity token（JWT）登录，不要传 access token

fcmToken 必传，从 Firebase 获取，不是 APNs 的 device token。email 有则传入

```objective-c
- (void)fbPayLoginWithIdToken:(NSString *)idToken fcmToken:(NSString *)fcmToken email:(nullable NSString *)email block:(FBPayResultBlock)block;
```

#### 获取要订阅的推送topic

要用 Firebase 订阅的 topic，没有登录时为空

登录成功后和每次 FCM token 更新后订阅。退出后这里返回空，App 要记住订阅过的 topic，退出后取消订阅

```objective-c
+ (NSArray<NSString *> *)fbPayPushTopics;
```

**代码示例：**

```objective-c
for (NSString *topic in [FBPayCommand fbPayPushTopics]) {
    [[FIRMessaging messaging] subscribeToTopic:topic];
}
```

### 3. 卡片列表

#### 获取本地卡片

当前手表在本地卡库里的卡，同步返回，不访问网络和手表

```objective-c
+ (NSArray<FBPayCard *> *)fbPayLocalCards;
```

参考：[`FBPayCard`](#fbpaycard)

#### 刷新卡片并同步给手表

以账户里的卡为准刷新列表，并整表同步给手表。结果通过 `fbPayOnCardsChanged:` 返回。手表关联着其他账号时返回 `FBPayDeviceLinkedToOtherUserCode`

```objective-c
- (void)fbPayRefreshCardsWithBlock:(FBPayResultBlock)block;
```

### 4. 支付密码

#### 设置支付密码

设置 4 位支付密码：先写入安全单元，再通知手表。需要先登录。四位相同或连续递增、递减的弱密码会被拒绝

```objective-c
- (void)fbPayNotifyPin:(NSString *)pin block:(FBPayResultBlock)block;
```

#### 删除支付密码

删除支付密码，不删除银行卡。需要先登录

```objective-c
- (void)fbPayDeletePinWithBlock:(FBPayResultBlock)block;
```

### 5. 添卡

#### 5.1 开始添卡

开始添卡：注册设备、检查支付密码。App 手动添卡时通知手表进入添卡页并等它回复，手表发起的不再通知。没有支付密码时返回 `FBPayPasscodeRequiredCode`，手表关联着其他账号时返回 `FBPayDeviceLinkedToOtherUserCode`。这两种情况处理后重新调用本接口，用户放弃则调 `fbPayStopAddCardCancelled:block:`

```objective-c
- (void)fbPayBeginAddCardWithBlock:(FBPayResultBlock)block;
```

#### 把手表转到当前支付账号

刷新卡片或开始添卡返回 `FBPayDeviceLinkedToOtherUserCode` 时使用：把手表从其他支付账号转到当前账号

会删除原账号在这只手表上的全部卡片和支付密码，不能恢复，必须先让用户确认。成功后重新刷新卡片或添卡，添卡前要重新设置支付密码

```objective-c
- (void)fbPayTransferDeviceWithBlock:(FBPayResultBlock)block;
```

#### 继续验证未完成的卡

继续验证一张没有完成验证的卡，不用重新录卡。代替 5.1 到 5.4，成功后接 5.5、5.6、5.7

card 的 status 为 Pending 且 cardDecision 不是 APPROVED 时可用。authMethods 格式同 5.4。5.7 的 cards 里用这张卡替换原来那张，不要重复加入

验证方式保存在当时添卡的手机上，找不到时返回 `FBPayVerificationUnavailableCode`，此时没有通知手表。其他错误和放弃时的处理同 5.1，中途退出不会删除这张卡

```objective-c
- (void)fbPayContinuePendingCard:(FBPayCard *)card block:(void (^)(NSArray<NSDictionary<NSString *, NSString *> *> * _Nullable authMethods, NSError * _Nullable error))block;
```

参考：[`FBPayCard`](#fbpaycard)

#### 5.2 打开录卡界面

打开录卡界面，只录卡不开通。configuration 传 nil 使用默认界面

```objective-c
- (void)fbPayCaptureCardEntryFromViewController:(UIViewController *)viewController configuration:(nullable FBPayCardUIConfig *)configuration block:(FBPayCardEntryBlock)block;

typedef void (^FBPayCardEntryBlock)(FBPayCard * _Nullable card, NSError * _Nullable error);
```

- `card`：脱敏后的卡片
- `error`：错误信息，为 nil 时代表成功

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

参考：[`FBPayCard`](#fbpaycard)

#### 5.3 检查资格并获取条款

检查资格、在手表上安装，再取条款。scheme 用录卡返回的卡组织。terms 为空时直接进入下一步

```objective-c
- (void)fbPayPrepareCardTermsWithScheme:(NSString *)scheme block:(void (^)(NSString * _Nullable terms, NSError * _Nullable error))block;
```

#### 5.4 接受条款后开通

用户接受条款后开通

直接开通成功返回 card，其中只有 referenceNumber。需要额外验证时返回 authMethods，此时 card 和 error 都为空

authMethods 每项含 id、key、type、value、action，action 为 otp、browser、issuer 或 phone

```objective-c
- (void)fbPayContinueCardAfterTermsWithBlock:(void (^)(FBPayCard * _Nullable card, NSArray<NSDictionary<NSString *, NSString *> *> * _Nullable authMethods, NSError * _Nullable error))block;
```

参考：[`FBPayCard`](#fbpaycard)

#### 5.5 选择验证方式

选择一种验证方式。otp 会发送验证码。其他方式在 action 里返回 url，由 App 打开

```objective-c
- (void)fbPaySelectAuthenticationMethod:(NSDictionary<NSString *, NSString *> *)method
                                  block:(void (^)(NSDictionary * _Nullable action, NSError * _Nullable error))block;
```

#### 5.6 验证后继续开通

验证后继续开通。otp 传验证码；其他方式传 nil，在打开 url 后调用

```objective-c
- (void)fbPayResumeProvisionWithCode:(nullable NSString *)code card:(FBPayCard *)card block:(FBPayCardEntryBlock)block;

typedef void (^FBPayCardEntryBlock)(FBPayCard * _Nullable card, NSError * _Nullable error);
```

- `card`：脱敏后的卡片
- `error`：错误信息，为 nil 时代表成功

参考：[`FBPayCard`](#fbpaycard)

#### 5.7 完成添卡

完成添卡。cards 传包含新卡的完整列表，同步给手表后通知添卡成功。默认卡由 App 用 isDefault 指定，没有指定时保留账户现有的默认卡，SDK 不会自动选

```objective-c
- (void)fbPayFinishAddCardWithCards:(NSArray<FBPayCard *> *)cards block:(FBPayResultBlock)block;
```

参考：[`FBPayCard`](#fbpaycard)

#### 中途结束添卡

中途结束添卡。用户主动退出传 YES，添卡失败传 NO。正在等待的验证会立即结束，并回调取消错误

```objective-c
- (void)fbPayStopAddCardCancelled:(BOOL)cancelled block:(FBPayResultBlock)block;
```

### 6. 卡片管理

#### 同步卡片修改

修改昵称、默认卡、冻结状态或顺序后，传完整列表同步给手表

```objective-c
- (void)fbPaySyncCards:(NSArray<FBPayCard *> *)cards block:(FBPayResultBlock)block;
```

参考：[`FBPayCard`](#fbpaycard)

#### 删除一张卡

删除一张卡：先删云端和安全单元，再删手表上的卡，手表确认后回调成功。card 没有 referenceNumber 时不做处理，直接返回成功

```objective-c
- (void)fbPayDeleteCard:(FBPayCard *)card block:(FBPayResultBlock)block;
```

参考：[`FBPayCard`](#fbpaycard)

#### 清除全部卡片

清除这只手表上的全部卡片，保留设备关联

```objective-c
- (void)fbPayClearCardsWithBlock:(FBPayResultBlock)block;
```

### 7. 出厂重置脚本

#### 获取并推送安全单元出厂重置脚本

从云端获取安全单元出厂重置脚本，并用 `0704H` 存到手表。需要先登录并连上手表。手表回 `8704H` 且 CRC 一致后回调成功。脚本只存储，收包时不执行；手表确认恢复出厂后本地执行。手机等待 30 秒。

```objective-c
- (void)fbPayPushFactoryResetScriptWithBlock:(FBPayResultBlock)block;
```

### 8. 解除关联与退出

#### 解除手表与支付账号的关联

解除手表与支付账号的关联，并执行云端返回的删除脚本。再次添卡时会重新注册

```objective-c
- (void)fbPayUnlinkDeviceWithBlock:(FBPayResultBlock)block;
```

#### 退出支付账号

```objective-c
- (void)fbPayLogoutWithBlock:(FBPayResultBlock)block;
```

## 百度/AI相关API（FBBaiduCloudKit）

方法直接用类名调用，属性通过 `FBBaiduCloudKit.sharedInstance` 读取。

### 属性

| 属性 | 类型 | 说明 |
| :--- | :--- | :--- |
| `allowStreamReply` | `BOOL` | 是否支持通过流式方式回复，仅外部只读 |
| `allowJSICommand` | `BOOL` | 是否支持通过JSI命令回复，仅外部只读 |
| `allowOpus` | `BOOL` | 是否支持通过opus格式音频，仅外部只读 |

### 请求打开JS百度导航应用

```objective-c
+ (void)requestOpenJsBaiduNaviAppWithCallback:(void(^)(NSError * _Nullable error))callback;
```

- `callback`：结果回调

### 请求同步JS百度导航数据

```objective-c
+ (void)requestSyncJsBaiduNaviInfo:(FBBaiduNaviModel * _Nonnull)model callback:(void(^)(NSError * _Nullable error))callback;
```

- `model`：导航诱导数据
- `callback`：结果回调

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

### 设备录音PCM数据回调

```objective-c
+ (void)deviceRecordingPcmDataWithCallback:(void(^)(NSData * _Nullable pcmData))callback;
```

- `callback`：PCM数据回调

### 设备动作类型回调

```objective-c
+ (void)deviceActionTypeWithCallback:(void(^)(FB_DEVICEACTIONTYPE actionType, FB_JSAPPLICATIONTYPE appType, NSString *content))callback;
```

- `callback`：回调动作类型、JS应用类型和内容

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

### 通知手表APP前后台状态、网络状态变更

```objective-c
+ (void)notifyAppStatusWithCallback:(void(^)(NSError * _Nullable error))callback;
```

- `callback`：结果回调

### 请求同步数据至设备

```objective-c
+ (void)requestSyncType:(FB_JSAPPLICATIONTYPE)appType result:(FB_JSAPPLICATIONRESULTS)result text:(NSString * _Nullable)text isEnd:(BOOL)isEnd callback:(void(^)(NSError * _Nullable error))callback;
```

- `appType`：JS类型
- `result`：结果类型
- `text`：文字内容
- `isEnd`：文字是否结束
- `callback`：结果回调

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

参考：[`FB_JSAPPLICATIONTYPE`](#fb_jsapplicationtype)

## 错误码枚举定义 FB_RET_CMD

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

## 运动模式枚举定义 FB_MOTIONMODE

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
