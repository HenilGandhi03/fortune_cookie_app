# Fortune Cookie App — Developer Docs

## Overview

A Flutter app that displays a random "fortune" (like a fortune cookie slip) on
demand, lets the user favorite fortunes, and keeps a local history. Built for
Android, iOS, macOS, Windows, Linux, and web via Flutter's multi-platform
support.

## Tech Stack

- **Flutter / Dart** (SDK ^3.8.1)
- **State management:** `provider` (`ChangeNotifier`)
- **Local storage:** `hive` / `hive_flutter` (persists fortune history to disk)
- **Sharing:** `share_plus`, plus `url_launcher`
- **Icons:** `font_awesome_flutter`, `cupertino_icons`
- **Code generation:** `hive_generator` + `build_runner` (generates
  `fortune_history.g.dart` from the `FortuneHistory` model)

## Project Structure

```
lib/
  main.dart                     App entrypoint — initializes Hive, registers
                                 adapters, wraps app in MultiProvider
  app.dart                      MaterialApp root widget (MyApp)
  data/
    fortune_data.dart           Static list of fortune strings
  models/
    fortune_history.dart        Hive model for a saved fortune entry
    fortune_history.g.dart      Generated Hive adapter (build_runner output)
  providers/
    fortune_provider.dart       ChangeNotifier: current fortune, history,
                                 favorites, persistence via Hive box
  repositories/
    fortune_repository.dart     Picks a random fortune from fortune_data
  screens/
    home_page.dart              Main screen
    all_fortunes.dart           Full history list
    favourites.dart             Favorited fortunes list
    FortuneScreen.dart          Fortune reveal screen
    share/                      Share flow screen + widgets (share card, buttons)
  widgets/
    fortune_button.dart, fortune_card.dart, fortune_divider.dart,
    home_page_header.dart       Reusable UI pieces
  navbar/
    bottom_navbar.dart          Bottom navigation
  utils/
    app_colors.dart, app_size.dart, context_extensions.dart,
    share_button.dart           Theming, sizing helpers, extensions
```

Platform folders (`android/`, `ios/`, `macos/`, `windows/`, `linux/`, `web/`)
are standard Flutter scaffolding, mostly unmodified.

## Data Flow

1. `main.dart` opens a Hive box (`fortune_history`) and registers the
   `FortuneHistory` adapter before the app starts.
2. `FortuneProvider` (registered via `MultiProvider`) owns the current
   fortune string and reads/writes entries to the Hive box.
3. `FortuneRepository.randomFortune()` picks a random string from the
   hardcoded `fortuneList` in `data/fortune_data.dart`.
4. Screens read from `FortuneProvider` via `provider` to show current
   fortune, history, and favorites; toggling favorite/removing/clearing all
   go through the provider so the UI stays in sync.

## Known Gaps / Audit Notes

- **No `test/` directory.** `flutter_test` is a dev dependency but there are
  no widget or unit tests yet.
- **Missing asset.** `pubspec.yaml` declares `assets/images/crystal_ball.png`
  under `flutter: assets:`, but there is no `assets/` directory in the
  project — this will fail `flutter pub get`/build until the image is added
  or the reference is removed.
- **README is the default Flutter template** (no project-specific setup
  instructions, screenshots, or feature list).
- **Naming inconsistency:** `FortuneScreen.dart` uses PascalCase while every
  other file in `screens/` uses snake_case.
- **Stale build artifacts:** `build/app/intermediates/...` (Flutter debug
  build output) appears to be checked into the folder rather than gitignored
  out — normally this is regenerated and shouldn't be tracked.
- A few fortune strings in `fortune_data.dart` have typos (e.g. "Cookies go
  stake" should probably be "Cookies go stale"; "go with you" appears as
  "with you"; "riches bit the inside" should be "riches but the inside").

## Getting Started

```bash
flutter pub get
flutter pub run build_runner build   # regenerate Hive adapters if models change
flutter run
```

## Suggested Next Steps

- Add the missing `assets/images/crystal_ball.png` or remove the asset
  declaration from `pubspec.yaml`.
- Add unit tests for `FortuneRepository` and `FortuneProvider`, plus a
  widget test for `HomePage`.
- Replace `README.md` with project-specific setup/usage info (this file can
  be merged into it).
- Fix the typos noted above in `fortune_data.dart`.
