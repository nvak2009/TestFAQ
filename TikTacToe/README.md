# TikTacToe

A simple, polished Tic-Tac-Toe game for iPhone and iPad, built with SwiftUI.

## Features

- **Two Players** — pass-and-play on one device
- **vs Computer** — Easy, Medium, and Hard difficulty
- **Score tracking** — wins, losses, and draws
- **Accessible UI** — VoiceOver labels, haptic feedback, winning-line highlight
- **iOS 17+** — modern Observation and SwiftUI patterns

## Open in Xcode (Mac required)

1. Install [Xcode](https://developer.apple.com/xcode/) from the Mac App Store (latest stable).
2. Clone this repo and open:

   ```bash
   open TikTacToe/TikTacToe.xcodeproj
   ```

3. In Xcode, select your **Team** under *Signing & Capabilities* (Apple ID is enough for device testing).
4. Change `PRODUCT_BUNDLE_IDENTIFIER` from `com.example.TikTacToe` to something unique, e.g. `com.yourname.TikTacToe`.
5. Pick an iPhone simulator and press **Run** (▶).

### App icon

Add a 1024×1024 PNG in Xcode:

`TikTacToe` → `Assets.xcassets` → `AppIcon`

## Project layout

```
TikTacToe/
├── TikTacToe.xcodeproj
└── TikTacToe/
    ├── TikTacToeApp.swift
    ├── Models/
    ├── ViewModels/
    ├── Views/
    ├── Assets.xcassets/
    └── PrivacyInfo.xcprivacy
```

## App Store

Step-by-step publishing instructions are in **[APP_STORE_GUIDE.md](./APP_STORE_GUIDE.md)**.

## Requirements

| Item | Version |
|------|---------|
| Xcode | 15.4+ recommended |
| iOS deployment | 17.0+ |
| Language | Swift 5 / SwiftUI |
