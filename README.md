# SmartYardVideoPlayer

UIKit-based video player UI and playback components for iOS.

## Features
- Archive and online playback
- HLS prefetching
- Caching
- Customizable controls

## Requirements
- iOS 13.0+
- Swift 5.9

## Installation

In Xcode, use **File > Add Package Dependencies** and add the `SmartYardVideoPlayer` product to your app target. Use the `SmartYard-VideoPlayer-iOS` Git repository when consuming a published package release.

For local development, check out `SmartYardLegacyDependencies` next to this repository. Open `Package.swift` in Xcode and build the `SmartYardVideoPlayer` scheme for iOS Simulator.

## Usage
```swift
import SmartYardVideoPlayer
```

## Customization
You can override colors and fonts via `SYPlayerConfig.shared` before using the player.

### Colors
```swift
var colors = SYPlayerColors()
colors.borderColor = UIColor(red: 1.0, green: 227.0/255.0, blue: 142.0/255.0, alpha: 1.0)
colors.accentColor = UIColor(white: 0.95, alpha: 1.0)
colors.textColor = UIColor(white: 0.1, alpha: 0.85)
colors.playerBackgroundColor = .black
colors.controlsTextColor = .white
colors.controlsTintColor = .white
colors.controlsMaskVisibleColor = UIColor.black.withAlphaComponent(0.4)
colors.thumbnailsBackgroundColor = UIColor.black.withAlphaComponent(0.5)
colors.periodPickerBorderColor = UIColor(white: 0.7, alpha: 1.0)
SYPlayerConfig.shared.colors = colors
```

### Fonts
```swift
var fonts = SYPlayerFonts()
fonts.titleFont = .systemFont(ofSize: 22, weight: .semibold)
fonts.speedButtonFont = .systemFont(ofSize: 20, weight: .regular)
fonts.timeLabelFont = .monospacedDigitSystemFont(ofSize: 12, weight: .semibold)
fonts.periodPickerFont = .systemFont(ofSize: 14, weight: .regular)
fonts.periodPickerSelectedFont = .systemFont(ofSize: 14, weight: .bold)
SYPlayerConfig.shared.fonts = fonts
```

### Icons
You can override any built-in icon via `SYPlayerConfig.shared.icons`. Any `nil` icons fall back to bundled defaults.

Available fields: `fullscreenEnter`, `fullscreenExit`, `play`, `pause`, `soundOn`, `soundOff`, `rangeSliderStart`, `rangeSliderEnd`, `rangeSliderProgress`.

```swift
var icons = SYPlayerIcons()
icons.play = UIImage(systemName: "play.fill")
icons.pause = UIImage(systemName: "pause.fill")
icons.soundOn = UIImage(systemName: "speaker.wave.2.fill")
icons.soundOff = UIImage(systemName: "speaker.slash.fill")
icons.fullscreenEnter = UIImage(systemName: "arrow.up.left.and.arrow.down.right")
icons.fullscreenExit = UIImage(systemName: "arrow.down.right.and.arrow.up.left")
SYPlayerConfig.shared.icons = icons
```

See the project documentation and source for integration details.

## License
GNU General Public License v3.0. See [LICENSE](LICENSE).
