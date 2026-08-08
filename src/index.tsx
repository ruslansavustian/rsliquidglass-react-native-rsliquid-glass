import {
  Platform,
  requireNativeComponent,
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
  items: RSLiquidGlassTabItem[];
  onSelect: (index: number) => void;
  selectedIndex: number;
  style?: StyleProp<ViewStyle>;
};

/** iOS 26+ system tab bar. Render only when isRSLiquidGlassSupported is true. */
export function RSLiquidGlassTabBar({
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
      items={items}
      onTabChange={event => onSelect(event.nativeEvent.index)}
      selectedIndex={selectedIndex}
      style={style}
    />
  );
}
