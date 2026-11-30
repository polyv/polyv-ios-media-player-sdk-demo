//
//  PLVMediaPlayerStepSeekView.h
//  PolyvIOSMediaPlayerDemo
//
//  Created by polyv on 2026/11/25.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class PLVMediaPlayerStepSeekView;

@protocol PLVMediaPlayerStepSeekViewDelegate <NSObject>

@optional
/// 点击快退或快进按钮
- (void)mediaPlayerStepSeekView:(PLVMediaPlayerStepSeekView *)stepSeekView didTapStepForward:(BOOL)forward;

/// 点击中央播放/暂停按钮
- (void)mediaPlayerStepSeekView:(PLVMediaPlayerStepSeekView *)stepSeekView didTapPlayButton:(BOOL)wannaPlay;

@end

/// 公共皮肤组件：中央「快退 / 播放暂停 / 快进」布局，与控制栏一起显隐，只占用中央按钮区域，不拦截其余画面。
@interface PLVMediaPlayerStepSeekView : UIView

@property (nonatomic, weak, nullable) id<PLVMediaPlayerStepSeekViewDelegate> delegate;

/// 当前步长（秒，5–60，越界回落 15），变更时同步刷新左右按钮图标与无障碍文案
@property (nonatomic, assign) NSInteger stepSeconds;

/// 当前是否处于播放中，用于同步中央播放/暂停按钮图标与无障碍文案
@property (nonatomic, assign) BOOL playing;

/// 推荐尺寸：208 x 56（三个 56x56 按钮，间距 20）
+ (CGSize)preferredSize;

@end

NS_ASSUME_NONNULL_END
