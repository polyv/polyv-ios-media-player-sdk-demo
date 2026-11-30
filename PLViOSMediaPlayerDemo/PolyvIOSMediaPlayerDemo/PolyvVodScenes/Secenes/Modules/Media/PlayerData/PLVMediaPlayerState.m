//
//  PLVMediaPlayerState.m
//  PolyvIOSMediaPlayerDemo
//
//  Created by polyv on 2023/9/18.
//

#import "PLVMediaPlayerState.h"

static BOOL _plvDefaultSeekButtonsEnabled = NO;
static NSInteger _plvDefaultSeekStepSeconds = 15;

@implementation PLVMediaPlayerState

+ (BOOL)defaultSeekButtonsEnabled {
    return _plvDefaultSeekButtonsEnabled;
}

+ (void)setDefaultSeekButtonsEnabled:(BOOL)defaultSeekButtonsEnabled {
    _plvDefaultSeekButtonsEnabled = defaultSeekButtonsEnabled;
}

+ (NSInteger)defaultSeekStepSeconds {
    return _plvDefaultSeekStepSeconds;
}

+ (void)setDefaultSeekStepSeconds:(NSInteger)defaultSeekStepSeconds {
    _plvDefaultSeekStepSeconds = [self validSeekStepSeconds:defaultSeekStepSeconds];
}

+ (NSInteger)validSeekStepSeconds:(NSInteger)seconds {
    return (seconds >= 5 && seconds <= 60) ? seconds : 15;
}

- (instancetype)init{
    if (self = [super init]){
        _isSupportAudioMode = NO;
        _curPlayMode = PLVMediaPlayerPlayModeVideo;   // 视频模式
        _curWindowMode = PLVMediaPlayerWindowModeDefault; // 普通模式
        _curQualityLevel = PLVVodMediaQualityStandard; // 流畅
        _curPlayRate = 1.0; // 倍速
        _origPlayRate = _curPlayRate; // 原始倍速
        _qualityState = PLVMediaPlayerQualityStateDefault;
        _isChangingPlaySource = NO;
        _seekButtonsEnabled = _plvDefaultSeekButtonsEnabled;
        _seekStepSeconds = _plvDefaultSeekStepSeconds;
        _isPlayerPrepared = NO;
        _isAuxiliaryPlaying = NO;
    }
    
    return self;
}

- (void)setSeekStepSeconds:(NSInteger)seekStepSeconds {
    _seekStepSeconds = [PLVMediaPlayerState validSeekStepSeconds:seekStepSeconds];
}

- (BOOL)isSupportWindowMode{
    BOOL support = NO;
    // iOS 15 以上系统，支持小窗
    if (@available(iOS 15.0, *)){
        support = YES;
    }
    // 视频播放模式才支持小窗
    if (_curPlayMode == PLVMediaPlayerPlayModeAudio){
        support = NO;
    }
    // 必须首帧渲染后才能开启小窗，否则会黑屏
    if (!_firstFrameRendered){
        support = NO;
    }
  
    return support;
}

@end
