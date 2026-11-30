//
//  PLVMediaPlayerStepSeekView.m
//  PolyvIOSMediaPlayerDemo
//
//  Created by polyv on 2026/11/25.
//

#import "PLVMediaPlayerStepSeekView.h"

static const CGFloat kPLVStepSeekButtonSize = 56.0;
static const CGFloat kPLVStepSeekButtonSpacing = 20.0;
static const CGFloat kPLVStepSeekIconInset = 8.0;

@interface PLVMediaPlayerStepSeekView ()

@property (nonatomic, strong) UIButton *backwardButton;
@property (nonatomic, strong) UIButton *playButton;
@property (nonatomic, strong) UIButton *forwardButton;

@end

@implementation PLVMediaPlayerStepSeekView

+ (CGSize)preferredSize {
    return CGSizeMake(kPLVStepSeekButtonSize * 3.0 + kPLVStepSeekButtonSpacing * 2.0, kPLVStepSeekButtonSize);
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        _stepSeconds = 15;
        _playing = NO;
        [self setupUI];
        [self refreshStepIcons];
        [self refreshPlayButtonAppearance];
    }
    return self;
}

- (void)setupUI {
    self.backgroundColor = [UIColor clearColor];
    self.hidden = YES;

    [self addSubview:self.backwardButton];
    [self addSubview:self.playButton];
    [self addSubview:self.forwardButton];
}

- (void)layoutSubviews {
    [super layoutSubviews];

    CGFloat btnSize = kPLVStepSeekButtonSize;
    CGFloat spacing = kPLVStepSeekButtonSpacing;
    CGFloat totalWidth = btnSize * 3.0 + spacing * 2.0;
    CGFloat startX = (CGRectGetWidth(self.bounds) - totalWidth) / 2.0;
    CGFloat startY = (CGRectGetHeight(self.bounds) - btnSize) / 2.0;

    self.backwardButton.frame = CGRectMake(startX, startY, btnSize, btnSize);
    self.playButton.frame = CGRectMake(CGRectGetMaxX(self.backwardButton.frame) + spacing, startY, btnSize, btnSize);
    self.forwardButton.frame = CGRectMake(CGRectGetMaxX(self.playButton.frame) + spacing, startY, btnSize, btnSize);
}

#pragma mark - Getter & Setter

- (UIButton *)createBaseButton {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    button.backgroundColor = [UIColor clearColor];
    button.imageView.contentMode = UIViewContentModeScaleAspectFit;
    return button;
}

- (UIButton *)backwardButton {
    if (!_backwardButton) {
        _backwardButton = [self createBaseButton];
        [_backwardButton addTarget:self action:@selector(backwardButtonAction:) forControlEvents:UIControlEventTouchUpInside];
    }
    return _backwardButton;
}

- (UIButton *)playButton {
    if (!_playButton) {
        _playButton = [self createBaseButton];
        CGFloat iconSide = kPLVStepSeekButtonSize - kPLVStepSeekIconInset * 2.0;
        UIImage *playImg = [self renderPlayIconWithPlaying:NO size:CGSizeMake(iconSide, iconSide)];
        UIImage *pauseImg = [self renderPlayIconWithPlaying:YES size:CGSizeMake(iconSide, iconSide)];
        [_playButton setImage:playImg forState:UIControlStateNormal];
        [_playButton setImage:pauseImg forState:UIControlStateSelected];
        [_playButton setImage:pauseImg forState:UIControlStateSelected | UIControlStateHighlighted];
        [_playButton setImage:playImg forState:UIControlStateHighlighted];
        [_playButton addTarget:self action:@selector(playButtonAction:) forControlEvents:UIControlEventTouchUpInside];
    }
    return _playButton;
}

- (UIButton *)forwardButton {
    if (!_forwardButton) {
        _forwardButton = [self createBaseButton];
        [_forwardButton addTarget:self action:@selector(forwardButtonAction:) forControlEvents:UIControlEventTouchUpInside];
    }
    return _forwardButton;
}

- (void)setStepSeconds:(NSInteger)stepSeconds {
    NSInteger validStep = (stepSeconds >= 5 && stepSeconds <= 60) ? stepSeconds : 15;
    if (_stepSeconds == validStep && self.backwardButton.currentImage != nil && self.forwardButton.currentImage != nil) {
        return;
    }
    _stepSeconds = validStep;
    [self refreshStepIcons];
}

- (void)setPlaying:(BOOL)playing {
    _playing = playing;
    [self refreshPlayButtonAppearance];
}

#pragma mark - Private

- (void)refreshStepIcons {
    CGFloat iconSide = kPLVStepSeekButtonSize - kPLVStepSeekIconInset * 2.0;
    UIImage *backwardImg = [self renderStepIconWithStep:self.stepSeconds forward:NO size:CGSizeMake(iconSide, iconSide)];
    UIImage *forwardImg = [self renderStepIconWithStep:self.stepSeconds forward:YES size:CGSizeMake(iconSide, iconSide)];
    [self.backwardButton setImage:backwardImg forState:UIControlStateNormal];
    [self.forwardButton setImage:forwardImg forState:UIControlStateNormal];

    self.backwardButton.accessibilityLabel = [NSString stringWithFormat:@"快退 %ld 秒", (long)self.stepSeconds];
    self.forwardButton.accessibilityLabel = [NSString stringWithFormat:@"快进 %ld 秒", (long)self.stepSeconds];
}

- (void)refreshPlayButtonAppearance {
    self.playButton.selected = self.playing;
    self.playButton.accessibilityLabel = self.playing ? @"暂停" : @"播放";
}

- (UIImage *)renderStepIconWithStep:(NSInteger)step forward:(BOOL)forward size:(CGSize)size {
    UIGraphicsImageRendererFormat *format = [UIGraphicsImageRendererFormat defaultFormat];
    format.opaque = NO;
    UIGraphicsImageRenderer *renderer = [[UIGraphicsImageRenderer alloc] initWithSize:size format:format];
    return [renderer imageWithActions:^(UIGraphicsImageRendererContext * _Nonnull rendererContext) {
        CGContextRef ctx = rendererContext.CGContext;
        CGContextSaveGState(ctx);
        CGContextScaleCTM(ctx, size.width / 32.0, size.height / 32.0);

        // 缺口朝向跳转方向，文字保持正向；箭头两翼沿切线对称。
        CGContextSaveGState(ctx);
        CGContextTranslateCTM(ctx, 16.0, 16.0);
        CGContextRotateCTM(ctx, (forward ? 90.0 : -90.0) * M_PI / 180.0);
        if (!forward) {
            CGContextScaleCTM(ctx, -1.0, 1.0);
        }
        CGContextTranslateCTM(ctx, -16.0, -16.0);

        CGContextSetStrokeColorWithColor(ctx, [UIColor whiteColor].CGColor);
        CGContextSetLineWidth(ctx, 2.2);
        CGContextSetLineCap(ctx, kCGLineCapRound);
        CGContextSetLineJoin(ctx, kCGLineJoinRound);

        CGContextAddArc(ctx, 16.0, 16.0, 11.0, -M_PI_4, M_PI + M_PI_4, 0);
        CGContextStrokePath(ctx);

        CGFloat diagonal = 11.0 / sqrt(2.0);
        CGFloat tipX = 16.0 - diagonal;
        CGFloat tipY = 16.0 - diagonal;
        CGFloat tangent = 1.0 / sqrt(2.0);
        CGFloat baseX = tipX - 4.0 * tangent;
        CGFloat baseY = tipY + 4.0 * tangent;

        CGContextMoveToPoint(ctx, baseX - 4.0 * tangent, baseY - 4.0 * tangent);
        CGContextAddLineToPoint(ctx, tipX, tipY);
        CGContextAddLineToPoint(ctx, baseX + 4.0 * tangent, baseY + 4.0 * tangent);
        CGContextStrokePath(ctx);
        CGContextRestoreGState(ctx);

        NSString *text = [NSString stringWithFormat:@"%ld", (long)step];
        UIFont *font = [UIFont boldSystemFontOfSize:11.0];
        NSDictionary *attrs = @{
            NSFontAttributeName: font,
            NSForegroundColorAttributeName: [UIColor whiteColor]
        };
        CGSize textSize = [text sizeWithAttributes:attrs];
        CGRect textRect = CGRectMake(16.0 - textSize.width / 2.0,
                                     16.0 - textSize.height / 2.0,
                                     textSize.width,
                                     textSize.height);
        [text drawInRect:textRect withAttributes:attrs];

        CGContextRestoreGState(ctx);
    }];
}

- (UIImage *)renderPlayIconWithPlaying:(BOOL)playing size:(CGSize)size {
    UIGraphicsImageRendererFormat *format = [UIGraphicsImageRendererFormat defaultFormat];
    format.opaque = NO;
    UIGraphicsImageRenderer *renderer = [[UIGraphicsImageRenderer alloc] initWithSize:size format:format];
    return [renderer imageWithActions:^(UIGraphicsImageRendererContext * _Nonnull rendererContext) {
        CGContextRef ctx = rendererContext.CGContext;
        CGContextSaveGState(ctx);
        CGContextScaleCTM(ctx, size.width / 32.0, size.height / 32.0);
        CGContextSetFillColorWithColor(ctx, [UIColor whiteColor].CGColor);

        if (playing) {
            // 暂停：两条圆角竖条，视觉高度与左右 22/32 圆弧对齐
            UIBezierPath *leftBar = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(7.5, 5.5, 5.5, 21.0) cornerRadius:2.2];
            UIBezierPath *rightBar = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(19.0, 5.5, 5.5, 21.0) cornerRadius:2.2];
            [leftBar fill];
            [rightBar fill];
        } else {
            // 播放：圆角右向实心三角形，视觉重心居中
            CGContextSetStrokeColorWithColor(ctx, [UIColor whiteColor].CGColor);
            CGContextSetLineWidth(ctx, 2.4);
            CGContextSetLineJoin(ctx, kCGLineJoinRound);
            CGContextMoveToPoint(ctx, 9.5, 6.5);
            CGContextAddLineToPoint(ctx, 25.0, 16.0);
            CGContextAddLineToPoint(ctx, 9.5, 25.5);
            CGContextClosePath(ctx);
            CGContextDrawPath(ctx, kCGPathFillStroke);
        }

        CGContextRestoreGState(ctx);
    }];
}

#pragma mark - Action

- (void)backwardButtonAction:(UIButton *)button {
    if ([self.delegate respondsToSelector:@selector(mediaPlayerStepSeekView:didTapStepForward:)]) {
        [self.delegate mediaPlayerStepSeekView:self didTapStepForward:NO];
    }
}

- (void)forwardButtonAction:(UIButton *)button {
    if ([self.delegate respondsToSelector:@selector(mediaPlayerStepSeekView:didTapStepForward:)]) {
        [self.delegate mediaPlayerStepSeekView:self didTapStepForward:YES];
    }
}

- (void)playButtonAction:(UIButton *)button {
    BOOL wannaPlay = !self.playing;
    if ([self.delegate respondsToSelector:@selector(mediaPlayerStepSeekView:didTapPlayButton:)]) {
        [self.delegate mediaPlayerStepSeekView:self didTapPlayButton:wannaPlay];
    }
}

@end
