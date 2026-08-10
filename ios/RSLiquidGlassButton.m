#import <React/RCTViewManager.h>
#import <UIKit/UIKit.h>

@interface RSLiquidGlassButton : UIButton
@property (nonatomic, copy) NSString *nativeSymbol;
@property (nonatomic, copy) NSString *variant;
@property (nonatomic, strong) UIColor *buttonTintColor;
@property (nonatomic, strong) UIColor *fillColor;
@property (nonatomic, copy) RCTDirectEventBlock onLiquidPress;
@end

@implementation RSLiquidGlassButton

- (instancetype)initWithFrame:(CGRect)frame
{
  self = [super initWithFrame:frame];
  if (self) {
    _variant = @"glass";
    [self addTarget:self action:@selector(handlePress) forControlEvents:UIControlEventTouchUpInside];
    [self updateGlassConfiguration];
  }
  return self;
}

- (void)setNativeSymbol:(NSString *)nativeSymbol
{
  _nativeSymbol = [nativeSymbol copy];
  [self updateGlassConfiguration];
}

- (void)setVariant:(NSString *)variant
{
  _variant = [variant copy];
  [self updateGlassConfiguration];
}

- (void)setButtonTintColor:(UIColor *)buttonTintColor
{
  _buttonTintColor = buttonTintColor;
  [self updateGlassConfiguration];
}

- (void)setFillColor:(UIColor *)fillColor
{
  _fillColor = fillColor;
  [self updateGlassConfiguration];
}

- (void)setDisabled:(BOOL)disabled
{
  self.enabled = !disabled;
}

- (void)updateGlassConfiguration
{
  if (@available(iOS 26.0, *)) {
    BOOL prominent = [_variant isEqualToString:@"prominentGlass"];
    UIButtonConfiguration *configuration = prominent
      ? [UIButtonConfiguration prominentGlassButtonConfiguration]
      : [UIButtonConfiguration glassButtonConfiguration];
    configuration.image = _nativeSymbol.length > 0
      ? [UIImage systemImageNamed:_nativeSymbol]
      : nil;
    configuration.baseForegroundColor = _buttonTintColor;
    configuration.baseBackgroundColor = _fillColor;
    self.configuration = configuration;
  }
}

- (void)handlePress
{
  if (self.onLiquidPress) {
    self.onLiquidPress(@{});
  }
}

@end

@interface RSLiquidGlassButtonManager : RCTViewManager
@end

@implementation RSLiquidGlassButtonManager

RCT_EXPORT_MODULE(RSLiquidGlassButton)
RCT_EXPORT_VIEW_PROPERTY(nativeSymbol, NSString)
RCT_EXPORT_VIEW_PROPERTY(variant, NSString)
RCT_EXPORT_VIEW_PROPERTY(disabled, BOOL)
RCT_EXPORT_VIEW_PROPERTY(onLiquidPress, RCTDirectEventBlock)
RCT_REMAP_VIEW_PROPERTY(tintColor, buttonTintColor, UIColor)
RCT_EXPORT_VIEW_PROPERTY(fillColor, UIColor)

- (UIView *)view
{
  return [RSLiquidGlassButton new];
}

@end
