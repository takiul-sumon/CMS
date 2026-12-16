import 'dart:async';

import 'package:cms/features/notices/domain/entities/notice.dart';
import 'package:cms/features/notices/domain/entities/notice_category.dart';
import 'package:cms/features/notices/domain/entities/notice_debug_settings.dart';
import 'package:cms/features/notices/domain/entities/notice_filter.dart';
import 'package:cms/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:cms/features/notices/presentation/providers/notices_feedback.dart';
import 'package:cms/features/notices/presentation/providers/notices_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_notifier.g.dart';

Duration? _noRetry(int retryCount, Object error) => null;

/// Manages notice fetching, filtering, in-place expansion, and optimistic read/rollback.
@Riverpod(retry: _noRetry)
class NoticesNotifier extends _$NoticesNotifier {
  @override
  FutureOr<NoticesViewState> build() async {
    final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
    return NoticesViewState(notices: notices);
  }

  /// Pull-to-refresh reload preserving active filters when successful.
  Future<void> refresh() async {
    final previous = switch (state) {
      AsyncData(:final value) => value,
      _ => null,
    };
    if (previous == null) {
      state = const AsyncLoading();
    }

    try {
      final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
      if (!ref.mounted) return;
      state = AsyncData(
        previous == null
            ? NoticesViewState(notices: notices)
            : previous.copyWith(
                notices: notices,
                inFlightIds: const <String>{},
                isMarkingAllRead: false,
              ),
      );
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = AsyncError(error, stackTrace);
    }
  }

  /// Forces a full loading state (showing skeletons) before fetching again.
  Future<void> reloadWithSkeleton() async {
    final previous = switch (state) {
      AsyncData(:final value) => value,
      _ => null,
    };
    state = const AsyncLoading();
    try {
      final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
      if (!ref.mounted) return;
      state = AsyncData(
        NoticesViewState(
          notices: notices,
          readFilter: previous?.readFilter ?? NoticeReadFilter.all,
          selectedCategory: previous?.selectedCategory,
        ),
      );
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = AsyncError(error, stackTrace);
    }
  }

  void selectAllFilter() {
    final current = _currentData;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        readFilter: NoticeReadFilter.all,
        selectedCategory: null,
      ),
    );
  }

  void selectUnreadFilter() {
    final current = _currentData;
    if (current == null) return;
    final expanded = current.expandedNoticeId;
    final expandedIsRead =
        expanded != null &&
        current.notices.any((n) => n.id == expanded && n.isRead);
    state = AsyncData(
      current.copyWith(
        readFilter: NoticeReadFilter.unread,
        expandedNoticeId: expandedIsRead ? null : expanded,
      ),
    );
  }

  void toggleCategory(NoticeCategory category) {
    final current = _currentData;
    if (current == null) return;
    final nextCategory = current.selectedCategory == category ? null : category;
    state = AsyncData(current.copyWith(selectedCategory: nextCategory));
  }

  void clearCategoryFilter() {
    final current = _currentData;
    if (current == null) return;
    state = AsyncData(current.copyWith(selectedCategory: null));
  }

  /// Expands or collapses a notice in place and optimistically marks unread notices read.
  Future<void> toggleNotice(Notice notice) async {
    final current = _currentData;
    if (current == null) return;

    if (current.expandedNoticeId == notice.id) {
      state = AsyncData(current.copyWith(expandedNoticeId: null));
      return;
    }

    state = AsyncData(current.copyWith(expandedNoticeId: notice.id));
    if (!notice.isRead) {
      await markAsRead(notice.id);
    }
  }

  /// Optimistically marks a single notice as read, rolling back on failure.
  Future<void> markAsRead(String id, {bool fromSwipe = false}) async {
    final current = _currentData;
    if (current == null) return;

    // Double-tap / concurrent-save protection.
    if (current.isMarkingAllRead || current.inFlightIds.contains(id)) {
      return;
    }

    final index = current.notices.indexWhere((n) => n.id == id);
    if (index == -1 || current.notices[index].isRead) {
      return;
    }

    final updatedNotices = _withNoticeReadState(current.notices, id, true);
    state = AsyncData(
      current.copyWith(
        notices: updatedNotices,
        inFlightIds: {...current.inFlightIds, id},
      ),
    );

    try {
      await ref.read(noticeRepositoryProvider).markAsRead(id);
      if (!ref.mounted) return;
      final latest = _currentData;
      if (latest == null) return;
      state = AsyncData(
        latest.copyWith(inFlightIds: {...latest.inFlightIds}..remove(id)),
      );
      if (fromSwipe) {
        ref
            .read(noticeFeedbackProvider.notifier)
            .emit(SwipeMarkedReadFeedback(id));
      }
    } catch (_) {
      if (!ref.mounted) return;
      final latest = _currentData;
      if (latest == null) return;
      final rolledBack = _withNoticeReadState(latest.notices, id, false);
      state = AsyncData(
        latest.copyWith(
          notices: rolledBack,
          expandedNoticeId: latest.expandedNoticeId == id
              ? null
              : latest.expandedNoticeId,
          inFlightIds: {...latest.inFlightIds}..remove(id),
        ),
      );
      ref
          .read(noticeFeedbackProvider.notifier)
          .emit(MarkReadFailedFeedback(id));
    }
  }

  /// Optimistically marks a single notice as unread (bonus swipe / undo), rolling back on failure.
  Future<void> markAsUnread(String id, {bool fromSwipe = false}) async {
    final current = _currentData;
    if (current == null) return;

    if (current.isMarkingAllRead || current.inFlightIds.contains(id)) {
      return;
    }

    final index = current.notices.indexWhere((n) => n.id == id);
    if (index == -1 || !current.notices[index].isRead) {
      return;
    }

    final updatedNotices = _withNoticeReadState(current.notices, id, false);
    state = AsyncData(
      current.copyWith(
        notices: updatedNotices,
        inFlightIds: {...current.inFlightIds, id},
      ),
    );

    try {
      await ref.read(noticeRepositoryProvider).markAsUnread(id);
      if (!ref.mounted) return;
      final latest = _currentData;
      if (latest == null) return;
      state = AsyncData(
        latest.copyWith(inFlightIds: {...latest.inFlightIds}..remove(id)),
      );
      if (fromSwipe) {
        ref
            .read(noticeFeedbackProvider.notifier)
            .emit(SwipeMarkedUnreadFeedback(id));
      }
    } catch (_) {
      if (!ref.mounted) return;
      final latest = _currentData;
      if (latest == null) return;
      final rolledBack = _withNoticeReadState(latest.notices, id, true);
      state = AsyncData(
        latest.copyWith(
          notices: rolledBack,
          inFlightIds: {...latest.inFlightIds}..remove(id),
        ),
      );
      ref
          .read(noticeFeedbackProvider.notifier)
          .emit(MarkUnreadFailedFeedback(id));
    }
  }

  /// Optimistically marks all notices as read and rolls back all prior flags on error.
  Future<void> markAllAsRead() async {
    final current = _currentData;
    if (current == null) return;

    // Guard against double taps and redundant calls when nothing is unread.
    if (current.isMarkingAllRead || current.unreadCount == 0) {
      return;
    }

    final previousNotices = current.notices;
    final allRead = [
      for (final notice in previousNotices) notice.copyWith(isRead: true),
    ];

    state = AsyncData(
      current.copyWith(notices: allRead, isMarkingAllRead: true),
    );

    try {
      await ref.read(noticeRepositoryProvider).markAllAsRead();
      if (!ref.mounted) return;
      final latest = _currentData;
      if (latest == null) return;
      state = AsyncData(latest.copyWith(isMarkingAllRead: false));
    } catch (_) {
      if (!ref.mounted) return;
      final latest = _currentData;
      if (latest == null) return;
      state = AsyncData(
        latest.copyWith(notices: previousNotices, isMarkingAllRead: false),
      );
      ref
          .read(noticeFeedbackProvider.notifier)
          .emit(const MarkAllReadFailedFeedback());
    }
  }

  /// Clears locally persisted read state and reloads fresh seed notices.
  Future<void> resetReadState() async {
    await ref.read(noticeRepositoryProvider).resetReadState();
    if (!ref.mounted) return;
    await reloadWithSkeleton();
  }

  NoticesViewState? get _currentData => switch (state) {
    AsyncData(:final value) => value,
    _ => null,
  };

  List<Notice> _withNoticeReadState(List<Notice> list, String id, bool isRead) {
    return [
      for (final item in list)
        if (item.id == id) item.copyWith(isRead: isRead) else item,
    ];
  }
}

/// Reactive mirror of the mock API debug switches for the debug bottom sheet.
@riverpod
class NoticeDebugSettingsNotifier extends _$NoticeDebugSettingsNotifier {
  StreamSubscription<NoticeDebugSettings>? _subscription;

  @override
  NoticeDebugSettings build() {
    final controller = ref.watch(noticeDebugControllerProvider);
    _subscription?.cancel();
    _subscription = controller.settingsStream.listen((updated) {
      state = updated;
    });
    ref.onDispose(() => _subscription?.cancel());
    return controller.currentSettings;
  }

  void setFetchDelayMs(int delayMs) {
    ref
        .read(noticeDebugControllerProvider)
        .updateSettings(state.copyWith(fetchDelayMs: delayMs));
  }

  void setFailNextLoadOnce(bool value) {
    ref
        .read(noticeDebugControllerProvider)
        .updateSettings(state.copyWith(failNextLoadOnce: value));
  }

  void setFailNextSaveOnce(bool value) {
    ref
        .read(noticeDebugControllerProvider)
        .updateSettings(state.copyWith(failNextSaveOnce: value));
  }

  void setSimulateEmptyResponse(bool value) {
    ref
        .read(noticeDebugControllerProvider)
        .updateSettings(state.copyWith(simulateEmptyResponse: value));
  }
}
