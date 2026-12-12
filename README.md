# swift-pinkypink

A SwiftUI iOS app (shown as "Pink") for keeping a catalog of shades of pink. Add a pink by hex, color picker or a photo, name it, and browse or delete saved pinks, with a background music loop and a note played on taps. Pinks are saved as JSON in the app's documents folder.

Active: 2020 to 2026.

## What's here

| Path | What it is |
| --- | --- |
| `skyshop/Views/SwiftUI/` | Catalog grid, add pink sheet, pink detail, hex and photo color pickers |
| `skyshop/Model/` | `PinkModel` (add, check, delete, save), `DataModel` (file storage), `AudioModel`, `PhotoModel` |
| `skyshop/Structs/Pink.swift` | The `Pink` model: name, hex and optional image |
| `skyshop/Extensions/` | Color and hex helpers |
| `skyshop/Audio/` | Background loop and note sounds |
| `App Store Connect Screenshots/` | iPhone and iPad screenshots and a preview video |

To run it, open `skyshop.xcodeproj` in Xcode and run the `skyshop` scheme on an iOS 14 or later simulator.

## Status

Archived in December 2026 in a repo cleanup.
