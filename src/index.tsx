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

type NativeTabChangeEvent = {
  nativeEvent: {
    index: number;
  };
};

type NativeRSLiquidGlassTabBarProps = ViewProps & {
  activeColor?: ColorValue;
  inactiveColor?: ColorValue;
  items: RSLiquidGlassTabItem[];
  onTabChange: (event: NativeTabChangeEvent) => void;
  selectedIndex: number;
};

const NativeRSLiquidGlassTabBar = requireNativeComponent<NativeRSLiquidGlassTabBarProps>(
  'RSLiquidGlassTabBar',
);

export const isRSLiquidGlassSupported =
  Platform.OS === 'ios' && Number(Platform.Version) >= 26;

export type RSLiquidGlassTabBarProps = {
  activeColor?: ColorValue;
  inactiveColor?: ColorValue;
  items: RSLiquidGlassTabItem[];
  onSelect: (index: number) => void;
  selectedIndex: number;
  style?: StyleProp<ViewStyle>;
};

/** iOS 26+ system tab bar. Render only when isRSLiquidGlassSupported is true. */
export function RSLiquidGlassTabBar({
  activeColor,
  inactiveColor,
  items,
  onSelect,
  selectedIndex,
  style,
}: RSLiquidGlassTabBarProps) {
  if (!isRSLiquidGlassSupported) {
    return null;
  }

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
