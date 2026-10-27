# Claude Code guide — Diagnostic & Expertise (visite_pre-rdex)

Offline-first Flutter app for CTC engineers (construction diagnostics). Workspace rules,
skills and agents: `../CLAUDE.md` and `../.claude/`. Detailed architecture and commands:
[docs/architecture.md](docs/architecture.md).

**This is the only project where code is generated and modified.** `../AppMob-VisitePreliminaire`
(functional reference) and `../Dima_app` (visual reference) are read-only.

## Stack

| Area | Choice |
|---|---|
| State | Riverpod 3 (`Notifier` / `AsyncNotifier`, `AsyncValue`), manual providers, auto-retry disabled |
| Dependency injection | **GetIt + injectable** composition root (`lib/src/core/di/`); Riverpod bridges to it |
| Models | Freezed 3 + json_serializable (domain entities, states, value objects) |
| Networking | Dio via `createDio()` (`lib/src/core/network/`) — no endpoint until the backend contract exists |
| Configuration | flutter_dotenv, one file per flavor: `env/<flavor>.env` (git-ignored), validated at startup |
| Flavors | Android `productFlavors` dev/staging/prod + `main_<flavor>.dart` (iOS schemes: pending, needs a Mac) |
| App ids | Android `ctc.dz.visite_pre_rdex` (+ `.dev` / `.staging`); iOS `ctc.dz.visitePreRdex` |
| Navigation | go_router, session-driven redirect, `StatefulShellRoute` |
| UI | `lib/src/design_system/` (tokens, `DeStatusColors`, components) + scaffold `App*` kit |
| i18n | easy_localization: fr (default), en, es, ar (RTL) |
| Local DB | Planned: Drift. Today: in-memory demo repositories |

## Architecture rules

- Feature-first Clean Architecture: `features/<f>/{domain,data,presentation}`.
  `domain/` is pure Dart (no Flutter, no `data/` imports). Presentation never touches data sources.
- **DI boundary:** only `bootstrap.dart`, `core/di/` and the Riverpod bridge providers call
  `getIt<T>()` (`appEnvironmentProvider`, `dioProvider`, `authRepositoryProvider`,
  `affairesRepositoryProvider`, `demoFichesRepositoryProvider`). Widgets, notifiers and
  repositories get dependencies through providers / constructors. Register new services with
  injectable annotations (`@lazySingleton`, `@LazySingleton(as: Contract)`, `@demo`), then run codegen.
- Demo implementations live in `features/*/data/demo/` and are annotated `@demo`. Live
  implementations will use another injectable environment. `configureDependencies` fails fast
  when `DEMO_MODE=false` until live repositories exist.
- Riverpod: `ref.watch` in `build`, `ref.read` in callbacks; no `BuildContext` in notifiers;
  navigation/toasts via `ref.listen` in widgets; family notifiers take the argument in the
  constructor. Retries of network writes belong to the sync engine (provider retry disabled).
- Freezed: `@freezed abstract class X with _$X`; add `const X._();` for custom getters.
  `copyWith(field: null)` clears a nullable field. JSON only where a stable format is needed;
  API DTOs are created **only from the verified backend contract** (never invent keys).
- Network: wrap calls in `guardApi(...)`; handle `ApiFailure` subtypes (`ApiUnauthorized`,
  `ApiConflict`, `isRetryable`...). Never log bodies, tokens or passwords.
- Configuration is **not secret**: everything in `env/*.env` ships inside the app.
- Never invent API endpoints or the official Diagnostic & Expertise form
  (`demo_form_schema.dart` is a TEST schema, labelled "non officiel" in the UI).
- Never silently lose offline data; never mark data synced without server acknowledgement.

## UI rules

- Use design-system tokens/components; no hex colors or magic numbers in feature UI.
- Navigation (user decision): rounded floating bottom bar (`DeFloatingNavBar`, max 560 dp wide)
  on every screen size + left `AccountDrawer` (session data only; missing fields hidden).
  Breakpoints 600 / 1024 still drive page layouts (e.g. affaires list/detail split ≥ 1024).
- 48 dp touch targets, AA contrast, text scale up to 1.3, RTL (ar) supported.
- Demo/test content and non-prod flavors are visibly tagged (`DEV · DÉMO`).
- Scaffold `App*` kit (`lib/src/shared/widgets/ui/app/`) remains available; debug gallery at
  `/debug/ui-showcase`.

## Commands

```bash
# run on Android (requires env/<flavor>.env — copy env/example.env)
flutter devices
flutter run --flavor dev     -t lib/main_dev.dart     -d <device_id>
flutter run --flavor staging -t lib/main_staging.dart -d <device_id>

# build
flutter build apk       --flavor staging -t lib/main_staging.dart
flutter build appbundle --flavor prod    -t lib/main_prod.dart   # blocked: no backend yet

# code generation (Freezed, json_serializable, injectable) — after editing annotated files
dart run build_runner build

# quality gates (all must pass before reporting)
dart format --output=none --set-exit-if-changed lib test tool
flutter analyze
flutter test

# design-review screenshots → tool/screenshots/out/ (git-ignored)
flutter test tool/screenshots/screenshots_test.dart --update-goldens
```

Always pair `--flavor X` with `-t lib/main_X.dart`. iOS has no flavor schemes yet (needs Xcode on
a Mac); release builds are still signed with debug keys (CTC keystore pending).

## Modify with caution

| Path | Why |
|---|---|
| `lib/src/bootstrap.dart` | Startup order: bindings → errors → i18n → env → DI → runApp |
| `lib/src/core/di/` | Composition root; regenerate `injection.config.dart` after changes |
| `lib/src/core/config/` | Validation rules for every environment |
| `lib/src/routing/` | Central routes and session redirect |
| `lib/src/design_system/` | Global visual system |
| `pubspec.yaml` | New packages need the user's approval |

Generated files (`*.freezed.dart`, `*.g.dart`, `*.config.dart`) are never edited by hand.

## Hard limits

- No BLoC/Cubit; no second routing or state-management library.
- No secrets in `env/`, assets or the repo; no plaintext passwords anywhere.
- Do not disable lints without an explanatory comment.
