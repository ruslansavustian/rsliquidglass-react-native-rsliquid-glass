import {
  Platform,
  requireNativeComponent,
  type ColorValue,
  type StyleProp,
  type ViewStyle,
  type ViewProps,
} from 'react-native';

export type RSLiquidGlassTabItem = {
  nativeSymbol: string;
  title: string;
};

type NativeTabChangeEvent = { nativeEvent: { index: number } };
type NativeButtonPressEvent = { nativeEvent: Record<string, never> };
type NativeIndexedActionEvent = { nativeEvent: { index: number } };
type NativeSearchTextEvent = { nativeEvent: { text: string } };

type NativeRSLiquidGlassTabBarProps = ViewProps & {
  activeColor?: ColorValue;
  inactiveColor?: ColorValue;
  items: RSLiquidGlassTabItem[];
  onTabChange: (event: NativeTabChangeEvent) => void;
  selectedIndex: number;
};

const NativeRSLiquidGlassTabBar =
  requireNativeComponent<NativeRSLiquidGlassTabBarProps>(
    'RSLiquidGlassTabBar',
  );

export type RSLiquidGlassButtonVariant = 'glass' | 'prominentGlass';

type NativeRSLiquidGlassButtonProps = ViewProps & {
  disabled?: boolean;
  fillColor?: ColorValue;
  nativeSymbol: string;
  onLiquidPress: (event: NativeButtonPressEvent) => void;
  tintColor?: ColorValue;
  variant?: RSLiquidGlassButtonVariant;
};

const NativeRSLiquidGlassButton =
  requireNativeComponent<NativeRSLiquidGlassButtonProps>(
    'RSLiquidGlassButton',
  );

export type RSLiquidGlassToolbarAction = {
  accessibilityLabel: string;
  disabled?: boolean;
  nativeSymbol: string;
};

type NativeRSLiquidGlassToolbarProps = ViewProps & {
  actions: RSLiquidGlassToolbarAction[];
  onToolbarAction: (event: NativeIndexedActionEvent) => void;
  tintColor?: ColorValue;
};

const NativeRSLiquidGlassToolbar =
  requireNativeComponent<NativeRSLiquidGlassToolbarProps>(
    'RSLiquidGlassToolbar',
  );

type NativeRSLiquidGlassSearchBarProps = ViewProps & {
  onSearchCancel?: () => void;
  onSearchTextChange: (event: NativeSearchTextEvent) => void;
  placeholder?: string;
  showsCancelButton?: boolean;
  text: string;
  tintColor?: ColorValue;
};

const NativeRSLiquidGlassSearchBar =
  requireNativeComponent<NativeRSLiquidGlassSearchBarProps>(
    'RSLiquidGlassSearchBar',
  );

export const isRSLiquidGlassSupported =
  Platform.OS === 'ios' &&
  Number.parseInt(String(Platform.Version), 10) >= 26;

export type RSLiquidGlassTabBarProps = {
  activeColor?: ColorValue;
  inactiveColor?: ColorValue;
  items: RSLiquidGlassTabItem[];
  onSelect: (index: number) => void;
  selectedIndex: number;
  style?: StyleProp<ViewStyle>;
};

export type RSLiquidGlassButtonProps = {
  accessibilityLabel: string;
  disabled?: boolean;
  fillColor?: ColorValue;
  nativeSymbol: string;
  onPress: () => void;
  style?: StyleProp<ViewStyle>;
  tintColor?: ColorValue;
  variant?: RSLiquidGlassButtonVariant;
};

export type RSLiquidGlassToolbarProps = {
  actions: RSLiquidGlassToolbarAction[];
  onAction: (index: number) => void;
  style?: StyleProp<ViewStyle>;
  tintColor?: ColorValue;
};

export type RSLiquidGlassSearchBarProps = {
  onCancel?: () => void;
  onChangeText: (text: string) => void;
  placeholder?: string;
  showsCancelButton?: boolean;
  style?: StyleProp<ViewStyle>;
  tintColor?: ColorValue;
  value: string;
};

/** iOS 26+ system UIButton using UIKit's native Liquid Glass configuration. */
export function RSLiquidGlassButton({
  accessibilityLabel,
  disabled,
  fillColor,
  nativeSymbol,
  onPress,
  style,
  tintColor,
  variant = 'glass',
}: RSLiquidGlassButtonProps) {
  if (!isRSLiquidGlassSupported) return null;

  return (
    <NativeRSLiquidGlassButton
      accessibilityLabel={accessibilityLabel}
      accessible
      disabled={disabled}
      fillColor={fillColor}
      nativeSymbol={nativeSymbol}
      onLiquidPress={onPress}
      style={style}
      tintColor={tintColor}
      variant={variant}
    />
  );
}

/** iOS 26+ native toolbar whose bar button items share the system glass background. */
export function RSLiquidGlassToolbar({
  actions,
  onAction,
  style,
  tintColor,
}: RSLiquidGlassToolbarProps) {
  if (!isRSLiquidGlassSupported) return null;

  return (
    <NativeRSLiquidGlassToolbar
      actions={actions}
      onToolbarAction={event => onAction(event.nativeEvent.index)}
      style={style}
      tintColor={tintColor}
    />
  );
}

/** iOS 26+ native UISearchBar with a transparent outer container. */
export function RSLiquidGlassSearchBar({
  onCancel,
  onChangeText,
  placeholder,
  showsCancelButton,
  style,
  tintColor,
  value,
}: RSLiquidGlassSearchBarProps) {
  if (!isRSLiquidGlassSupported) return null;

  return (
    <NativeRSLiquidGlassSearchBar
      onSearchCancel={onCancel}
      onSearchTextChange={event => onChangeText(event.nativeEvent.text)}
      placeholder={placeholder}
      showsCancelButton={showsCancelButton}
      style={style}
      text={value}
      tintColor={tintColor}
    />
  );
}

/** iOS 26+ system tab bar. Render only when isRSLiquidGlassSupported is true. */
export function RSLiquidGlassTabBar({
  activeColor,
  inactiveColor,
  items,
  onSelect,
  selectedIndex,
  style,
}: RSLiquidGlassTabBarProps) {
  if (!isRSLiquidGlassSupported) return null;

  return (
    <NativeRSLiquidGlassTabBar
      activeColor={activeColor}
      inactiveColor={inactiveColor}
      items={items}
      onTabChange={event => onSelect(event.nativeEvent.index)}
      selectedIndex={selectedIndex}
      style={style}
    />
  );
}
