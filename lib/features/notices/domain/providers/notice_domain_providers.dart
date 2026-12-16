import 'package:cms/features/notices/domain/repositories/notice_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Overridden at app startup with the initialized [SharedPreferences] instance.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden');
});

/// Overridden at app startup with the concrete repository implementation.
final noticeRepositoryProvider = Provider<NoticeRepository>((ref) {
  throw UnimplementedError('noticeRepositoryProvider must be overridden');
});

/// Overridden at app startup with the mock API debug controller.
final noticeDebugControllerProvider = Provider<NoticeDebugController>((ref) {
  throw UnimplementedError('noticeDebugControllerProvider must be overridden');
});
