# Flutter Standard

This file is the source of truth for how these Flutter apps are built. It applies to people and to coding agents (Claude Code, Codex, Cursor, Copilot). `CLAUDE.md` imports it.

The starter in this repo is a working example of every rule below. When this document and the code disagree, fix one of them in the same PR. When you are unsure how to do something, find where the starter already does it and copy that.

---

## 0. The rules that matter most

If you read nothing else, follow these.

1. **No unnecessary comments.** Only comment a non-obvious WHY: a hidden constraint, a workaround, a subtle invariant. Never comment WHAT the code does. No section-banner comments.
2. **Reuse first.** Use an existing widget, helper or token if one fits. If none fits, build a reusable one in `lib/core/` instead of writing a one-off inline.
3. **Follow the existing patterns.** Use the same structure, naming, theming (`AppColors`, `AppTypo`, `AppSpacing`, `AppRadius`, `AppMotion`) and state management that is already here. Don't introduce a new pattern (BLoC, GetX, Provider, `setState`-heavy screens, a different HTTP client) without agreement from the team.
4. **Navigation goes through go_router only.** Never call `Navigator.push`, `MaterialPageRoute`, `CupertinoPageRoute` or `PageRouteBuilder` to open a screen. See [Navigation](#5-navigation).
5. **API layering is fixed:** `AppConstants` (URL) → feature `RestClient` (retrofit) → feature service → provider → view. Views never touch Dio, a `RestClient` or a service directly.
6. **Every async screen handles all four states:** a `Skeletonizer` loading state shaped like the real layout (no bare spinners), a typed error view with retry, an empty state for empty lists, and the data.
7. **Validate before you send.** Never send unvalidated input to the API. Use the `isLoading` state of the shared buttons for submits.
8. **Every screen with a text field closes the keyboard when tapping outside** (`.dismissKeyboardOnTap` on the `Scaffold`, or `FlowScaffold`).
9. **`flutter analyze` is clean and `flutter test` passes** before you open a PR.

---

## 1. Stack

| Concern | Package | Notes |
| --- | --- | --- |
| State | `hooks_riverpod`, `flutter_riverpod`, `riverpod_annotation` + `riverpod_generator` | Riverpod 3. Always use code generation (`@riverpod`). |
| Local widget state | `flutter_hooks` | `HookWidget` / `HookConsumerWidget` with `useState`, `useTextEditingController`, `useEffect`, etc. |
| HTTP | `dio` + `retrofit` + `retrofit_generator` | One `RestClient` per feature. |
| Models | `freezed` + `json_serializable` | API DTOs only. Domain models are plain Dart classes. |
| Routing | `go_router` | Through `AppHelpers` and `AppRouter`. |
| Loading UI | `skeletonizer` | Wrapped by `AppSkeleton`. |
| Toasts | `toastification` | Wrapped by `alertDialog(...)`. |
| Images | `cached_network_image`, `flutter_svg` | Wrapped by `CustomNetworkImage`, `SvgIcon`. |
| Storage | `flutter_secure_storage` | Through `AppHelpers().writeData/getData`. |
| Formatting | `intl` | Through `AppFormat`. |
| Logging | `logger` | Debug builds only for request logs. Never `print`. |
| Links | `url_launcher` | Through `AppHelpers.openLink / openExternal`. |
| Images from device | `image_picker` | Through `AppHelpers.pickImage`. |
| Icons/splash | `flutter_launcher_icons`, `flutter_native_splash` (dev) | Configure per app in `pubspec.yaml`. |

Add a package only when nothing above covers it, and wrap it behind a `core/` helper or widget so the rest of the app never imports it directly.

---

## 2. Commands

```bash
flutter pub get
dart run build_runner build          # generate *.g.dart / *.freezed.dart once
dart run build_runner watch          # keep generating while you work
flutter run                          # mock data (no API configured)
flutter run --dart-define=API_BASE_URL=https://api.example.com
flutter analyze
flutter test
dart format lib test
dart run flutter_launcher_icons      # after adding assets/branding images
dart run flutter_native_splash:create
```

- Generated files (`*.g.dart`, `*.freezed.dart`) are committed. Never edit them by hand. Rerun build_runner after changing any `@riverpod`, `@freezed`, `@JsonSerializable` or `@RestApi` file.
- This build_runner version no longer accepts `--delete-conflicting-outputs`. If generation conflicts, delete the stale generated file and run it again.

### Mock mode

`AppConstants.baseUrl` comes from `--dart-define=API_BASE_URL=...`. When it is empty, `AppConstants.useMockData` is true and every service returns data from its `service/mock/` file after a short delay. This lets UI work start before the backend exists, and lets anyone run the app with no setup. Demo credentials live in `core/constants/demo_data.dart` and prefill forms only in mock mode.

---

## 3. Project structure

```
lib/
  main.dart                      # bootstrap only: orientation, overlay style, ProviderScope, MaterialApp.router
  core/
    constants/
      app_constants.dart         # app name, baseUrl, storage keys, ALL endpoint paths
      app_router.dart            # the single GoRouter
      app_assets.dart            # asset paths
      demo_data.dart             # mock-mode prefill values
    data_state/
      data_state.dart            # DataState > DataFailure > NetworkFailure / CooldownFailure
      fetch_state.dart
      no_retry.dart              # retry: noRetry for providers
    design/
      app_colors.dart  app_typo.dart  app_fonts.dart  app_spacing.dart
      app_radius.dart  app_motion.dart  app_theme.dart  app_scroll_behavior.dart
      extension.dart             # context.title1, style.muted, 16.hSpacing ...
    helpers/
      app_helpers.dart           # navigation, Dio, tokens, storage, API wrapper, error toasts
      validators.dart            # Validators.email / required / newPassword ...
      formatters.dart            # AppFormat.naira / smartDate / timeAgo ...
    models/
      api_response.dart          # ApiResponse<T> { data, message }
      paginated_response.dart    # PaginatedResponse<T> { data, meta, message }, PageMeta
      paged.dart                 # Paged<T> + loadNextPage for infinite lists
    widgets/                     # every shared widget (see §11)
  features/
    <feature>/
      models/
        <thing>.dart             # domain models (plain Dart), enums, drafts
        <feature>_api.dart       # freezed DTOs + request bodies + toDomain()/toRequest() mappers
      providers/
        <feature>_provider.dart  # all providers for the feature
      service/
        <feature>_service.dart   # wraps RestClient, maps DTO -> domain, mock branch
        remote/rest_client.dart  # retrofit interface
        mock/<feature>_mock_data.dart
      presentation/
        screens/<name>_screen.dart
        widgets/<name>.dart      # widgets used only by this feature
test/
  core/...                       # pure logic tests
  features/<feature>/...         # DTO mapping and feature logic tests
assets/
  fonts/  images/  svgs/
```

Rules:

- One feature per folder, named for the product area (`auth`, `articles`, `profile`, `wallet`), snake_case.
- A widget used by two features moves to `core/widgets/`. A widget used by one feature stays in that feature's `presentation/widgets/`.
- `features/utils/` holds app-level screens that aren't a product feature (splash, image viewer, status, maintenance). `features/shell/` holds the tab shell.
- File names are snake_case and match the main class: `ArticleDetailScreen` lives in `article_detail_screen.dart`.

---

## 4. Code style

### Imports

- Relative imports inside `lib/` (`prefer_relative_imports` is on). Package imports only in `test/`.
- **Every relative import uses `show`** with exactly the names used. Package imports for big libraries (`flutter/material.dart`, `hooks_riverpod`, `dio`) don't need `show`.
  ```dart
  import '../../../../core/design/app_colors.dart' show AppColors;
  import '../../providers/articles_provider.dart' show articleFeedProvider;
  ```
- `part` files and DTO files imported for many types may skip `show` (`import '../models/article_api.dart';`).
- Order: `dart:` → `package:` → relative. `dart format` keeps the rest.

### Naming

| Thing | Convention | Example |
| --- | --- | --- |
| Screen | `<Name>Screen`, `static const routeName = '/kebab-path'` | `ArticleDetailScreen`, `'/article'` |
| Open-screen helper | `show<Name>(context, ...)` top-level function in the screen file | `showArticleDetail(context, article)` |
| Provider (generated) | function/class name → `<name>Provider` | `articleFeedProvider` |
| Service | `<Feature>Service` | `ArticleService` |
| Retrofit client | `RestClient` (one per feature, namespaced by folder) | |
| DTO | `<Name>Dto`, request bodies `<Name>Request` | `ArticleDto`, `LoginRequest` |
| Mapper | extension `<Dto>Mapping` with `to<Domain>()` | `ArticleDtoMapping.toArticle()` |
| Mock data | `<Feature>MockData` with static members | `ArticleMockData.page(...)` |
| Skeleton data | `kSkeleton<Thing>` / `kSkeleton<Things>` | `kSkeletonArticles` |
| File-level constants | `k` prefix, lowerCamel | `kArticlePageSize`, `kMaxTitleLength` |
| Private widget helpers | `_Name` classes in the same file | `_TabButton` |
| Enums that come from the API | label + `fromServer` with a safe fallback | see `ArticleCategory` |

### Language

Write modern Dart 3. The codebase relies on:

- `final` everywhere a value isn't reassigned (`prefer_final_locals` is on). `const` constructors and widgets wherever possible.
- Switch expressions and pattern matching instead of if/else ladders:
  ```dart
  final (background, foreground) = switch (tone) {
    PillTone.success => (AppColors.successSoft, AppColors.success),
    ...
  };
  ```
- Records for small tuples (`PageOf<T> = ({List<T> items, PageMeta meta})`, `List<(T, String)> options`).
- Collection `for`/`if` instead of `.map().toList()` when building lists:
  ```dart
  items: [for (final article in response.data) article.toArticle()],
  ```
- Null-aware elements in widget lists: `children: [?icon, Text(text)]`.
- Dot shorthands where the type is obvious: `style: .minimal`, `brightness: .dark`.
- `spacing:` on `Row`/`Column` instead of `SizedBox` between every child, when the gaps are equal.
- Single quotes (`prefer_single_quotes`).
- Small private functions inside `build` (`Future<void> submit() async {...}`, `Widget list(...) => ...`) rather than many tiny private widget methods on the class.
- `final _ = await ref.refresh(provider.future);` to explicitly discard a `@useResult` value.
- Doc comments (`///`) only on public APIs whose behaviour isn't obvious from the name, written as a plain sentence about behaviour ("Returns null when it could not be saved; the error is already shown.").
- No `print`. Use `Logger` in helpers, never in widgets.
- No `!` on values that can be null at runtime. Prefer `?.`, `??`, or an early return.
- Use `context.mounted` after every `await` before touching `context` or hook state.

### Formatting

`dart format` (tall style, trailing commas handled by the formatter). Don't fight it. Keep lines under 80 columns.

---

## 5. Navigation

All navigation is go_router through `AppHelpers` and `AppRouter`.

### Declaring a screen

```dart
void showArticleDetail(BuildContext context, Article article) {
  AppHelpers.goNamed(
    routeName: ArticleDetailScreen.routeName,
    context: context,
    extra: article,
  );
}

class ArticleDetailScreen extends HookConsumerWidget {
  static const routeName = '/article';

  final Article initial;

  const ArticleDetailScreen({super.key, required this.initial});
  ...
}
```

### Registering it

Every screen is registered in `core/constants/app_router.dart` with `AppHelpers.createCustomTransitionRouteExtra`. The generic type is the type of `extra`:

```dart
AppHelpers.createCustomTransitionRouteExtra<Article>(
  path: ArticleDetailScreen.routeName,
  screenBuilder: (extra, params) => ArticleDetailScreen(initial: extra!),
),
```

Transitions (`AppTransition`):

| Value | Use for |
| --- | --- |
| `cupertino` (default) | Normal pushed screens. Keeps iOS swipe-back. |
| `fadeSlide` | Flows that feel like a sheet (create/edit). Becomes `cupertino` on iOS so swipe-back still works. |
| `fade` | Splash → login, onboarding, status/result screens. |
| `overlay` | Full-screen viewers dismissed by dragging (the image viewer). Fades in and keeps the screen below visible. |
| `none` | Tab roots inside the shell. |

### Moving between screens

| Want | Call |
| --- | --- |
| Push on top | `AppHelpers.goNamed(routeName:, context:, extra:)` (returns the popped value) |
| Replace the whole stack | `AppHelpers.goNamedReplacement(...)` (`context.go`) |
| Replace only the current screen | `AppHelpers.goReplace(...)` (`context.replace`) |
| Leave a screen | `context.pop()` |
| Close a dialog / bottom sheet | `Navigator.pop(context, value)` (only here) |

- Pass arguments through `extra`. For more than one argument, make an args class (`OtpScreenArgs`) in the screen file.
- Use path parameters (`params`) only for deep links.
- A `showXScreen(context, ...)` wrapper is encouraged; it only builds `extra` and calls `AppHelpers`.
- Detail screens take the list item as `initial` and watch the detail provider, showing `latest.value ?? initial`. This makes the screen render instantly and refresh in place.
- Tabs live in `StatefulShellRoute.indexedStack` + `AppShell`. The tab bar is docked as the shell's `bottomNavigationBar`, so the `Scaffold` already keeps tab content above it; tab screens need no extra bottom padding.
- Navigation outside a widget (session expiry) uses `AppRouter.router.go(...)`.

---

## 6. API layer

The chain is always:

```
AppConstants (path) → RestClient (retrofit) → <Feature>Service → provider → view
```

### 6.1 Endpoints: `AppConstants`

Every path is a `static const String` in `AppConstants`, grouped by feature under a `// Feature` comment. Never hardcode a URL in a client, service or provider.

```dart
// Articles
static const String articlesUrl = '/articles';
static const String articleUrl = '/articles/{articleId}';
```

### 6.2 `RestClient` (one per feature)

`lib/features/<feature>/service/remote/rest_client.dart`:

```dart
@RestApi()
abstract class RestClient {
  factory RestClient(Dio dio, {String? baseUrl}) = _RestClient;

  @GET(AppConstants.articleUrl)
  Future<ApiResponse<ArticleDto>> getArticle(
    @Path('articleId') String articleId, {
    @Header('Authorization') required String token,
  });
}
```

- Returns the wire shape: `ApiResponse<Dto>`, `PaginatedResponse<Dto>`, or `void`.
- Authenticated endpoints take `@Header('Authorization') required String token`. The Dio interceptor only refreshes tokens on requests that carry this header.
- Query params are named and optional with sensible defaults.

### 6.3 DTOs vs domain models

- `models/<feature>_api.dart` holds `@freezed` DTOs that mirror the JSON exactly (`@JsonKey(name: 'snake_case')`, `@Default(...)` for anything the server may omit), request bodies, and mapper extensions.
- `models/<thing>.dart` holds the domain models the UI uses: plain immutable classes with `const` constructors, computed getters, enums with labels.
- Map at the edge: `ArticleDto.toArticle()`, `ArticleDraft.toRequest()`. Convert times with `.toLocal()` in the mapper. Parse server enums with `fromServer` that falls back to a safe value, so an older app never crashes on a new value.
- The UI never sees a DTO.

### 6.4 Services

```dart
class ArticleService {
  final RestClient client;

  ArticleService({RestClient? client})
    : client = client ?? RestClient(AppHelpers().dioConfig());

  Future<String> _token() => AppHelpers().bearerToken();

  Future<Article> getArticle(String id) => AppHelpers.handleApiRequest(() async {
    if (AppConstants.useMockData) {
      await ArticleMockData.latency();
      return ArticleMockData.byId(id);
    }
    final response = await client.getArticle(id, token: await _token());
    return response.data.toArticle();
  });
}
```

- Every call is wrapped in `AppHelpers.handleApiRequest`, which turns any failure into a `DataState` (see §7).
- Services return domain models (`Article`, `PageOf<Article>`, `List<Article>`), never DTOs or `ApiResponse`.
- Services own request building, uploads before a save, and interpreting status codes that mean something (`404` on "my profile" → return `null`).
- The mock branch sits at the top of each method behind `AppConstants.useMockData`.

### 6.5 Session and tokens

All in `AppHelpers`:

- `saveTokens`, `clearTokens`, `getToken`, `bearerToken`, `isLoggedIn`.
- `dioConfig()` adds an interceptor that:
  - refreshes the access token shortly before a JWT expires,
  - on `401`, refreshes once (single-flight: concurrent requests share one refresh) and retries,
  - only ends the session when the server rejects the refresh token. Rate limits, outages and dropped connections keep the user signed in,
  - logs requests/responses in debug builds with `password`, `pin`, `token`, `otp`, `bvn` redacted.
- `AppHelpers.onSessionExpired` is set by `CurrentUser`; `SessionListener` sends the user to login when the user goes from signed in to null.
- Adjust `_refreshToken` (URL, body keys, response shape) to your backend's contract; keep the outcome rules.

---

## 7. Errors

### The error model

```
DataState (abstract, implements Exception)
└── DataFailure(status, message)
    ├── NetworkFailure        # no connection / timeout
    └── CooldownFailure       # 429, carries retryAfterSeconds
```

`handleApiRequest` guarantees services only throw these. Add a subclass when the UI needs to react to a specific server error (for example `PlanQuotaFailure`).

### Showing errors

| Situation | Use |
| --- | --- |
| A provider failed to load a screen or section | `ErrorView(error:, onRetry:)` in `.when(error:)`. It picks icon and copy from the error type (`ErrorKind.of`). |
| A small inline section failed | `CompactErrorView` |
| A submit/action failed in a view | `AppHelpers.handleError(error)` in the `catch` (shows a toast, returns the message) |
| An action failed inside a notifier | `AppHelpers.handleError(error)`, then return `null`/`false` so the view knows it failed |
| Success feedback | `alertDialog(message: '...', isError: false)` |

- Never show raw exception text to users. `5xx` always shows "Something went wrong".
- `ErrorView` hides retry for `401/403` (retrying won't help).
- Don't write one-off error UI. Extend `ErrorView`/`ErrorKind` instead.

---

## 8. State management (Riverpod 3 + hooks)

### Where providers live

All providers for a feature are in `features/<feature>/providers/<feature>_provider.dart`, generated with `@riverpod`.

```dart
@Riverpod(keepAlive: true)
ArticleService articleService(Ref ref) => ArticleService();

@Riverpod(retry: noRetry)
Future<Article> article(Ref ref, String articleId) {
  ref.watch(currentUserIdProvider);
  return ref.watch(articleServiceProvider).getArticle(articleId);
}
```

### Rules

- **Service providers** are `@Riverpod(keepAlive: true)`.
- **Data providers** default to `@riverpod` (auto-dispose) for screen-scoped data, search results, details and anything that should be fresh on re-entry.
- `@Riverpod(keepAlive: true)` only when data must survive across screens or the session: the current user, app config, "my" collections that several screens read. Don't keepAlive by reflex.
- Add `retry: noRetry` to providers that load data. Riverpod 3 retries failures automatically; our error views already offer retry, so auto-retry only hides errors.
- Providers that depend on who is signed in call `ref.watch(currentUserIdProvider)` first, so they reset on login/logout.
- Providers call services. Never Dio or a `RestClient`.
- Families are just parameters: `articleFeedProvider(category)`.

### Mutations live on notifiers

Views never call a service to change data. They call a method on a notifier, which calls the service, updates its own state, and invalidates whatever is now stale.

```dart
@Riverpod(keepAlive: true, retry: noRetry)
class MyArticles extends _$MyArticles {
  @override
  Future<List<Article>> build() {
    ref.watch(currentUserIdProvider);
    return ref.watch(articleServiceProvider).listMine();
  }

  /// Returns null when it could not be published; the error is already shown.
  Future<Article?> create(ArticleDraft draft) async {
    try {
      final article = await ref.read(articleServiceProvider).createArticle(draft);
      state = AsyncData([article, ...?state.value]);
      ref.invalidate(articleFeedProvider);
      return article;
    } catch (error) {
      AppHelpers.handleError(error);
      return null;
    }
  }
}
```

Two accepted shapes for a mutation:

1. **Notifier shows the error** (`AppHelpers.handleError`) and returns `null`/`false`. The view just checks the result. Use this for most actions.
2. **Notifier rethrows** (like `CurrentUser.login`). The view wraps the call in `try/catch` and calls `AppHelpers.handleError`. Use this when the view needs the exception (inline field errors, special cases).

A notifier that holds mutations and is read with `ref.read(...notifier)` from a callback must be `keepAlive` or currently watched by the screen; an auto-dispose notifier nobody watches can be disposed while the request is in flight.

### Refresh, submit and invalidate

- To fetch fresh values, `ref.refresh(provider.future)`. Never `ref.read(provider.future)` for this; it can return the cached value.
- Pull-to-refresh:
  ```dart
  Future<void> refresh() async {
    try {
      final _ = await ref.refresh(feed.future);
    } catch (_) {}
  }
  ```
  The `catch` is empty on purpose: `.when(error:)` already shows the error. For several providers: `await Future.wait([ref.refresh(a.future), ref.refresh(b.future)])` in the same `try`.
- After a state change makes other providers stale (submit, delete, login, logout), `ref.invalidate(...)` them. Invalidating a family provider without arguments (`ref.invalidate(articleFeedProvider)`) resets every member.
- Retry buttons on error views call `ref.invalidate(provider)`.

### Widgets

- Screens are `HookConsumerWidget`. Widgets that need hooks but no providers are `HookWidget`. Pure display widgets are `StatelessWidget`.
- Avoid `StatefulWidget`; use hooks (`useState`, `useTextEditingController`, `useFocusNode`, `useAnimationController`, `useEffect`, `useMemoized`, `useListenable`).
- `ref.watch` in `build`, `ref.read` in callbacks, `ref.listen` for side effects (navigation, toasts).
- Local UI state (selected tab, form errors, `saving`) is `useState` in the screen. It doesn't go in a provider.

---

## 9. Rendering async data

Every screen or section backed by an async provider follows this shape:

```dart
ref.watch(feed).when(
  data: (paged) => paged.items.isEmpty
      ? EmptyView(icon: ..., title: ..., message: ..., action: ...)
      : RefreshIndicator.adaptive(onRefresh: refresh, child: ...),
  loading: () => AppSkeleton(child: list(kSkeletonArticles)),
  error: (error, _) => ErrorView(error: error, onRetry: () => ref.invalidate(feed)),
)
```

- **loading:** `AppSkeleton` (shimmer on `Skeletonizer`) over the real layout built from `kSkeleton*` stand-in data defined in `presentation/widgets/<feature>_skeletons.dart`. No `CircularProgressIndicator` for screen or section loads. Inside slivers use `AppSkeleton.sliver`.
- **error:** `ErrorView` / `CompactErrorView`, with `onRetry` when retrying makes sense.
- **empty:** `EmptyView` with an icon, a short title, one line of help and, when there is an obvious next step, an action.
- **data:** the real UI.
- Detail screens that already have data from the list show it immediately and put a `CompactErrorView` inline if the refresh fails.

### Tab screens with a header and filter tabs

The whole screen is one `CustomScrollView`, so the header scrolls away and the tabs stick to the top (see `ArticlesScreen`):

```dart
RefreshIndicator.adaptive(
  onRefresh: refresh,
  child: CustomScrollView(
    slivers: [
      SliverToBoxAdapter(child: ScreenHeader(...)),
      AppTabs<ArticleCategory?>.pinned(options: ..., selected: ..., onChanged: ...),
      ...content(), // the four states, each as slivers
    ],
  ),
)
```

- `content()` returns slivers from `.when(...)`: the list for data, `AppSkeleton.sliver` for loading, and `SliverFillRemaining(hasScrollBody: false, child: EmptyView/ErrorView)` for empty and error, so those stay centred under the tabs.
- Never put the header and tabs in a `Column` above an `Expanded` list; they then take up the screen while the user reads.

### Infinite lists

Use `Paged<T>` + `loadNextPage` (see `ArticleFeed`):

- Notifier `build` returns `Paged.first(await service.list(...))`. A `loadMore()` method calls `loadNextPage(...)`.
- Services return `PageOf<T>` (`({List<T> items, PageMeta meta})`).
- The view wraps the scroll view in `NotificationListener<ScrollNotification>` with `loadMoreWhenNearEnd(n, notifier.loadMore)` and ends the list with `LoadMoreFooter`.
- A failed next page sets `loadMoreError` and never replaces what's on screen.

---

## 10. Forms and submitting

The login and create-article screens are the reference.

```dart
final title = useTextEditingController();
final titleError = useState<String?>(null);
final saving = useState(false);

bool validate() {
  titleError.value = Validators.minLength(title.text, 'title', 6);
  return titleError.value == null;
}

Future<void> publish() async {
  if (!validate()) return;
  FocusManager.instance.primaryFocus?.unfocus();
  saving.value = true;
  final article = await ref.read(myArticlesProvider.notifier).create(draft);
  if (!context.mounted) return;
  saving.value = false;
  if (article == null) return;
  alertDialog(message: 'Article published', isError: false);
  AppHelpers.goReplace(routeName: ArticleDetailScreen.routeName, context: context, extra: article);
}
```

- Validate everything first with `Validators.*` (add new validators there, not inline). Each field has its own `useState<String?>` error, passed to `CustomTextfield(errorText:)` and cleared in `onChanged`.
- Unfocus before submitting.
- Submit state is the shared button's `isLoading` (`CustomRoundedButton(isLoading: saving.value)`). No custom spinners or overlays.
- Check `context.mounted` after every `await`.
- Use `AutofillGroup` + `autofillHints` on auth forms, `textInputAction` + `onSubmitted` to move between fields and submit.
- Keyboard: end the `Scaffold` with `.dismissKeyboardOnTap` (`return Scaffold(...).dismissKeyboardOnTap;`), or use `FlowScaffold` (which already does), and set `keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag` on scroll views.
- Destructive actions go through `showConfirmationPopup(..., destructive: true)` first.
- Field limits are file-level constants (`kMaxTitleLength`).

---

## 11. Design system

Never hardcode a colour, font size, radius, spacing value or duration in a feature. Use the tokens. If a value is missing, add a token.

| Token file | What | Use |
| --- | --- | --- |
| `AppColors` | Semantic colours: `background`, `foreground`, `card`, `primary`/`primaryForeground`, `secondary`, `muted`/`mutedForeground`, `subtleForeground`, `accent`/`accentSoft`, `destructive`/`destructiveSoft`, `success`/`successSoft`, `warning`/`warningSoft`, `border`, `input`, `ring` | `AppColors.mutedForeground` |
| `AppTypo` | `largeTitle`, `title1`–`title3`, `headline`, `body`, `bodyMedium`, `callout`, `subhead`, `footnote`, `caption`, `button`, `amount` | `context.title2` or `AppTypo.title2` |
| `AppSpacing` | `space1`(4) … `space12`(48), `screen` (horizontal screen padding) | `EdgeInsets.all(AppSpacing.space4)` |
| `AppRadius` | `xs` … `xl`, `pill`, plus `*Radius` `BorderRadius` constants | `AppRadius.lgRadius` |
| `AppMotion` | `fast`, `normal`, `slow`, `page` durations; `standard`, `emphasized`, `spring` curves | `AnimatedContainer(duration: AppMotion.normal)` |
| `AppFonts` | font family names | |
| `AppTheme` | `ThemeData` + system overlay style built from the tokens | `main.dart` only |

Extensions in `core/design/extension.dart`:

```dart
Text('Title', style: context.title1);
Text('Muted', style: context.callout.muted);       // .muted .subtle .primary .accent .destructive
Text('Bold', style: context.body.semibold);         // .medium .semibold .bold
Text('Custom', style: context.footnote.withColor(AppColors.success));
AppSpacing.space4.hSpacing;                         // SizedBox(height: 16)
8.wSpacing;                                         // SizedBox(width: 8)
'#5B4BDB'.toHexColor;
Scaffold(...).dismissKeyboardOnTap;                 // tap outside a field closes the keyboard
```

Starting a new app: change `AppColors`, `AppFonts` (and the font files + `pubspec.yaml`), the logo in `assets/svgs/logo.svg`, and `AppConstants.appName`. Keep the token names, so shared widgets keep working.

Interaction feel: tappable custom UI uses `AppPressable` (scale + opacity + light haptic) rather than raw `GestureDetector`/`InkWell`. The theme turns off Material splashes. Entry animations use `FadeSlideIn(index: n)` for staggered reveals.

Polish every screen should have:

- Content images (covers, photos, attachments, avatars on a profile) open full screen with `showImageViewer`, passing the image's `Hero` tag so it flies into place. List thumbnails open their item instead.
- Text over a photo stays readable: a `CircleIconButton` for controls, and a light status bar (`systemOverlayStyle`) while a dark cover sits behind it.
- When a collapsing app bar hides the page title, it shows the title in the bar once the in-page title scrolls under it (see `ArticleDetailScreen`).
- Header and filter tabs scroll as one page, with the tabs pinned (§9).

---

## 12. Shared widgets (`lib/core/widgets/`)

Check this list before building UI.

| Widget | Purpose |
| --- | --- |
| `CustomRoundedButton`, `CustomOutlinedRoundedButton`, `CustomTextButton` | All buttons. Primary/outlined take `isLoading`, `icon`, `width`, `height`. |
| `CustomTextfield` | All text inputs: `title`, `errorText`, `helperText`, `isPassword`, `prefixIcon`, `maxLines`, `autofillHints`. |
| `FieldErrorText` | Animated error line under any custom field (chips, pickers). |
| `AppPressable` | Tap feedback wrapper. |
| `AppCard` | Bordered card surface, optional `onTap`. |
| `AppSkeleton` / `AppSkeleton.sliver` | Loading shimmer. |
| `ErrorView`, `CompactErrorView`, `ErrorKind` | Typed error states. |
| `EmptyView` | Empty states. |
| `LoadMoreFooter`, `loadMoreWhenNearEnd` | Paged list footer and trigger. |
| `ScreenHeader` | Large title + subtitle + actions at the top of tab screens. |
| `FlowScaffold` | Pushed form/flow screen: back button, title, scrolling body, pinned bottom action, keyboard dismiss. |
| `AppBackButton` | Back chevron that calls `context.pop()`. |
| `CircleIconButton` | Round icon button with its own backdrop, for controls over photos. |
| `SectionHeader` | Section title with optional "See all". |
| `StatusPill` + `PillTone` | Small status/category labels. |
| `AppTabs<T>` / `AppTabs.pinned` | Underlined, scrollable text tabs for switching filters or sections. `.pinned` is a sliver that sticks to the top of a `CustomScrollView` (the article categories). |
| `FilterChips<T>` | Single-select chips for picking a value in a form; `wrap: true` flows them onto new lines instead of scrolling. |
| `MenuTile` | Settings-style row. |
| `IconTile` | Rounded square icon badge. |
| `CustomNetworkImage` | Cached network image with placeholder/fallback. |
| `showImageViewer(context, imageUrl:, heroTag:)` | Full-screen image: pinch and double-tap to zoom, drag down to close. In `features/utils/`. |
| `SvgIcon` | SVG asset with optional tint. |
| `AppTabBar` | Docked bottom tab bar (icon over label) used by `AppShell`. |
| `AppSearchField`, `AppSearchTrigger` | Search input and tappable search bar. |
| `showOptionSheet`, `showDateSheet`, `AppSheetHeader`, `sheetBottomInset` | Bottom sheets. |
| `showConfirmationPopup` | Confirm dialog, `destructive` styling. |
| `alertDialog` | Toast (error by default, `isError: false` for success). |
| `FadeSlideIn` | Staggered entrance animation. |

---

## 13. Helpers (`lib/core/helpers/`)

| Helper | Use |
| --- | --- |
| `AppHelpers.goNamed / goNamedReplacement / goReplace` | Navigation (§5). |
| `AppHelpers.createCustomTransitionRouteExtra`, `fadePage` | Route registration. |
| `AppHelpers.handleApiRequest` | Wrap every API call. |
| `AppHelpers.fetchAllPages` | Read every page of a paginated endpoint. |
| `AppHelpers.handleError` | Show an error toast; returns the message shown. |
| `AppHelpers().dioConfig()` | The only way to build a Dio instance. |
| `AppHelpers().writeData / getData / deleteData / deleteAll` | Secure storage. Keys live in `AppConstants`. |
| `AppHelpers().saveTokens / clearTokens / bearerToken / isLoggedIn / freshToken` | Session. |
| `AppHelpers.openLink / openExternal / openExternalOrAlert / copyToClipboard` | Links and clipboard. |
| `AppHelpers.pickImage` | Camera/library picker with permission-denied handling. |
| `AppHelpers.changeMobileNavColor` | System nav bar colour. |
| `AppHelpers.getRandomImage` | Placeholder images in mock data. |
| `Validators.*` | Form validation messages. |
| `AppFormat.*` | Money, numbers, dates, relative time, greeting. |

Formatting and validation never live in widgets. Add to `AppFormat` / `Validators`.

---

## 14. Testing

- Test pure logic and the API edge: DTO JSON → domain mapping (including missing fields and unknown enum values), request bodies, `Paged`, validators, any calculation in `models/`.
- Test files mirror `lib/`: `test/features/articles/article_api_test.dart`.
- Test names are plain sentences about behaviour: `'fills in missing fields and unknown categories'`.
- Services take an optional `RestClient` so they can be tested with a fake.
- Run `flutter test` before every PR.

---

## 15. Adding a feature: checklist

1. Add endpoint paths to `AppConstants` under a `// Feature` comment.
2. `models/<thing>.dart`: domain models, enums (`label`, `fromServer`), drafts.
3. `models/<feature>_api.dart`: freezed DTOs, request bodies, `to<Domain>()` and `toRequest()` mappers.
4. `service/remote/rest_client.dart`: retrofit `RestClient` returning `ApiResponse`/`PaginatedResponse`.
5. `service/mock/<feature>_mock_data.dart`: realistic mock data with `latency()`.
6. `service/<feature>_service.dart`: `handleApiRequest`, mock branch, map to domain.
7. `providers/<feature>_provider.dart`: service provider (keepAlive), data providers (`retry: noRetry`, watch `currentUserIdProvider`), mutation notifiers.
8. `dart run build_runner build`.
9. Screens with `routeName` + `showX(context)` helpers; register in `AppRouter`.
10. Loading skeleton data in `presentation/widgets/<feature>_skeletons.dart`; error and empty states.
11. Tests for the DTO mapping and any logic.
12. `dart format lib test && flutter analyze && flutter test`.

---

## 16. Git and PRs

- Branch from `main`: `feat/<short-name>`, `fix/<short-name>`, `refactor/<short-name>`.
- Conventional commits, imperative, lower-case type: `feat: add article detail screen`, `fix(auth): keep session on refresh timeout`, `refactor(places): drop unused place kinds`.
- Commit generated files with the source change that produced them.
- Never commit secrets, `.env` files, keystores or service account files. Pass environment values with `--dart-define`.
- A PR description says what changed and how it was checked (screens tried, mock and real API).

---

## 17. Don't

- Don't call `Navigator.push`/`MaterialPageRoute` to open screens.
- Don't create `Dio()` or a `RestClient` outside a service (only `AppHelpers` builds Dio).
- Don't hardcode URLs, colours, font sizes, spacing, radii or durations.
- Don't show a bare spinner for loading screens or sections.
- Don't leave an empty list as a blank screen.
- Don't use `ref.read(provider.future)` to get fresh data.
- Don't keepAlive providers by default.
- Don't send unvalidated input.
- Don't use the UI to parse JSON or map DTOs.
- Don't write comments that restate the code.
- Don't use `print`, `setState`-driven screens, or new state-management packages.
- Don't add a package without wrapping it in `core/`.
