import 'package:cms/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_mode_provider.g.dart';

const _themeModeStorageKey = 'app_theme_mode_v1';

/// Persists and toggles light/dark theme mode across restarts.
@riverpod
class AppThemeModeNotifier extends _$AppThemeModeNotifier {
  @override
  ThemeMode build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final raw = prefs.getString(_themeModeStorageKey);
    return switch (raw) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.light,
    };
  }

  Future<void> toggle() async {
    final next = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    state = next;
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(
      _themeModeStorageKey,
      next == ThemeMode.dark ? 'dark' : 'light',
    );
  }
}
