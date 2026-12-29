# Polygon

Polygon is a window manager for macOS. Move and resize windows with keyboard shortcuts, or by dragging them to the edges of the screen. It is a personal fork of [Rectangle](https://github.com/rxhanson/Rectangle).

<img width="612" height="810" alt="The Shortcuts tab of the settings window" src="https://github.com/user-attachments/assets/c088d1e2-3661-4041-ac30-95da89ac4a41" />

- **Keyboard shortcuts** for halves, thirds, quarters, maximize, center, moving between displays, and more
- **Snap areas**: drag a window to a screen edge or corner to place it
- **Tiling** of all windows on a display into rows or columns
- **Freeform positions**: draw your own areas and assign shortcuts to them
- **URL actions** for scripting, such as `open -g "polygon://execute-action?name=left-half"`

See [TerminalCommands.md](TerminalCommands.md) for hidden preferences and the full list of URL actions.

## Setup

You need macOS 14 or later, and Xcode 26 or later to build. There are no prebuilt releases.

```bash
git clone https://github.com/korebhaumik/polygon.git
cd polygon
xcodebuild -project Polygon.xcodeproj -scheme Polygon -configuration Release -derivedDataPath build CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY=- DEVELOPMENT_TEAM=
cp -R build/Build/Products/Release/Polygon.app /Applications/
open /Applications/Polygon.app
```

On first launch, allow Polygon in **System Settings > Privacy & Security > Accessibility**. Quit Rectangle and other window managers first, since they respond to the same shortcuts.

If windows stop responding after a rebuild, reset the permission and grant it again:

```bash
tccutil reset Accessibility com.korebhaumik.Polygon
```

## About this fork

This project is just an extension of Rectangle, designed for my personal use and my own needs. If you want to use this fork, you have full permission to use, modify and share it under the terms of the [MIT License](LICENSE).

## Credits

Polygon exists because of the work of others:

- [Rectangle](https://github.com/rxhanson/Rectangle) by Ryan Hanson and its [contributors](https://github.com/rxhanson/Rectangle/graphs/contributors), which this project is a fork of
- [Spectacle](https://github.com/eczarny/spectacle) by Eric Czarny, which Rectangle is based on
- [MASShortcut](https://github.com/rxhanson/MASShortcut), created by Vadim Shpakovski and maintained as a fork by Ryan Hanson, for shortcut recording
- [Sparkle](https://sparkle-project.org) by Andy Matuschak and the Sparkle Project contributors, for the update framework
- App icon by Giovanni Maria Cusaro (@gmcusaro), with the Liquid Glass version by [Alexander Käßner](https://www.alexkaessner.de) (@alexkaessner)
