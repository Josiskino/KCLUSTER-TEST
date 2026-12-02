# KCLUSTER

Flutter foundation for Android and iOS. The SDK version is pinned in `.fvmrc`.

## Run locally

```sh
fvm install
fvm flutter pub get
fvm flutter run
```

The default flavor is production. Each flavor has a dedicated Android variant, iOS scheme, and Dart entry point. The default Dart entry point also uses the flavor selected by Flutter. VS Code exposes the three launch configurations.

| Flavor | Dart entry point | Application and bundle ID |
| --- | --- | --- |
| Development | `lib/main_development.dart` | `com.josiskino.kcluster.dev` |
| Staging | `lib/main_staging.dart` | `com.josiskino.kcluster.stg` |
| Production | `lib/main_production.dart` | `com.josiskino.kcluster` |

```sh
fvm flutter run --flavor development -t lib/main_development.dart
fvm flutter run --flavor staging -t lib/main_staging.dart
fvm flutter run --flavor production -t lib/main_production.dart
```

`bootstrap.dart` loads the public defaults from `config/env/<flavor>.env` and injects shared preferences into the root `ProviderScope`. The project runs with an empty API URL. Pass `--dart-define=BASE_URL=https://api.example.com` when an endpoint is available. Both bundled defaults and Dart defines are readable from the built app. Keep secrets on the server.

Use `--dart-define=FORCE_PLATFORM=ios` to exercise the Cupertino shell on Android. Local Android releases use the debug key. Configure your own signing before distributing a release.

## Architecture

```text
lib/
├── main.dart, main_<flavor>.dart
├── bootstrap.dart, flavors.dart, app.dart
├── config/           Routes and Material and Cupertino themes
├── core/             Domain contracts, infrastructure, and generated providers
├── domain/           Entities, repository contracts, and use cases
├── data/             Data sources, JSON models, and repository implementations
└── presentation/     Pages, view models, and shared widgets
test/                 Mirrors the app and core layer structure
```

- Domain code uses Dart and `Either<Failure, T>`. Keep Flutter UI, IO, and data implementations outside the domain.
- Data sources use `ApiResult<T>`. Repositories map those results to domain entities and failures.
- View models use generated Riverpod providers to invoke use cases. Use Flutter hooks for widget-local controllers and animations.
- Register screens in GoRouter. Keep platform-specific pages and transitions in the platform adapters.
- Use English for identifiers, comments, messages, documentation, branch names, and Conventional Commits.

## Checks

```sh
fvm dart run build_runner build
fvm dart format --output=none --set-exit-if-changed lib test
fvm flutter analyze
fvm flutter test
```

Commit generated Riverpod, Freezed, and JSON serialization files together with their sources.
