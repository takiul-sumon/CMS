# Notice 101 (`cms`)

A calm, scannable, single-screen Flutter notice board built to the **Notice 101** specification (`Assessment Brief.pdf`), supporting both mobile and web targets with full English (`en`) and Bangla (`bn`) localization, light/dark themes, optimistic updates with deterministic rollback, and local persistence.

## Features Implemented

### Core Requirements
- **Single-Screen Notice Board (`NoticesScreen`)**: Displays bilingual notices fetched through a repository backed by `Dio` and an in-memory + locally persisted `NoticeMockAdapter`.
- **Unmistakable Unread vs. Read Hierarchy**: Unread items stand out without relying on color alone (leading dot indicator, elevated bright card surface, tinted category icon box, bold title, and an explicit `"New"` / `"নতুন"` pill badge), while read items visually recede.
- **In-Place Expansion**: Tapping a notice expands it smoothly in place to reveal the full message body (and optional attachment chip) without navigating to a separate detail screen.
- **Optimistic Mark-as-Read & Rollback**:
  - Opening an unread notice marks it read immediately and decrements the unread count badge at once.
  - **Mark all read** marks all notices read optimistically.
  - Double-tap / concurrent-save protection prevents duplicate in-flight API calls.
  - Failed saves roll back to the previous read state cleanly and show a localized floating snackbar with a **Retry** action (no raw error strings).
- **Persistence Across Restarts**: Read flags stay in memory inside `NoticeMockAdapter` (so subsequent `GET` requests reflect the latest state) and are saved in `SharedPreferences` (`NoticeLocalStorage`) to survive full app restarts.
- **All Required List States**:
  - **Loading**: Pulsing skeleton placeholders (`NoticesSkeletonList`) visible during the default 5-second mock fetch delay.
  - **Empty**: Friendly `"No notices yet"` view when the notice list is empty, and `"You're all caught up"` when the `Unread` filter has no unread items.
  - **Error**: Friendly `"Couldn't load notices"` view with a **Retry** button.
  - **Pull-to-Refresh**: `RefreshIndicator` across loaded and empty states.
- **Deterministic Debug Controls (`NoticeDebugSheet`)**: Toggle between `5s (Spec)` and `0.5s (Fast)` fetch delay, arm `Fail next load once`, arm `Fail next save once`, `Simulate empty response`, `Reload notices`, or `Reset read state`.

### Bonus Features
- **Category Filter Chips**: Filter by `Exams`, `Classes`, and `General` in addition to `All` and `Unread`.
- **Swipe to Toggle Read/Unread with Undo**: Swipe any notice horizontally to mark read or unread optimistically, with a localized **Undo** snackbar.
- **Attachment Link Chips**: Notices with an `attachment_url` render an interactive attachment chip (`url_launcher`) inside the expanded body.
- **Bilingual EN / BN Switcher & Light / Dark Theme**: Powered by `easy_localization` (`assets/translations/en.json`, `assets/translations/bn.json`) and Material 3 `ThemeData` tokens (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`).

## Architecture & Folder Structure

The project follows clean feature-first layering where **presentation never imports `data/`**:

```text
lib/
├── app.dart
├── main.dart
├── core/
│   ├── di/
│   │   └── app_providers.dart          # Composition root wiring domain providers to data
│   ├── router/
│   │   └── app_router.dart             # Single-route GoRouter configuration
│   └── theme/
│       ├── app_theme.dart              # Light & dark Material 3 ThemeData
│       ├── app_theme_extensions.dart   # AppSpacing, AppRadii, NoticePalette tokens
│       └── theme_mode_provider.dart    # Persisted light/dark mode Riverpod notifier
└── features/
    └── notices/
        ├── data/
        │   ├── datasources/
        │   │   ├── notice_local_storage.dart
        │   │   └── notice_mock_adapter.dart
        │   ├── dtos/
        │   │   └── notice_dto.dart
        │   └── repositories/
        │       └── notice_repository_impl.dart
        ├── domain/
        │   ├── entities/
        │   │   ├── notice.dart
        │   │   ├── notice_category.dart
        │   │   ├── notice_debug_settings.dart
        │   │   ├── notice_exception.dart
        │   │   └── notice_filter.dart
        │   ├── providers/
        │   │   └── notice_domain_providers.dart
        │   └── repositories/
        │       └── notice_repository.dart
        └── presentation/
            ├── providers/
            │   ├── notices_feedback.dart
            │   ├── notices_notifier.dart
            │   └── notices_state.dart
            ├── screens/
            │   └── notices_screen.dart
            ├── utils/
            │   └── notice_time_formatter.dart
            └── widgets/
                ├── notice_card.dart
                ├── notice_debug_sheet.dart
                ├── notice_filter_bar.dart
                ├── notices_empty_view.dart
                ├── notices_error_view.dart
                ├── notices_header.dart
                └── notices_skeleton_list.dart
```

## How to Run & Verify

```bash
# 1. Install dependencies
flutter pub get

# 2. Generate Freezed, JSON, and Riverpod code
dart run build_runner build --delete-conflicting-outputs

# 3. Format, analyze, and run tests
dart format lib test
flutter analyze
flutter test

# 4. Run on mobile emulator/device or web
flutter run
flutter run -d chrome
```

### Verifying Every State Manually
1. **5-Second Loading State**: Launch the app — `NoticesSkeletonList` remains visible for the full 5-second initial `GET /notices` delay before the 12 notices appear.
2. **In-Place Expand & Optimistic Read**: Tap an unread notice (e.g., `Class rescheduled`) — it expands in place, removes the `New` badge, fades smoothly to the read style, and decrements the unread counter immediately. Restarting the app preserves the read state.
3. **Save Failure & Rollback**: Open the debug sheet (sliders icon in the header), toggle **Fail next save once**, then tap an unread notice or **Mark all read**. The item rolls back to unread, the badge restores, and a snackbar offers **RETRY** (which succeeds on tap because the failure is one-shot).
4. **Error State & Retry**: Toggle **Fail next load once** in the debug sheet and tap **Reload notices** (or pull to refresh) — `Couldn't load notices` appears with a working **Retry** button.
5. **Empty States**: Toggle **Simulate empty response** and reload to see `No notices yet`. Disable it, tap **Mark all read**, and select **Unread** to see `You're all caught up`.
6. **Localization & Theme**: Use the `বাং`/`EN` pill and sun/moon icon in the header to switch between Bangla and English and Light/Dark modes.

## Key Design Decisions
- **Dependency Inversion via Domain Providers**: `noticeRepositoryProvider` and `noticeDebugControllerProvider` are declared in `domain/providers/` and overridden only at startup in `lib/core/di/app_providers.dart`, keeping `presentation/` completely decoupled from `data/`.
- **Dio `HttpClientAdapter` Mock**: Implementing `NoticeMockAdapter` directly as a `Dio` `HttpClientAdapter` exercises real `Dio` request/response pipelines (`GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/read-all`) with zero external backend or API keys.
- **Keep Expanded Item Visible in Unread Filter**: When viewing `Unread`, tapping a notice marks it read immediately (and updates the badge) while keeping that currently expanded card visible until collapsed or switched, preventing the card from vanishing while the student is reading it.
- **Flutter 3.50 `material_ui` Import**: Uses `package:material_ui/material_ui.dart` directly instead of the deprecated `package:flutter/material.dart` barrel so `flutter analyze` stays clean.

## What Was Cut & What I Would Add With More Time
- **Cut**: Native phone screenshots and a 30-second screen recording (manual device capture pending). Search bar and date-grouped section headers were omitted to preserve the single-screen calm wireframe scope.
- **With More Time**: Add widget golden tests for Light/Dark and EN/BN layouts, local search/sorting, and accessibility contrast audits across all font-scale factors.

## AI Usage Log
- Detailed prompt-by-prompt log: [AI_PROMPTS_LOG.md](AI_PROMPTS_LOG.md).
