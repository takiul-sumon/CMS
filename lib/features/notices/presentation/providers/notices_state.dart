import 'package:cms/features/notices/domain/entities/notice.dart';
import 'package:cms/features/notices/domain/entities/notice_category.dart';
import 'package:cms/features/notices/domain/entities/notice_filter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notices_state.freezed.dart';

/// Immutable UI state for the Notices screen.
@freezed
abstract class NoticesViewState with _$NoticesViewState {
  const NoticesViewState._();

  const factory NoticesViewState({
    required List<Notice> notices,
    @Default(NoticeReadFilter.all) NoticeReadFilter readFilter,
    NoticeCategory? selectedCategory,
    String? expandedNoticeId,
    @Default(<String>{}) Set<String> inFlightIds,
    @Default(false) bool isMarkingAllRead,
  }) = _NoticesViewState;

  int get unreadCount => notices.where((notice) => !notice.isRead).length;

  /// Returns notices filtered by active read filter and optional category chip.
  ///
  /// When [readFilter] is [NoticeReadFilter.unread], an item that was just
  /// tapped open remains visible until collapsed so the student can read it.
  List<Notice> get filteredNotices {
    return notices.where((notice) {
      if (selectedCategory != null && notice.category != selectedCategory) {
        return false;
      }
      if (readFilter == NoticeReadFilter.unread) {
        return !notice.isRead || notice.id == expandedNoticeId;
      }
      return true;
    }).toList();
  }
}
