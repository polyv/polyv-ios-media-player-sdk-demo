//
//  PLVMediaPlayerStepSeekController.h
//  PolyvIOSMediaPlayerDemo
//
//  Created by polyv on 2026/11/25.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// 快进/快退步进定位控制器：负责连续点击目标累加、串行提交与超时兜底，不改变播放器播放/暂停状态。
@interface PLVMediaPlayerStepSeekController : NSObject

/// 计算步进目标时间（秒）。使用上一次尚未完成的目标累加，避免快速连点总是从旧播放进度计算。
+ (NSTimeInterval)stepSeekTargetWithCurrentTime:(NSTimeInterval)currentTime
                                  pendingTarget:(nullable NSNumber *)pendingTarget
                                       duration:(NSTimeInterval)duration
                                    stepSeconds:(NSInteger)stepSeconds
                                        forward:(BOOL)forward;

/// 触发一次步进定位。
/// @param forward YES 快进，NO 快退
/// @param currentTimeProvider 获取当前真实播放时间（秒）的回调
/// @param duration 视频总时长（秒）
/// @param stepSeconds 步长（秒，5–60，越界回落 15）
/// @param seekHandler 实际执行定位的回调（仅定位，不改变播放/暂停状态）
- (void)seekByStepForward:(BOOL)forward
      currentTimeProvider:(NSTimeInterval (^)(void))currentTimeProvider
                 duration:(NSTimeInterval)duration
              stepSeconds:(NSInteger)stepSeconds
              seekHandler:(void (^)(NSTimeInterval targetTime))seekHandler;

/// 清空在途与待提交的步进状态（切源、手动拖动、播完、出错、关闭开关等场景调用）
- (void)clearStepSeek;

@end

NS_ASSUME_NONNULL_END
