### 2.7.6

#### SDK

- 适配 Xcode 27。更新播放器当前窗口的查找逻辑，优先使用活跃的窗口场景。
- 最低支持版本由 iOS 11 调整为 iOS 15。

#### Demo

- 适配 Xcode 27 和 Scene 生命周期，修复短视频 Feed 首次进入时底部留空。
- 点播和短视频播放示例增加快进与快退按钮，默认步长为 15 秒，可按需配置。
- 修复多个视频同时下载时，切换视频可能显示其他视频下载进度的问题。

#### 下载集成

- 从旧版 `PLVVodSDK` 迁移缓存时，请设置 `PLVDownloadMediaManager` 单例的 `previousDownloadDir`。
- 使用新版下载功能前，请先调用 `setAccountID`。初始化及下载中心用法见 Demo。

### 2.7.5
### Added

- [SDK] 新增 `setSdkNameSuffix:`，可在 SDK 名称后追加标识（如 uniapp、flutter），用于 User-Agent、日志和统计，适配跨端 SDK



# 注意：
## 旧版点播PLVVodSDK，升级到新版本点播PolyvMediaPlayerSDK，必须设置 单例PLVDownloadMediaManager 的 previousDownloadDir 属性，用于缓存视频的迁移
## 新版PolyvMediaPlayerSDK 下载功能的使用，必须调用setAccountID 方法，用于初始化设置
## 下载功能使用，具体参考DEMO中AppDelegate 的配置，和下载中心api 使用


### 2.7.4
### Added

- [SDK] 支持 Apple Silicon 模拟器（arm64 simulator），产物改为 XCFramework（ios-arm64 + ios-arm64_x86_64-simulator）
- [SDK] 升级 PLVIJKPlayer 至 0.15.6（含 arm64-sim XCFramework）

### Changed

- [SDK] 移除 iphonesimulator 下 EXCLUDED_ARCHS=arm64
- [DEMO] Podfile post_install 改为删除 EXCLUDED_ARCHS（与 VOD 一致）



# 注意：
## 旧版点播PLVVodSDK，升级到新版本点播PolyvMediaPlayerSDK，必须设置 单例PLVDownloadMediaManager 的 previousDownloadDir 属性，用于缓存视频的迁移
## 新版PolyvMediaPlayerSDK 下载功能的使用，必须调用setAccountID 方法，用于初始化设置
## 下载功能使用，具体参考DEMO中AppDelegate 的配置，和下载中心api 使用



### 2.7.2
### Added

- [DEMO] 新增弹幕功能
- [DEMO] 播放器画面支持手势缩放
- [DEMO] 新增知识清单


### Fixed

- [DEMO] 小窗黑屏修复


# 注意：
## 旧版点播PLVVodSDK，升级到新版本点播PolyvMediaPlayerSDK，必须设置 单例PLVDownloadMediaManager 的 previousDownloadDir 属性，用于缓存视频的迁移
## 新版PolyvMediaPlayerSDK 下载功能的使用，必须调用setAccountID 方法，用于初始化设置
## 下载功能使用，具体参考DEMO中AppDelegate 的配置，和下载中心api 使用


### 2.7.1
### Added
- [SDK] 支持动态域名调度

### Changed

- [SDK] httpdns 预解析优化
- [SDK] Viewlog 参数优化



# 注意：
## 旧版点播PLVVodSDK，升级到新版本点播PolyvMediaPlayerSDK，必须设置 单例PLVDownloadMediaManager 的 previousDownloadDir 属性，用于缓存视频的迁移
## 新版PolyvMediaPlayerSDK 下载功能的使用，必须调用setAccountID 方法，用于初始化设置
## 下载功能使用，具体参考DEMO中AppDelegate 的配置，和下载中心api 使用



### 2.7.0
### Added
- [DEMO] 播放器倍速设置统一为7档
- [DEMO] 支持切换视频示例

### Changed

- [DEMO] iOS26&XCode26适配
- [SDK] viewlog上报参数新增

### Fixed
- [SDK] 加密视频链接添加token参数


# 注意：
## 旧版点播PLVVodSDK，升级到新版本点播PolyvMediaPlayerSDK，必须设置 单例PLVDownloadMediaManager 的 previousDownloadDir 属性，用于缓存视频的迁移
## 新版PolyvMediaPlayerSDK 下载功能的使用，必须调用setAccountID 方法，用于初始化设置
## 下载功能使用，具体参考DEMO中AppDelegate 的配置，和下载中心api 使用

### 2.6.0
### Added
- [SDK]网络超时处理优化
-  [SDK] 网络重试优化
-  [SDK] Qos 统计优化
-  [SDK] Qos stalling 事件添加


# 注意：
## 旧版点播PLVVodSDK，升级到新版本点播PolyvMediaPlayerSDK，必须设置 单例PLVDownloadMediaManager 的 previousDownloadDir 属性，用于缓存视频的迁移
## 新版PolyvMediaPlayerSDK 下载功能的使用，必须调用setAccountID 方法，用于初始化设置
## 下载功能使用，具体参考DEMO中AppDelegate 的配置，和下载中心api 使用


### 2.5.1
### Added
- [SDK] 升级httpdns 到3.2.0 版本

### Fixed
- [DEMO] 推动进度条控制栏隐藏修复
- [DEMO] 屏幕左右滑动，进度条同步更新修复

# 注意：
## 旧版点播PLVVodSDK，升级到新版本点播PolyvMediaPlayerSDK，必须设置 单例PLVDownloadMediaManager 的 previousDownloadDir 属性，用于缓存视频的迁移
## 新版PolyvMediaPlayerSDK 下载功能的使用，必须调用setAccountID 方法，用于初始化设置
## 下载功能使用，具体参考DEMO中AppDelegate 的配置，和下载中心api 使用

### 2.5.0
### Added
- [SDK] 自定义加密因子

### Changed
- [SDK] 适配XCode 16

# 注意：
## 旧版点播PLVVodSDK，升级到新版本点播PolyvMediaPlayerSDK，必须设置 单例PLVDownloadMediaManager 的 previousDownloadDir 属性，用于缓存视频的迁移
## 新版PolyvMediaPlayerSDK 下载功能的使用，必须调用setAccountID 方法，用于初始化设置
## 下载功能使用，具体参考DEMO中AppDelegate 的配置，和下载中心api 使用



### 2.4.1
### Added
- [SDK] 增加跨端续播功能
- [SDK] 增加观看、播放时长等统计功能


# 注意：
## 旧版点播PLVVodSDK，升级到新版本点播PolyvMediaPlayerSDK，必须设置 单例PLVDownloadMediaManager 的 previousDownloadDir 属性，用于缓存视频的迁移
## 新版PolyvMediaPlayerSDK 下载功能的使用，必须调用setAccountID 方法，用于初始化设置
## 下载功能使用，具体参考DEMO中AppDelegate 的配置，和下载中心api 使用


### 2.4.0
### Added
-  [DEMO]  字幕功能 类名优化， 解决集成多场景sdk 的冲突
- [SDK] 下载管理类`PLVDownloadManager ` 更新为`PLVDownloadMediaManager `  解决集成多场景sdk 的冲突

# 注意：
## 旧版点播PLVVodSDK，升级到新版本点播PolyvMediaPlayerSDK，必须设置 单例PLVDownloadMediaManager 的 previousDownloadDir 属性，用于缓存视频的迁移
## 新版PolyvMediaPlayerSDK 下载功能的使用，必须调用setAccountID 方法，用于初始化设置
## 下载功能使用，具体参考DEMO中AppDelegate 的配置，和下载中心api 使用



### 2.3.1
### Added
- [DEMO] 新增防录屏，防截屏功能

# 注意：
## 旧版点播PLVVodSDK，升级到新版本点播PolyvMediaPlayerSDK，必须设置 单例PLVDownloadManager 的 previousDownloadDir 属性，用于缓存视频的迁移
## 新版PolyvMediaPlayerSDK 下载功能的使用，必须调用setAccountID 方法，用于初始化设置
## 下载功能使用，具体参考DEMO中AppDelegate 的配置，和下载中心api 使用

### 2.3.0
### Added
- [DEMO] 新增下载功能
- [SDK] 新增下载功能

# 注意：
## 旧版点播PLVVodSDK，升级到新版本点播PolyvMediaPlayerSDK，必须设置 单例PLVDownloadManager 的 previousDownloadDir 属性，用于缓存视频的迁移
## 新版PolyvMediaPlayerSDK 下载功能的使用，必须调用setAccountID 方法，用于初始化设置
## 下载功能使用，具体参考DEMO中AppDelegate 的配置，和下载中心api 使用

### 2.2.1
### Added
- [DEMO] 新增字幕功能
- [SDK] 新增字幕功能
### Fixed
- [SDK] 暂停状态 API连续截图失败修复


### 2.2.0
### Fixed
- [DEMO] 修复与其他项目集成可能导致的冲突问题
- [SDK] 修复与其他项目集成可能导致的冲突问题

### 2.1.3
### Added
- [DEMO] 新增续播提示

### Changed
- [DEMO] 系统小窗播放，添加自定义占位图
- [SDK] 续播保存逻辑优化（前后三秒删除记录）

### Fixed
- [DEMO] UI交互细节体验优化
- [SDK] Qos 上报优化
- [DEMO] 相关bug修复

### 2.1.2
### Added
- [DEMO] 播放器显示网络加载速度
### Changed
- [DEMO] 清晰度切换交互优化
- [DEMO] 播放器暂停模式时seek 速度慢优化
### Fixed
- [SDK] 小窗快进、快退按钮迅速点击播放暂停修复
- [SDK] 小窗模式返回播放器界面，恢复应用内播放
- [DEMO] 清晰度切换保持原倍速播放
- [DEMO] 已知问题修复

### 2.1.1
### Fixed

- 【SDK】音频、视频切换黑屏问题
- 【SDK】播放器、画中画播放状态同步优化
- 【DEMO】重播UI显示问题修复
- 【DEMO】seek 时，UI进度同步优化
- 其他问题修复

### 2.1.0
### Added 

- 长视频支持片头片尾播放
- 拖拽进度条支持缩略图预览
- 支持防盗录跑马灯
- 小窗支持快进快退
- 小窗支持退到后台自动启动

### Changed
- 相关 demo 代码优化
