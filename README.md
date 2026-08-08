# @rsliquidglass/react-native

Native iOS 26 Liquid Glass components for React Native.

The package uses UIKit's system components rather than recreating Liquid Glass
with React Native blur, gradients, or animated views.

## Installation

```sh
npm install @rsliquidglass/react-native
cd ios && pod install
```

## Usage

The application owns the fallback UI. Render the native component only when
the current OS supports it:

```tsx
import {
  isRSLiquidGlassSupported,
  RSLiquidGlassTabBar,
} from '@rsliquidglass/react-native';
import { useState } from 'react';
import { View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';

function AppTabBar() {
  const [selectedIndex, setSelectedIndex] = useState(0);
  const insets = useSafeAreaInsets();

  if (!isRSLiquidGlassSupported) {
    return <YourTabBar />;
  }

  return (
    <View
      style={{
        bottom: Math.max(insets.bottom + 8, 20),
        left: 12,
        position: 'absolute',
        right: 12,
      }}
    >
      <RSLiquidGlassTabBar
        activeColor="#7B2ECB"
        inactiveColor="#6B7280"
        items={[
          { title: 'Home', nativeSymbol: 'house' },
          { title: 'Profile', nativeSymbol: 'person' },
        ]}
        onSelect={setSelectedIndex}
        selectedIndex={selectedIndex}
        style={{ height: 64, width: '100%' }}
      />
    </View>
  );
}
```

`isRSLiquidGlassSupported` is `true` only on iOS 26 and later.

`activeColor` maps to `UITabBar.tintColor`, and `inactiveColor` maps to
`UITabBar.unselectedItemTintColor`. Omit either prop to keep the iOS system
default for that state.

## React Navigation

`tabBar` is a render callback. If the component that renders the bar uses
hooks, return it as JSX from a separate callback instead of passing that
component directly to `tabBar`.

```tsx
import type { BottomTabBarProps } from '@react-navigation/bottom-tabs';

function renderTabBar(props: BottomTabBarProps) {
  return <NavigationTabBar {...props} />;
}

function NavigationTabBar({ insets, state }: BottomTabBarProps) {
  const bottomOffset = Math.max(insets.bottom + 8, 20);

  // Render RSLiquidGlassTabBar here, using state.index for selectedIndex.
  // Hooks are safe inside this React component.
  return <YourTabBar bottomOffset={bottomOffset} selectedIndex={state.index} />;
}

<Tab.Navigator tabBar={renderTabBar}>{/* screens */}</Tab.Navigator>;
```

When no hook is needed, `insets` is already available in `BottomTabBarProps`;
do not call `useSafeAreaInsets` just to get the bottom inset.

## Development

After changing a native iOS file, install dependencies, run `pod install` in
the consuming app's `ios` directory, and rebuild the app.
