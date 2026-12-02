# KCLUSTER Foundation Implementation Plan

**Goal** — Build a runnable Android and iOS Flutter foundation that follows the Taboox mobile architecture and leaves room for the exercise requirements.

**Architecture** — Keep the Taboox entry points and the `config`, `core`, `data`, `domain`, and `presentation` layers. The domain defines contracts and use cases. Data implements the contracts. Presentation calls use cases through Riverpod view models. Build KCLUSTER with its own package identity and bundled public environment defaults.

**Tech stack** — Flutter 3.47.9 with FVM, Riverpod and hooks, GoRouter, Dio, fpdart, Freezed, and json_serializable.

## Milestone 1 — Mobile project and flavors

- [ ] Generate the Flutter project with `--project-name kcluster --org com.josiskino --platforms android,ios`. Pin Flutter 3.47.9 in `.fvmrc`.
- [ ] Set the Android flavors in `android/app/build.gradle.kts` and the iOS build configurations and shared schemes in `ios/Runner.xcodeproj/`. Use `com.josiskino.kcluster` for production and the `.dev` and `.stg` suffixes for the other installations.
- [ ] Run Dart formatting, Flutter analysis, and the Flutter tests. Check that iOS and Android expose all three variants.
- [ ] Commit as `chore: scaffold Flutter project and mobile flavors`.

## Milestone 2 — Shared infrastructure and layer boundaries

- [ ] Add the domain contracts to `lib/core/abstract/`, HTTP and connectivity to `lib/core/network/`, local persistence to `lib/core/storage/` and `lib/core/cache/`, and the corresponding generated providers.
- [ ] Reserve the Taboox layer directories under `lib/domain/` and `lib/data/`. Verify result-to-failure mapping and cache behavior in `test/core/`.
- [ ] Generate providers with `fvm dart run build_runner build`, then run formatting, analysis, and tests.
- [ ] Commit as `feat: add clean architecture and shared infrastructure`.

## Milestone 3 — App startup and adaptive navigation

- [ ] Add `lib/bootstrap.dart`, `lib/flavors.dart`, and the three named entry points. Initialize public environment configuration and shared preferences before installing the root ProviderScope.
- [ ] Wire the router and theme under `lib/config/`, with platform adapters in `lib/core/platform/` and the app entry under `lib/presentation/`.
- [ ] Test the default route under both Material and Cupertino. Verify clean builds on representative Android and iOS flavors, and check the other native flavor settings.
- [ ] Commit as `feat: wire app bootstrap and adaptive navigation`, then push `main` to `origin` and confirm the remote commit.
