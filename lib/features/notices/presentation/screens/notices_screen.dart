import 'package:cms/core/theme/app_theme_extensions.dart';
import 'package:cms/core/theme/theme_mode_provider.dart';
import 'package:cms/features/notices/domain/entities/notice_filter.dart';
import 'package:cms/features/notices/presentation/providers/notices_feedback.dart';
import 'package:cms/features/notices/presentation/providers/notices_notifier.dart';
import 'package:cms/features/notices/presentation/providers/notices_state.dart';
import 'package:cms/features/notices/presentation/widgets/notice_card.dart';
import 'package:cms/features/notices/presentation/widgets/notice_debug_sheet.dart';
import 'package:cms/features/notices/presentation/widgets/notice_filter_bar.dart';
import 'package:cms/features/notices/presentation/widgets/notices_empty_view.dart';
import 'package:cms/features/notices/presentation/widgets/notices_error_view.dart';
import 'package:cms/features/notices/presentation/widgets/notices_header.dart';
import 'package:cms/features/notices/presentation/widgets/notices_skeleton_list.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Single-screen Notice 101 board supporting loading skeletons, empty/error states,
/// optimistic mark-read with rollback, filter chips, and localized EN/BN UI.
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final noticesAsync = ref.watch(noticesProvider);
    final debugSettings = ref.watch(noticeDebugSettingsProvider);
    final themeMode = ref.watch(appThemeModeProvider);
    final isDarkMode = themeMode == ThemeMode.dark;

    ref.listen<NoticeFeedbackEvent?>(noticeFeedbackProvider, (previous, next) {
      if (next == null) return;
      _showFeedbackSnackBar(context, ref, next.feedback);
    });

    final loadedState = switch (noticesAsync) {
      AsyncData(:final value) => value,
      _ => null,
    };

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: spacing.maxContentWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                NoticesHeader(
                  unreadCount: loadedState?.unreadCount ?? 0,
                  canMarkAllRead:
                      loadedState != null &&
                      loadedState.unreadCount > 0 &&
                      !loadedState.isMarkingAllRead,
                  isDarkMode: isDarkMode,
                  debugSettings: debugSettings,
                  onMarkAllRead: () {
                    ref.read(noticesProvider.notifier).markAllAsRead();
                  },
                  onToggleLanguage: () {
                    final nextLocale = context.locale.languageCode == 'bn'
                        ? const Locale('en')
                        : const Locale('bn');
                    context.setLocale(nextLocale);
                  },
                  onToggleTheme: () {
                    ref.read(appThemeModeProvider.notifier).toggle();
                  },
                  onOpenDebug: () => NoticeDebugSheet.show(context),
                ),
                if (loadedState != null)
                  NoticeFilterBar(
                    readFilter: loadedState.readFilter,
                    selectedCategory: loadedState.selectedCategory,
                    unreadCount: loadedState.unreadCount,
                    onSelectAll: () {
                      ref.read(noticesProvider.notifier).selectAllFilter();
                    },
                    onSelectUnread: () {
                      ref.read(noticesProvider.notifier).selectUnreadFilter();
                    },
                    onToggleCategory: (category) {
                      ref
                          .read(noticesProvider.notifier)
                          .toggleCategory(category);
                    },
                  ),
                Expanded(
                  child: switch (noticesAsync) {
                    AsyncLoading() => const NoticesSkeletonList(),
                    AsyncError() => NoticesErrorView(
                      onRetry: () {
                        ref.read(noticesProvider.notifier).reloadWithSkeleton();
                      },
                    ),
                    AsyncData(:final value) => _NoticesLoadedBody(
                      viewState: value,
                    ),
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showFeedbackSnackBar(
    BuildContext context,
    WidgetRef ref,
    NoticeFeedback feedback,
  ) {
    final notifier = ref.read(noticesProvider.notifier);

    final (message, actionLabel, onAction) = switch (feedback) {
      MarkReadFailedFeedback(:final noticeId) => (
        'notices.feedback.markReadFailed'.tr(),
        'notices.feedback.retry'.tr(),
        () => notifier.markAsRead(noticeId),
      ),
      MarkUnreadFailedFeedback(:final noticeId) => (
        'notices.feedback.markUnreadFailed'.tr(),
        'notices.feedback.retry'.tr(),
        () => notifier.markAsUnread(noticeId),
      ),
      MarkAllReadFailedFeedback() => (
        'notices.feedback.markAllReadFailed'.tr(),
        'notices.feedback.retry'.tr(),
        notifier.markAllAsRead,
      ),
      SwipeMarkedReadFeedback(:final noticeId) => (
        'notices.feedback.markedRead'.tr(),
        'notices.feedback.undo'.tr(),
        () => notifier.markAsUnread(noticeId),
      ),
      SwipeMarkedUnreadFeedback(:final noticeId) => (
        'notices.feedback.markedUnread'.tr(),
        'notices.feedback.undo'.tr(),
        () => notifier.markAsRead(noticeId),
      ),
    };

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 4),
          action: SnackBarAction(label: actionLabel, onPressed: onAction),
        ),
      );
  }
}

class _NoticesLoadedBody extends ConsumerWidget {
  const _NoticesLoadedBody({required this.viewState});

  final NoticesViewState viewState;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final notifier = ref.read(noticesProvider.notifier);
    final items = viewState.filteredNotices;

    return RefreshIndicator(
      onRefresh: notifier.refresh,
      child: items.isEmpty
          ? NoticesEmptyView(
              reason: _emptyReason,
              onShowAll: viewState.selectedCategory != null
                  ? notifier.clearCategoryFilter
                  : null,
            )
          : ListView.separated(
              padding: EdgeInsets.fromLTRB(
                spacing.md,
                spacing.xs,
                spacing.md,
                spacing.xl,
              ),
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: items.length,
              separatorBuilder: (_, _) => SizedBox(height: spacing.sm),
              itemBuilder: (context, index) {
                final notice = items[index];
                final isBusy =
                    viewState.isMarkingAllRead ||
                    viewState.inFlightIds.contains(notice.id);
                return NoticeCard(
                  key: ValueKey<String>(notice.id),
                  notice: notice,
                  isExpanded: viewState.expandedNoticeId == notice.id,
                  isBusy: isBusy,
                  onTap: () => notifier.toggleNotice(notice),
                  onSwipeToggleRead: () {
                    if (notice.isRead) {
                      notifier.markAsUnread(notice.id, fromSwipe: true);
                    } else {
                      notifier.markAsRead(notice.id, fromSwipe: true);
                    }
                  },
                );
              },
            ),
    );
  }

  NoticesEmptyReason get _emptyReason {
    if (viewState.notices.isEmpty) {
      return NoticesEmptyReason.noNotices;
    }
    if (viewState.readFilter == NoticeReadFilter.unread) {
      return NoticesEmptyReason.allCaughtUp;
    }
    return NoticesEmptyReason.categoryEmpty;
  }
}
