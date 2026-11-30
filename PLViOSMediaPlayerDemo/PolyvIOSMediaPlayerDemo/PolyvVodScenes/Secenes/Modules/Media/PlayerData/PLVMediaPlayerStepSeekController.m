//
//  PLVMediaPlayerStepSeekController.m
//  PolyvIOSMediaPlayerDemo
//
//  Created by polyv on 2026/11/25.
//

#import "PLVMediaPlayerStepSeekController.h"
#import <PLVIJKPlayer/PLVIJKPlayer.h>

static const NSTimeInterval kPLVStepSeekTimeoutSeconds = 10.0;
static const NSTimeInterval kPLVStepSeekEpsilon = 0.001;

@interface PLVMediaPlayerStepSeekController ()

@property (nonatomic, strong, nullable) NSNumber *pendingTarget;
@property (nonatomic, strong, nullable) NSNumber *submittedTarget;
@property (nonatomic, copy, nullable) NSTimeInterval (^currentTimeProvider)(void);
@property (nonatomic, copy, nullable) void (^seekHandler)(NSTimeInterval targetTime);
@property (nonatomic, copy, nullable) dispatch_block_t timeoutBlock;

@end

@implementation PLVMediaPlayerStepSeekController

- (instancetype)init {
    self = [super init];
    if (self) {
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(handleSeekCompleteNotification:)
                                                     name:IJKMPMoviePlayerDidSeekCompleteNotification
                                                   object:nil];
    }
    return self;
}

- (void)dealloc {
    [self cancelTimeout];
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

+ (NSTimeInterval)stepSeekTargetWithCurrentTime:(NSTimeInterval)currentTime
                                  pendingTarget:(nullable NSNumber *)pendingTarget
                                       duration:(NSTimeInterval)duration
                                    stepSeconds:(NSInteger)stepSeconds
                                        forward:(BOOL)forward {
    NSTimeInterval step = (NSTimeInterval)((stepSeconds >= 5 && stepSeconds <= 60) ? stepSeconds : 15);
    NSTimeInterval end = MAX(0.0, duration);
    NSTimeInterval rawBase = pendingTarget ? pendingTarget.doubleValue : currentTime;
    NSTimeInterval base = MIN(MAX(0.0, rawBase), end);
    if (forward) {
        return base + MIN(step, end - base);
    } else {
        return MAX(0.0, base - step);
    }
}

- (void)seekByStepForward:(BOOL)forward
      currentTimeProvider:(NSTimeInterval (^)(void))currentTimeProvider
                 duration:(NSTimeInterval)duration
              stepSeconds:(NSInteger)stepSeconds
              seekHandler:(void (^)(NSTimeInterval targetTime))seekHandler {
    if (duration <= 0 || !currentTimeProvider || !seekHandler) {
        return;
    }
    self.currentTimeProvider = currentTimeProvider;
    self.seekHandler = seekHandler;

    NSTimeInterval current = currentTimeProvider();
    NSTimeInterval target = [PLVMediaPlayerStepSeekController stepSeekTargetWithCurrentTime:current
                                                                              pendingTarget:self.pendingTarget
                                                                                   duration:duration
                                                                                stepSeconds:stepSeconds
                                                                                    forward:forward];
    self.pendingTarget = @(target);
    [self submitStepSeek];
}

- (void)clearStepSeek {
    [self cancelTimeout];
    self.submittedTarget = nil;
    self.pendingTarget = nil;
}

#pragma mark - Private

- (void)submitStepSeek {
    if (self.submittedTarget != nil) {
        return;
    }
    if (self.pendingTarget == nil || !self.seekHandler) {
        return;
    }
    NSTimeInterval target = self.pendingTarget.doubleValue;
    if (self.currentTimeProvider) {
        NSTimeInterval current = self.currentTimeProvider();
        if (fabs(current - target) < kPLVStepSeekEpsilon) {
            [self clearStepSeek];
            return;
        }
    }

    // 同时只提交一个 seek；期间的点击只更新累加目标。
    self.submittedTarget = @(target);
    [self scheduleTimeout];
    self.seekHandler(target);
}

- (void)scheduleTimeout {
    [self cancelTimeout];
    __weak typeof(self) weakSelf = self;
    dispatch_block_t block = dispatch_block_create(0, ^{
        __strong typeof(weakSelf) strongSelf = weakSelf;
        if (!strongSelf) {
            return;
        }
        [strongSelf clearStepSeek];
    });
    self.timeoutBlock = block;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(kPLVStepSeekTimeoutSeconds * NSEC_PER_SEC)),
                   dispatch_get_main_queue(),
                   block);
}

- (void)cancelTimeout {
    if (self.timeoutBlock) {
        dispatch_block_cancel(self.timeoutBlock);
        self.timeoutBlock = nil;
    }
}

- (void)handleSeekCompleteNotification:(NSNotification *)notification {
    __weak typeof(self) weakSelf = self;
    dispatch_async(dispatch_get_main_queue(), ^{
        __strong typeof(weakSelf) strongSelf = weakSelf;
        if (!strongSelf || strongSelf.submittedTarget == nil) {
            return;
        }
        NSNumber *submitted = strongSelf.submittedTarget;
        strongSelf.submittedTarget = nil;
        // 回调对应唯一在途请求，不依赖此刻内核位置是否已刷新。
        if (strongSelf.pendingTarget != nil && fabs(strongSelf.pendingTarget.doubleValue - submitted.doubleValue) < kPLVStepSeekEpsilon) {
            [strongSelf clearStepSeek];
        } else {
            [strongSelf submitStepSeek];
        }
    });
}

@end
