//
//  PLVMediaPlayerState.h
//  PolyvIOSMediaPlayerDemo
//
//  Created by polyv on 2023/9/18.
//

#import <Foundation/Foundation.h>
#import <PolyvMediaPlayerSDK/PolyvMediaPlayerSDK.h>
#import "PLVMediaPlayerSubtitleConfigModel.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger) {
    PLVMediaPlayerQualityStateDefault = 0, // 默认,隐藏提示控件
    PLVMediaPlayerQualityStatePrepare, // 弱网提示，可以进行清晰度切换
    PLVMediaPlayerQualityStateChanging, // 清晰度切换中
    PLVMediaPlayerQualityStateComplete  // 清晰度切换完成
}PLVMediaPlayerQualityState;

typedef NS_ENUM(NSInteger) {
    PLVMediaPlayerPlayModeVideo = 1, // 默认视频模式
    PLVMediaPlayerPlayModeAudio = 2  // 音频模式
}PLVMediaPlayerPlayMode;

typedef NS_ENUM(NSInteger) {
    PLVMediaPlayerWindowModeDefault = 1, // 默认普通窗口模式
    PLVMediaPlayerWindowModePIP = 2  // pip 画中画模式
}PLVMediaPlayerWindowMode;


@interface PLVMediaPlayerState : NSObject

@property (nonatomic, assign) BOOL isSupportAudioMode;  // 音频模式
@property (nonatomic, assign, readonly) BOOL isSupportWindowMode; // 小窗模式
@property (nonatomic, assign) PLVMediaPlayerPlayMode curPlayMode;    // 当前播放模式 1:视频模式 2：音频模式
@property (nonatomic, assign) PLVMediaPlayerWindowMode curWindowMode;  // 当前窗口模式 1:普通模式 2：小窗模式
@property (nonatomic, assign) PLVVodMediaQuality curQualityLevel; // 当前清晰度
@property (nonatomic, assign) NSInteger qualityCount;    // 清晰度数量
@property (nonatomic, assign) PLVMediaPlayerQualityState qualityState; // 清晰度切换状态
@property (nonatomic, assign) CGFloat curPlayRate;       // 当前倍速
@property (nonatomic, assign) CGFloat origPlayRate;       // 记录上一次播放速度

@property (nonatomic, copy) NSString *snapshot;          // 视频封面
@property (nonatomic, assign) CGFloat ratio;             // 视频宽高比
@property (nonatomic, copy) NSString *videoTitle;        // 视频标题

@property (nonatomic, assign) NSTimeInterval duration;  // 视频时长
@property (nonatomic, copy) NSString *progressImageString;    // 视频预览 雪碧图

@property (nonatomic, assign) BOOL isPlaying;  // 当前是否正在播放中
@property (nonatomic, assign) BOOL isLocking;  // 当前是否锁屏中
@property (nonatomic, assign) BOOL isChangingPlaySource; // 是否正在切换播放源 （清晰度切换，音频/视频模式切换）

@property (nonatomic, strong) PLVMediaPlayerSubtitleConfigModel *subtitleConfig; // 视频字幕配置信息

@property (nonatomic, assign) BOOL isOffPlayMode; // 离线播放模式 隐藏下载按钮 默认NO
@property (nonatomic, assign) BOOL firstFrameRendered; // 首帧是否已渲染，从播放器同步，用于控制小窗按钮显示

/// 全局默认是否开启中央快进退布局，默认 NO。在播放器初始化前配置，适用于长视频与短视频。
@property (class, nonatomic, assign) BOOL defaultSeekButtonsEnabled;
/// 全局默认快进、快退步长，单位秒。范围 5–60，越界回落到 15，默认 15。
@property (class, nonatomic, assign) NSInteger defaultSeekStepSeconds;

/// 是否开启中央快进退布局，默认读取 defaultSeekButtonsEnabled（默认 NO）
@property (nonatomic, assign) BOOL seekButtonsEnabled;
/// 快进、快退步长，单位秒。范围 5–60，越界回落到 15，默认读取 defaultSeekStepSeconds（默认 15）
@property (nonatomic, assign) NSInteger seekStepSeconds;
/// 播放器是否已准备就绪，用于控制中央快进退布局显示
@property (nonatomic, assign) BOOL isPlayerPrepared;
/// 当前是否正在播放广告或片头，用于控制中央快进退布局显示
@property (nonatomic, assign) BOOL isAuxiliaryPlaying;

/// 规范化快进退步长：5–60 秒返回原值，越界回落到 15 秒
+ (NSInteger)validSeekStepSeconds:(NSInteger)seconds;

@end

NS_ASSUME_NONNULL_END
