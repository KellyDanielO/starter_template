# Flutter Starter

The starting point for every new Flutter app. It ships the shared `core/` layer (design tokens, helpers, API plumbing, shared widgets) and a small demo app built the way we build real apps.

**Read [AGENTS.md](AGENTS.md) before writing code.** It is the coding standard for people and AI agents. `CLAUDE.md` points to it.

## Run it

```bash
flutter pub get
dart run build_runner build
flutter run
```

With no API configured the app runs on mock data. Sign in with the prefilled demo account, or use `fail@example.com` to see a failed login.

To point it at a backend:

```bash
flutter run --dart-define=API_BASE_URL=https://api.example.com
```

## What the demo shows

| Screen | Patterns |
| --- | --- |
| Splash | Session check, timed redirect, `goNamedReplacement` |
| Login | Field validation, `isLoading` submit, error toast, mock prefill, keyboard dismiss |
| Articles (tab) | Paginated provider family, filter chips, pull to refresh, skeleton / error / empty states, load-more footer |
| Article detail | `extra` argument, `initial` + refreshed provider, Hero, inline error, confirm-then-delete |
| New article | `FlowScaffold`, per-field errors, chip selection, notifier mutation + invalidation |
| Profile (tab) | `keepAlive` current user, skeleton header, settings rows, logout through `SessionListener` |

## Starting a new app from this

1. Copy the repo and rename the package (`pubspec.yaml` `name`, Android `applicationId`, iOS bundle id).
2. Set `AppConstants.appName`, colours in `AppColors`, fonts in `AppFonts` and `pubspec.yaml`, and the logo in `assets/svgs/logo.svg`.
3. Add `flutter_launcher_icons` and `flutter_native_splash` config to `pubspec.yaml` with your branding images, then generate them.
4. Replace the endpoint paths in `AppConstants` and adapt `AppHelpers._refreshToken` to the backend's refresh contract.
5. Delete the `articles` feature once you have your first real feature. Keep `auth`, `shell`, `utils` and `profile` as a base.
