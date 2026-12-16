import 'package:cms/features/notices/domain/entities/notice.dart';
import 'package:cms/features/notices/domain/entities/notice_debug_settings.dart';

/// Abstraction for fetching notices and persisting read-state updates.
abstract interface class NoticeRepository {
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});

  Future<void> markAsRead(String id);

  Future<void> markAsUnread(String id);

  Future<int> markAllAsRead();

  Future<void> resetReadState();
}

/// Deterministic mock API debug controller exposed to presentation without leaking data layer.
abstract interface class NoticeDebugController {
  NoticeDebugSettings get currentSettings;

  Stream<NoticeDebugSettings> get settingsStream;

  void updateSettings(NoticeDebugSettings settings);
}
