#import <React/RCTViewManager.h>
#import <UIKit/UIKit.h>

@interface RSLiquidGlassToolbar : UIToolbar
@property (nonatomic, copy) NSArray<NSDictionary *> *actionDefinitions;
@property (nonatomic, copy) RCTDirectEventBlock onToolbarAction;
@end

@implementation RSLiquidGlassToolbar

- (void)setActionDefinitions:(NSArray<NSDictionary *> *)actionDefinitions
{
  _actionDefinitions = [actionDefinitions copy];
  NSMutableArray<UIBarButtonItem *> *items = [NSMutableArray array];

  [_actionDefinitions enumerateObjectsUsingBlock:^(NSDictionary *definition, NSUInteger index, BOOL *stop) {
    UIBarButtonItem *item = [[UIBarButtonItem alloc]
      initWithImage:[UIImage systemImageNamed:definition[@"nativeSymbol"]]
      style:UIBarButtonItemStylePlain
      target:self
      action:@selector(handleAction:)];
    item.tag = index;
    item.accessibilityLabel = definition[@"accessibilityLabel"];
    item.enabled = ![definition[@"disabled"] boolValue];
    if (@available(iOS 26.0, *)) {
      item.hidesSharedBackground = NO;
    }
    [items addObject:item];

    if (index + 1 < _actionDefinitions.count) {
      UIBarButtonItem *space = [UIBarButtonItem flexibleSpaceItem];
      if (@available(iOS 26.0, *)) {
        space.hidesSharedBackground = NO;
      }
      [items addObject:space];
    }
  }];

  self.items = items;
}

- (void)handleAction:(UIBarButtonItem *)sender
{
  if (self.onToolbarAction) {
    self.onToolbarAction(@{ @"index": @(sender.tag) });
  }
}

@end

@interface RSLiquidGlassToolbarManager : RCTViewManager
@end

@implementation RSLiquidGlassToolbarManager

RCT_EXPORT_MODULE(RSLiquidGlassToolbar)
RCT_REMAP_VIEW_PROPERTY(actions, actionDefinitions, NSArray)
RCT_EXPORT_VIEW_PROPERTY(onToolbarAction, RCTDirectEventBlock)
RCT_REMAP_VIEW_PROPERTY(tintColor, tintColor, UIColor)

- (UIView *)view
{
  RSLiquidGlassToolbar *toolbar = [RSLiquidGlassToolbar new];
  toolbar.translucent = YES;
  return toolbar;
}

@end
