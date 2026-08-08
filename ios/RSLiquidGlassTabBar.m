#import <React/RCTViewManager.h>
#import <UIKit/UIKit.h>

@interface RSLiquidGlassTabBar : UITabBar <UITabBarDelegate>
@property (nonatomic, copy) NSArray<NSDictionary *> *tabDefinitions;
@property (nonatomic) NSInteger selectedIndex;
@property (nonatomic, copy) RCTDirectEventBlock onTabChange;
@end

@implementation RSLiquidGlassTabBar

- (instancetype)initWithFrame:(CGRect)frame
{
  self = [super initWithFrame:frame];
  if (self) {
    self.delegate = self;
  }
  return self;
}

- (void)setTabDefinitions:(NSArray<NSDictionary *> *)tabDefinitions
{
  _tabDefinitions = [tabDefinitions copy];

  NSMutableArray<UITabBarItem *> *tabItems = [NSMutableArray array];
  for (NSDictionary *definition in _tabDefinitions) {
    NSString *title = definition[@"title"];
    NSString *symbolName = definition[@"nativeSymbol"];
    UIImage *image = [UIImage systemImageNamed:symbolName];
    UITabBarItem *tabItem = [[UITabBarItem alloc] initWithTitle:title image:image tag:tabItems.count];
    tabItem.accessibilityLabel = title;
    [tabItems addObject:tabItem];
  }

  self.items = tabItems;
  [self setSelectedIndex:_selectedIndex];
}

- (void)setSelectedIndex:(NSInteger)selectedIndex
{
  if (self.items.count == 0) {
    _selectedIndex = 0;
    return;
  }

  _selectedIndex = MAX(0, MIN(selectedIndex, (NSInteger)self.items.count - 1));
  self.selectedItem = self.items[_selectedIndex];
}

- (void)tabBar:(UITabBar *)tabBar didSelectItem:(UITabBarItem *)item
{
  NSInteger index = [tabBar.items indexOfObject:item];
  if (index == NSNotFound) {
    return;
  }

  _selectedIndex = index;
  if (self.onTabChange) {
    self.onTabChange(@{ @"index": @(index) });
  }
}

@end

@interface RSLiquidGlassTabBarManager : RCTViewManager
@end

@implementation RSLiquidGlassTabBarManager

RCT_EXPORT_MODULE(RSLiquidGlassTabBar)

RCT_REMAP_VIEW_PROPERTY(items, tabDefinitions, NSArray)
RCT_EXPORT_VIEW_PROPERTY(selectedIndex, NSInteger)
RCT_EXPORT_VIEW_PROPERTY(onTabChange, RCTDirectEventBlock)
RCT_REMAP_VIEW_PROPERTY(activeColor, tintColor, UIColor)
RCT_REMAP_VIEW_PROPERTY(inactiveColor, unselectedItemTintColor, UIColor)

- (UIView *)view
{
  return [RSLiquidGlassTabBar new];
}

@end
