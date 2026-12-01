# API Dash Architecture Overview

This document provides an overview of the API Dash project architecture for developers and contributors.

## Technology Stack

| Component | Technology |
|-----------|------------|
| **Framework** | Flutter (Dart) |
| **State Management** | Riverpod |
| **Local Storage** | Hive (NoSQL embedded database) |
| **Code Generation (models)** | Freezed, json_serializable, build_runner |
| **Code Generation (API)** | Jinja templates |
| **Monorepo Management** | Melos |
| **Platforms** | macOS, Windows, Linux, iOS, Android, Web |

## Project Structure

```
apidash/
├── lib/                          # Main application code
│   ├── main.dart                 # Entry point
│   ├── app.dart                  # App widget & window lifecycle
│   ├── consts.dart               # Constants, enums, defaults
│   ├── codegen/                  # Code generation for 30+ languages
│   ├── dashbot/                  # AI assistant (Dashbot)
│   ├── importer/                 # Import from cURL, Postman, etc.
│   ├── models/                   # Data models (Freezed)
│   ├── providers/                # Riverpod state management
│   ├── screens/                  # UI screens and pages
│   ├── services/                 # Business logic & persistence
│   ├── utils/                    # Utility functions
│   └── widgets/                  # Reusable UI components
├── packages/                     # Shared packages (monorepo)
│   ├── apidash_core/             # Core business logic
│   ├── apidash_design_system/    # Design tokens & UI components
│   ├── curl_parser/              # cURL command parser
│   ├── postman/                  # Postman collection parser
│   ├── insomnia_collection/      # Insomnia file parser
│   ├── har/                      # HAR file parser
│   ├── genai/                    # AI provider integration
│   ├── json_explorer/            # JSON viewer widget
│   ├── json_field_editor/        # JSON field editor widget
│   ├── better_networking/        # Enhanced HTTP client
│   ├── multi_trigger_autocomplete_plus/  # Autocomplete widget
│   └── seed/                     # Seed/utility package
├── test/                         # Unit & widget tests
├── integration_test/             # Integration tests
└── doc/                          # Documentation
```

## Application Initialization

The app starts in `lib/main.dart` and follows this initialization sequence:

1. **Analytics setup** — Initialize telemetry (Stac).
2. **AI model loading** — Load available AI models via `ModelManager`.
3. **Settings loading** — Read user preferences from `SharedPreferences`.
4. **Hive initialization** — Open persistent storage boxes for requests, environments, history, and Dashbot data.
5. **Window configuration** — Restore window size and position on desktop platforms.
6. **Provider injection** — Wrap the app in Riverpod `ProviderScope` with initial settings.
7. **Run app** — Launch `DashApp`.

## Widget Hierarchy

The active `lib/main.dart` root starts directly on `WorkSpace` inside the token-themed `MaterialApp`. The former `lib/features/home` landing page is removed; legacy dashboard landing widgets live under `lib/screens/home_page/widgets/`.

The workspace `Docs` tab embeds `CMdWriter` in compact mode; request name, method, and URL seed the top-aligned editor, editor and preview panes have no section headers, preview mode is borderless, and there is no persistence callback yet. The reusable components live in `lib/core/components/md_writer/`: `CMdWriterToolbar` shows Carbon formatting buttons only in editor view plus one pencil/eye view toggle at the right end of the same row, `CMdWriter` always starts in preview view and owns the current view mode, the source editor uses token colors and `Spacing`, and `CMdWriterPreview` renders Markdown with `flutter_markdown_plus`. The standalone target `lib/md_writer_main.dart` uses the same `AppThemeScope`/`AppTheme.themeDataFor` theme path and renders `CMdWriterPage`.

The hierarchy below describes the legacy `DashApp` shell in `lib/app.dart`:

```
DashApp (ConsumerWidget)
  └── MaterialApp
      └── App (ConsumerStatefulWidget — manages window lifecycle)
          └── Dashboard (Desktop) or MobileDashboard (Mobile)
              ├── Navigation Rail (left sidebar)
              │   ├── Requests tab     → HomePage
              │   ├── Variables tab    → EnvironmentPage
              │   ├── History tab      → HistoryPage
              │   └── Logs tab         → TerminalPage
              └── Content Area
                  └── HomePage
                      └── DashboardSplitView (resizable)
                          ├── CollectionPane (request list)
                          └── RequestEditorPane (request editor + response)
```

## State Management (Riverpod)

All application state is managed through Riverpod providers. Providers are organized by domain:

### Provider Files

| File | Purpose |
|------|---------|
| `collection_providers.dart` | Request collection CRUD, selection, ordering |
| `ui_providers.dart` | UI state (navigation, edit mode, search, visibility) |
| `settings_providers.dart` | Theme, window, codegen language, SSL, workspace |
| `environment_providers.dart` | Environment variables and active environment |
| `history_providers.dart` | Request history management |
| `ai_providers.dart` | AI/Dashbot integration |
| `terminal_providers.dart` | Debug console and network logs |

### Key Providers

```dart
// Currently selected request
final selectedIdStateProvider = StateProvider<String?>((ref) => null);

// Collection of all requests (Map<String, RequestModel>)
final collectionStateNotifierProvider = StateNotifierProvider<CollectionStateNotifier, Map<String, RequestModel>?>(...)

// Request ordering
final requestSequenceProvider = StateProvider<List<String>>((ref) => []);

// App settings (theme, workspace, etc.)
final settingsProvider = StateNotifierProvider<ThemeStateNotifier, SettingsModel>(...)

// Navigation
final navRailIndexStateProvider = StateProvider<int>((ref) => 0);
```

### Data Flow Example

```
User clicks Send →
  collectionStateNotifierProvider sends HTTP request →
    Response stored in RequestModel →
      selectedRequestModelProvider reactively updates →
        Response pane UI rebuilds with new data
```

## Data Models

Models are defined using **Freezed** for immutability and **json_serializable** for JSON conversion.

| Model | File | Purpose |
|-------|------|---------|
| `RequestModel` | `lib/models/request_model.dart` | Full request with URL, headers, body, auth, scripts, and cached response |
| `HistoryRequestModel` | `lib/models/history_request_model.dart` | Snapshot of a sent request for history |
| `HistoryMetaModel` | `lib/models/history_meta_model.dart` | Metadata for history entries (timestamp, status) |
| `SettingsModel` | `lib/models/settings_model.dart` | App preferences (theme, window, defaults) |

The core HTTP request/response models (`HttpRequestModel`, `HttpResponseModel`) are defined in the `apidash_core` package.

## Theming and UI Components

- `lib/core/theme/` is the single source of design tokens. `AppThemeTokens` exposes semantic colors (background, layer, text, border, button, support, field, focus) for each `AppThemeMode`; `lib/core/theme/variables.dart` re-exports the generated token modules.
- The app roots build their `MaterialApp` from the token themes and provide `AppThemeScope`, so tokens and theme switching are available app-wide: `lib/main.dart` (current shell) follows device brightness changes through `WidgetsBindingObserver`, mapping light to White and dark to Gray 100 via `AppThemeMode.fromBrightness`, while `lib/app.dart` (dashboard shell) follows `settingsProvider.isDark`.
- Screens must not wrap themselves in their own `Theme(data: AppTheme...)`; set the mode through the app root/`AppThemeScope` instead.
- Widgets read tokens with `context.tokens` (`lib/core/theme/app_theme.dart`) instead of hardcoded `Color` values. Palette constants are only for surfaces that intentionally do not follow the theme, such as code syntax highlighting.
- Carbon-style components live in `lib/core/components/` (`CButton`, `CTextField`, `CModal`, and related widgets). Their styles resolve colors through `AppThemeTokens`, so the same widget renders correctly in White and Gray 100.
- The `CUiShellHeader` supports an optional Carbon menu (`menuItems`, `menuIcon`) plus a trailing widget slot; `CTypography` (in `lib/core/shared/styles/variables/type.style.dart`) provides the Carbon type scale and is exported with the spacing variables.
- Shared dialogs use `showCModal` with `CModalAction`; new app chrome should prefer core components over raw Material equivalents when an equivalent exists.
- Draggable panel dividers use `CResizeHandle` (`lib/core/components/resize_handle/`); the visible line is 1px and the grabbable hit area is 12px. The shell navigation panel and `WorkspacePanelLayout` use int flex parts of 100 in local `ValueNotifier`s: drag deltas convert to parts and the content/workbench pane absorbs the remaining parts. Workspace side panels derive a minimum part count from `Breakpoint.asideLeftMinWidth` so narrow windows keep a readable tree. The workspace handles keep their existing keys; drag updates notify only the layout so the workbench request UI is not rebuilt per frame. `WorkSpaceResponseViewer` is a bottom-anchored `Stack` overlay in `_buildWorkbench`; it starts hidden at zero height, has no shadow, and the config pane keeps full height, so toggling the response overlay does not resize the main workbench.
- The workspace bottom status bar toggles a right-docked `WorkSpaceAiShell` beside the workbench rather than opening the floating Dashbot overlay. Its width is held in `WorkSpace` state, clamped by a horizontal `CResizeHandle`, and its maximize state hides the collections and workbench panes. The shell is currently a static Zed-style layout preview built from Carbon toolbar/composer components; it does not run AI actions or initialize Hive-backed providers from the new app root.
- `WorkSpaceCollectionsPanel` (`lib/features/workspace/widgets/work_space_collections_panel.dart`) owns filter, star, and view-selection state. Its header, menu definitions, row actions, method tag, and collection/services trees are split into focused widgets under `lib/features/workspace/widgets/work_space_collections/`.
- The workspace auth tab opens `CMenu` for type selection. Auth-specific forms are split into focused part files under `lib/features/workspace/widgets/work_space_collection_config_tab/auth_tab/`; `auth_tab/auth_tab.dart` owns shared state and dispatch. The menu groups standard types, vendor types, and none with `CMenuDivider`s only; it does not render "Standard Types" or "Specific/Vendor Types" section labels. Selecting `No Auth` shows a centered right-side `No Auth` heading and the explanatory "This request does not use any authorization." copy. Selecting `Basic Auth` shows a left-aligned form with `Username` and `Password` labels beside their `CTextField`s in horizontal rows; values live on `WorkspaceRequest.basicUsername` and `WorkspaceRequest.basicPassword` and are edited through `WorkSpaceConfigTabs` callbacks; labels and fields use a flex layout (1:3) instead of fixed widths. Selecting `Bearer Token` moves the single `Token` field to the same right-side form with matching label-row layout and width cap. Selecting `API Key` shows `Key` and `Value` fields plus an `Add to` `CMenu` with `Header` and `Query Param` entries; values live on `WorkspaceRequest.apiKeyName`, `apiKeyValue`, and `apiKeyAddTo`. Selecting `Digest Auth` shows `Username` and `Password` fields above a collapsed `CAccordion` titled `Advanced configuration`; expanded content explains the auto-generated defaults and exposes realm, nonce, algorithm, qop, nonce count, client nonce, and opaque fields backed by `WorkspaceRequest.digest*` values. Selecting `Hawk Authentication` shows `Hawk Auth ID`, `Hawk Auth Key`, and an `Algorithm` `CMenu` with `SHA-256` and `SHA-1`, then a collapsed `CAccordion` titled `Advanced configuration` with `user`, `nano`, `ext`, `appdig`, and `Time stamp` fields, plus a left-aligned `Include payload hash` `CCheckbox` after the accordion; values live on `WorkspaceRequest.hawk*`. Selecting `OAuth 2.0` shows a current-token section, a configure-new-token form, an advanced accordion with refresh URL and request tables, and a `Get new access token` button; values live on `WorkspaceRequest.oauth2*`. Selecting `OAuth 1.0` shows a signature method menu, consumer/token fields, an advanced accordion with callback URL, verifier, timestamp, nonce, version, and realm, plus an `Include body hash` checkbox; values live on `WorkspaceRequest.oauth1*`. Selecting `Akamai EdgeGrid` shows access, client token, and client secret fields, plus an advanced accordion with nonce, timestamp, base URL, headers to sign, and max body size; values live on `WorkspaceRequest.akamai*`. Selecting `AWS Signature` shows a source menu, access key, secret key, and an advanced accordion with region, service name, and session token; values live on `WorkspaceRequest.aws*`. Selecting `NTLM Authentication` shows username and password fields, plus an advanced accordion with domain and workstation; values live on `WorkspaceRequest.ntlm*`. Selecting `ASAP (Atlassian)` shows an algorithm menu, issuer, audience, key ID, private key, and an optional accordion with subject, additional claims, and expiry; values live on `WorkspaceRequest.asap*`. Selecting `JWT Bearer` shows an algorithm menu, secret, base64 toggle, payload, and an advanced accordion with request header prefix and JWT headers; values live on `WorkspaceRequest.jwt*`.
- `WorkSpaceUrlBar` opens `CMenu` for the HTTP method list.
- Workspace params and headers tabs use `CDataTable` for editable key/value rows. The field-style trigger keeps its open state and the existing `workspaceMethodColor` token mapping; menu entries have no selection icons. The auth type and API key `Add to` menus use plain `CMenuItem`s without selection icons too.

## Persistent Storage (Hive)

API Dash uses Hive, a lightweight NoSQL database optimized for Flutter.

### Storage Boxes

| Box Name | Type | Content |
|----------|------|---------|
| `apidash-data` | Normal | Request models (full request data) |
| `apidash-environments` | Normal | Environment variable sets |
| `apidash-history-meta` | Normal | History metadata (dates, status codes) |
| `apidash-history-lazy` | Lazy | Full history request data (loaded on demand) |
| `apidash-dashbot-data` | Lazy | Dashbot AI conversation data |

### HiveHandler API

The `HiveHandler` class in `lib/services/hive_services.dart` provides all data access:

```dart
class HiveHandler {
  // Request CRUD
  dynamic getIds();
  void setIds(List<String> ids);
  dynamic getRequestModel(String id);
  void setRequestModel(String id, Map<String, dynamic> data);
  void removeRequestModel(String id);

  // Environment CRUD
  dynamic getEnvironmentIds();
  dynamic getEnvironment(String id);

  // History (lazy-loaded)
  dynamic getHistoryIds();
  dynamic getHistoryMeta(String id);
  dynamic getHistoryRequest(String id);
}
```

### Data Location

- **Desktop:** User-selected workspace folder.
- **Mobile:** App documents directory (managed by OS).
- **Web:** Browser localStorage (via `apidash_core`).

## Code Generation System

The code generation module at `lib/codegen/` converts request configurations into runnable code. See [Adding a New Code Generator](./adding_codegen.md) for instructions on extending this system.

### Architecture

```
Codegen class (lib/codegen/codegen.dart)
  ├── getCode(CodegenLanguage, HttpRequestModel) → String
  └── Switch on language enum → delegate to language-specific class
      ├── PythonRequests (lib/codegen/python/requests.dart)
      ├── DartHttpCodeGen (lib/codegen/dart/http.dart)
      ├── ... (30+ implementations)
      └── Each class uses Jinja templates for code output
```

### Template Pattern

Each language generator uses **Jinja templates** (via `package:jinja`) with conditional blocks:

```dart
final String kTemplateStart = """import requests
{% if hasFormData %}from requests_toolbelt import MultipartEncoder
{% endif %}
url = '{{url}}'
""";
```

## Import System

The import module at `lib/importer/` supports Postman, cURL, Insomnia, and HAR formats. Parsing is delegated to dedicated packages under `packages/`:

```
User selects file → Import dialog →
  Importer.getHttpRequestModelList(format, content) →
    Format-specific parser (curl_parser, postman, insomnia_collection, har) →
      List<HttpRequestModel> →
        Added to collection via CollectionStateNotifier
```

## Packages Overview

The monorepo contains reusable packages managed by Melos:

| Package | Purpose |
|---------|---------|
| `apidash_core` | Core models, HTTP client, utilities shared across the app |
| `apidash_design_system` | Material 3 design tokens, reusable UI components |
| `curl_parser` | Parse cURL commands into request models |
| `postman` | Parse Postman Collection v2.1 files |
| `insomnia_collection` | Parse Insomnia v4 exports |
| `har` | Parse HTTP Archive v1.2 files |
| `genai` | AI provider integration (model management, API calls) |
| `better_networking` | Enhanced HTTP client with interceptors |
| `json_explorer` | Interactive JSON viewer widget |
| `json_field_editor` | JSON field editor widget |
| `multi_trigger_autocomplete_plus` | Multi-trigger autocomplete for env variables |
| `seed` | Seed utilities |

## Desktop vs. Mobile

API Dash adapts its layout based on screen size:

```dart
if (context.isMediumWindow) {
  // Mobile layout — stacked tabs, touch-friendly
} else {
  // Desktop layout — split panes, keyboard shortcuts
}
```

Key differences:
- **Desktop:** Resizable split pane with collection sidebar and editor side-by-side. Drag handles for reordering.
- **Mobile:** Tab-based navigation with full-screen views. Long-press for drag-to-reorder with a delay for scroll disambiguation.

## Key Patterns

### UUID Generation
All requests, environments, and history entries use UUIDs as identifiers:
```dart
final id = getNewUuid(); // From lib/utils/utils.dart
```

### Immutable State Updates
Riverpod state is always replaced, never mutated:
```dart
// Correct: create a new map
state = {...state!, id: updatedModel};

// Incorrect: mutating in place
// state![id] = updatedModel;
```

### Platform Checks
```dart
// From lib/consts.dart
final kIsWindows = !kIsWeb && Platform.isWindows;
final kIsMacOS = !kIsWeb && Platform.isMacOS;
final kIsLinux = !kIsWeb && Platform.isLinux;
final kIsMobile = !kIsWeb && (Platform.isAndroid || Platform.isIOS);
final kIsDesktop = !kIsWeb && (kIsWindows || kIsMacOS || kIsLinux);
```

## Further Reading

- [How to Run API Dash Locally](./setup_run.md)
- [How to Run Tests](./testing.md)
- [Adding a New Code Generator](./adding_codegen.md)
- [Platform-Specific Instructions](./platform_specific_instructions.md)
- [OAuth Authentication Limitations](./oauth_authentication_limitations.md)
