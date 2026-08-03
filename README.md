# Fortune Cookie App

A Flutter app that cracks open a random fortune on demand, lets you favorite
the ones you like, and keeps a history of everything you've drawn. Runs on
Android, iOS, macOS, Windows, Linux, and web.

## Features

- Tap to reveal a random fortune
- Save fortunes to favorites
- Browse your full fortune history
- Share a fortune via the built-in share sheet
- History and favorites persist locally between app launches

## Tech Stack

- **Flutter / Dart** (SDK ^3.8.1)
- **State management:** [`provider`](https://pub.dev/packages/provider)
- **Local storage:** [`hive`](https://pub.dev/packages/hive) /
  `hive_flutter`
- **Sharing:** `share_plus`, `url_launcher`

## Getting Started

```bash
flutter pub get
flutter pub run build_runner build   # generates the Hive model adapter
flutter run
```

## Project Structure

```
lib/
  main.dart          App entrypoint (Hive setup, providers)
  app.dart            MaterialApp root widget
  data/               Static fortune content
  models/              Hive model for saved fortunes
  providers/          App state (current fortune, history, favorites)
  repositories/        Fortune selection logic
  screens/             App screens (home, history, favorites, share)
  widgets/             Reusable UI components
  navbar/              Bottom navigation
  utils/               Theming, sizing, and helper extensions
```

See [`DOCS.md`](./DOCS.md) for a deeper architecture walkthrough, data flow,
and known issues.

## Testing

```bash
flutter test
```

_No tests exist yet — this is a good first contribution._

## License

No license specified yet.
