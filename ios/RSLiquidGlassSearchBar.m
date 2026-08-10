#import <React/RCTViewManager.h>
#import <UIKit/UIKit.h>

@interface RSLiquidGlassSearchBar : UISearchBar <UISearchBarDelegate>
@property (nonatomic, copy) RCTDirectEventBlock onSearchTextChange;
@property (nonatomic, copy) RCTDirectEventBlock onSearchCancel;
@end

@implementation RSLiquidGlassSearchBar

- (instancetype)initWithFrame:(CGRect)frame
{
  self = [super initWithFrame:frame];
  if (self) {
    self.delegate = self;
    self.searchBarStyle = UISearchBarStyleMinimal;
    self.backgroundColor = UIColor.clearColor;
    self.backgroundImage = [UIImage new];
    self.barTintColor = UIColor.clearColor;
  }
  return self;
}

- (void)searchBar:(UISearchBar *)searchBar textDidChange:(NSString *)searchText
{
  if (self.onSearchTextChange) {
    self.onSearchTextChange(@{ @"text": searchText ?: @"" });
  }
}

- (void)searchBarCancelButtonClicked:(UISearchBar *)searchBar
{
  [searchBar resignFirstResponder];
  if (self.onSearchCancel) {
    self.onSearchCancel(@{});
  }
}

@end

@interface RSLiquidGlassSearchBarManager : RCTViewManager
@end

@implementation RSLiquidGlassSearchBarManager

RCT_EXPORT_MODULE(RSLiquidGlassSearchBar)
RCT_EXPORT_VIEW_PROPERTY(text, NSString)
RCT_EXPORT_VIEW_PROPERTY(placeholder, NSString)
RCT_EXPORT_VIEW_PROPERTY(showsCancelButton, BOOL)
RCT_EXPORT_VIEW_PROPERTY(onSearchTextChange, RCTDirectEventBlock)
RCT_EXPORT_VIEW_PROPERTY(onSearchCancel, RCTDirectEventBlock)
RCT_REMAP_VIEW_PROPERTY(tintColor, tintColor, UIColor)

- (UIView *)view
{
  return [RSLiquidGlassSearchBar new];
}

@end
