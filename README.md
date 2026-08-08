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

if (isRSLiquidGlassSupported) {
  return (
    <RSLiquidGlassTabBar
      items={[
        { key: 'home', title: 'Home', nativeSymbol: 'house' },
        { key: 'profile', title: 'Profile', nativeSymbol: 'person' },
      ]}
      onSelect={setSelectedIndex}
      selectedIndex={selectedIndex}
      style={{ height: 64, width: '100%' }}
    />
  );
}

return <YourTabBar />;
```

`isRSLiquidGlassSupported` is `true` only on iOS 26 and later.

## Development

After changing a native iOS file, install dependencies, run `pod install` in
the consuming app's `ios` directory, and rebuild the app.
