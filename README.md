# KCLUSTER

Flutter field operations app for Android and iOS. The SDK version is pinned in `.fvmrc`.

## Run locally

```sh
fvm install
fvm flutter pub get
fvm flutter run --flavor development -t lib/main_development.dart
```

The default build flavor is production. Each flavor has a dedicated Android variant, iOS scheme, and Dart entry point. The default Dart entry point also uses the flavor selected by Flutter. VS Code exposes the three launch configurations.

| Flavor | Dart entry point | Application and bundle ID |
| --- | --- | --- |
| Development | `lib/main_development.dart` | `com.josiskino.kcluster.dev` |
| Staging | `lib/main_staging.dart` | `com.josiskino.kcluster.stg` |
| Production | `lib/main_production.dart` | `com.josiskino.kcluster` |

### Hosted Firebase demo

Android and iOS connect to the hosted Firebase project `kcluster-f460f` by default. All three flavors have their own app registrations and share the sample interventions in Firestore. The first connected launch creates an anonymous Firebase session. Use two installs to compare the technician and manager views against the same backend.

Firebase Auth and Firestore rules are configured in this repository. To redeploy them to the hosted demo, use Firebase CLI 15.38.0 or a later version that supports Authentication deployment.

```sh
npx --yes firebase-tools@15.38.0 deploy --only auth,firestore:rules --project kcluster-f460f
```

### Local Firebase demo

Start the Firebase Authentication and Firestore emulators from the repository root. These commands use the Firebase CLI and Node.js.

```sh
firebase emulators:start --project demo-kcluster --only auth,firestore
```

In a second terminal, seed the sample interventions and start the app on an Android emulator or iOS simulator.

```sh
node scripts/seed-emulator.mjs
fvm flutter run --flavor development -t lib/main_development.dart \
  --dart-define=FIREBASE_USE_EMULATOR=true
```

The first connected launch creates an anonymous Firebase session. Development and staging builds can use separate installations of the app to play the two roles while sharing the same emulator data.

1. Open the manager overview on one simulator and the technician list on the other. Wait for the list to load on both.
2. Disconnect the technician's network and validate a scheduled intervention. The app reports the queued write locally. An already loaded intervention remains available offline.
3. Restore the technician's connection. The validation synchronizes and the manager's confirmed completion rate updates.

The role switch controls the demo interface. The rules grant anonymous users limited access inside the demo workspace. A remote dashboard sees completed writes after they reach Firestore. Its pending and failed indicators describe writes on the current device. The map uses OpenStreetMap tiles.

### Override the hosted Firebase project

To connect a build to a different Firebase project, register its application ID, enable anonymous Authentication and deploy the Firestore rules. Supply all four public options together using `--dart-define-from-file` or individual Dart defines.

| Key | Value |
| --- | --- |
| `FIREBASE_PROJECT_ID` | Firebase project ID |
| `FIREBASE_API_KEY` | API key from the registered client app |
| `FIREBASE_APP_ID` | Firebase app ID for the platform and flavor |
| `FIREBASE_MESSAGING_SENDER_ID` | Messaging sender ID from the app configuration |

`bootstrap.dart` loads the flavor settings and injects shared preferences. Firebase clients are initialized through Riverpod using the build options above. Keep service account credentials on the server. Local Android releases use the debug key, so configure release signing before distribution.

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
- Firebase data sources expose SDK results to repository implementations. The repositories map snapshots and write outcomes to domain entities and failures.
- View models use generated Riverpod providers to invoke use cases. Use Flutter hooks for widget-local controllers and animations.
- Register screens in GoRouter. Keep platform-specific pages and transitions in the platform adapters.
- Use English for identifiers, comments, messages, documentation, branch names, and Conventional Commits.

## Checks

```sh
fvm dart run build_runner build
fvm dart format --output=none --set-exit-if-changed lib test integration_test
fvm flutter analyze
fvm flutter test
```

Commit generated Riverpod, Freezed, and JSON serialization files together with their sources.

With the emulators running, run the rules and two-session offline integration checks:

```sh
node --test test/firebase/intervention_rules_test.mjs
fvm flutter test integration_test/offline_validation_test.dart -d <device-id> \
  --dart-define=FIREBASE_USE_EMULATOR=true
```
