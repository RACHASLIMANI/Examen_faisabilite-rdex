# Architecture, configuration & commands

Status: static design phase on demo data. No backend contract, no local database yet.

## 1. Startup sequence (`lib/src/bootstrap.dart`)

1. `WidgetsFlutterBinding` + native splash preserved.
2. Global error handlers (Flutter framework + platform dispatcher → `AppLogger`).
3. `EasyLocalization.ensureInitialized()`.
4. `loadEnvironment(flavor)`: loads `env/<flavor>.env`, then `AppEnvironment.fromVariables`
   validates it. Any problem → `ConfigurationErrorApp` lists **all** problems; the app does not
   start half-configured.
5. `configureDependencies(env)`: registers `AppEnvironment`, then the injectable graph.
6. `runApp(LocalizationWrapper(StateWrapper(App())))`.

## 2. Environments & flavors

| Entry point | Flavor | Env file |
|---|---|---|
| `lib/main_dev.dart` (and `lib/main.dart`) | dev | `env/dev.env` |
| `lib/main_staging.dart` | staging | `env/staging.env` |
| `lib/main_prod.dart` | prod | `env/prod.env` |

Variables (documented in `env/example.env`, the only env file under version control):

| Variable | Required | Rules |
|---|---|---|
| `DEMO_MODE` | yes | `true`/`false`. Forbidden `true` in prod. |
| `API_BASE_URL` | when `DEMO_MODE=false` | absolute URL; `https` required outside dev |
| `API_CONNECT_TIMEOUT_MS` | no | positive int, default 15000 |
| `API_RECEIVE_TIMEOUT_MS` | no | positive int, default 30000 |
| `NETWORK_LOGS` | no | `true`/`false`; forbidden `true` in prod; logs are redacted |

**Security:** `env/` is bundled as an asset and can be extracted from the APK/IPA. It holds
non-secret configuration only. Secrets stay on the backend.

The prod env file is intentionally invalid today (no production URL, demo forbidden), so a
prod build cannot accidentally ship on demo data.

**Android native flavors** (`android/app/build.gradle.kts`, dimension `environment`):

| Flavor | Application id | Launcher name | Command |
|---|---|---|---|
| dev | `ctc.dz.visite_pre_rdex.dev` | D&E Dev | `flutter run --flavor dev -t lib/main_dev.dart` |
| staging | `ctc.dz.visite_pre_rdex.staging` | D&E Staging | `flutter run --flavor staging -t lib/main_staging.dart` |
| prod | `ctc.dz.visite_pre_rdex` | Diagnostic & Expertise | `flutter build appbundle --flavor prod -t lib/main_prod.dart` |

All three can be installed side by side. Verified: `flutter build apk --debug --flavor <f> -t
lib/main_<f>.dart` succeeds for dev, staging and prod.

Not done yet:
- **iOS flavor schemes** (Debug-dev, Release-prod, ...) require Xcode on a Mac. Until then iOS
  runs without `--flavor` (`flutter run -t lib/main_dev.dart`). The iOS `Podfile` is created by
  the first iOS build; then apply the permission macros from `SETUP.md` section 4.
- **Release signing**: release uses debug keys. Add the CTC upload keystore (`key.properties`,
  git-ignored) before any store upload.
- Launcher icon and native splash (need the CTC logo).
- Kotlin logs "this and base files have different roots" because the pub cache (`C:`) and the
  project (`D:`) are on different drives: harmless, Kotlin falls back to a full compile.

## 3. Dependency injection

- `lib/src/core/di/injection.dart` — `getIt` + `@InjectableInit configureDependencies`.
- `CoreModule`: `FlutterSecureStorage`, `Dio` (from `createDio`), and the
  `FichesRepository → DemoFichesRepository` alias.
- Annotated classes: `SecureTokenStore` (`TokenStore`), `DemoAuthRepository`
  (`AuthRepository`, `@demo`), `DemoAffairesRepository` (`AffairesRepository`, `@demo`),
  `DemoFichesRepository` (`@demo`).
- Riverpod bridge (the only `getIt` call sites besides bootstrap): `core/di/core_providers.dart`
  and the repository providers of each feature.
- Tests: `getIt.reset()` + `configureDependencies(testEnvironment)` (see
  `test/helpers/pump_app.dart`), or Riverpod `overrideWithValue` on the bridge providers.

Adding a service: annotate it (`@lazySingleton` / `@LazySingleton(as: Contract)`), run
`dart run build_runner build`, expose it to the UI through a provider.

## 4. Networking (`lib/src/core/network/`)

- `createDio(env, tokens)`: base URL, connect/receive/send timeouts, JSON accept header.
- Interceptors: `RequireBaseUrlInterceptor` (fails fast with `ApiNotConfigured`),
  `AuthInterceptor` (Bearer token from `TokenStore`), `RedactingLogInterceptor` (metadata only,
  sensitive headers redacted; disabled in prod).
- `guardApi()` maps `DioException` → `ApiFailure`: `ApiUnreachable`, `ApiTimeout`,
  `ApiUnauthorized`, `ApiForbidden`, `ApiConflict`, `ApiRejected`, `ApiServerError`,
  `ApiCancelled`, `ApiUnexpected`; `isRetryable` drives future retry policy.
- 401 handling (refresh / re-login) is **not implemented**: the auth contract is unknown.
- No endpoint is defined anywhere.

## 5. Models

Freezed: `Engineer`, `Affaire`, `Site`, `Fiche`, `FicheContext`, `EmergencyInfo`,
`FichePhoto`, `SignaturePoint`, `SignatureData`, `FicheEditorState`, `SyncRunState`,
`SyncRunRecord`, `SyncOverview`, `AppEnvironment`.
JSON (`json_serializable`, `explicit_to_json`, `checked`): all value objects above except
`Fiche` (its form answers will get a storage format with the Drift schema) and the UI states.
API DTOs will be added from the verified backend contract only.

## 6. Code generation

```bash
dart run build_runner build      # one-off
dart run build_runner watch      # while editing
```

Note: build_runner 2.15 removed `--delete-conflicting-outputs`.

## 7. Tests

| Suite | File |
|---|---|
| Environment validation | `test/core/config/app_environment_test.dart` |
| DI graph | `test/core/di/injection_test.dart` |
| Dio config, auth header, error mapping, log redaction | `test/core/network/dio_client_test.dart` |
| Model serialization / equality | `test/features/models_serialization_test.dart` |
| Form rules | `test/core/forms/form_rules_test.dart` |
| Editor autosave/validation | `test/features/fiches/fiche_editor_controller_test.dart` |
| Demo sync (no loss / no duplicates) | `test/features/synchronization/sync_controller_test.dart` |
| Screens (phone/tablet/RTL/text ×1.3) | `test/widget_test.dart` |

## 8. Known limitations (from the architecture review)

| Item | Status | Plan |
|---|---|---|
| `env/` asset folder bundles **every** local env file into every build | Accepted for now: values are non-secret, prod.env has no URL | When native flavors exist, use flavor-conditional assets (`- path: env/prod.env` + `flavors: [prod]`) or a CI step copying only the target file |
| Prod cannot start (`DEMO_MODE=false` but no live repositories) | Intentional release blocker | Lifted when live repositories + backend contract exist |
| Domain entities carry `fromJson`/`toJson` | Pragmatic for local value objects | API payloads will use data-layer DTOs + mappers, never the entities |
| 401 / session renewal | Not implemented | Needs the authentication contract |

## 9. Offline & synchronization

Not implemented beyond the demo: drafts and the sync queue live in memory and are lost on
restart. The next step is the Drift schema (local UUIDs, server ids, sync state, outbox,
migrations with schema tests), then the sync engine once the backend contract defines
acknowledgements and idempotency.
