import 'dart:convert';
import 'dart:io';

import 'package:cms/core/di/app_providers.dart';
import 'package:cms/features/notices/domain/entities/notice_category.dart';
import 'package:cms/features/notices/domain/entities/notice_debug_settings.dart';
import 'package:cms/features/notices/domain/entities/notice_exception.dart';
import 'package:cms/features/notices/domain/entities/notice_filter.dart';
import 'package:cms/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:cms/features/notices/presentation/providers/notices_feedback.dart';
import 'package:cms/features/notices/presentation/providers/notices_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late String seedJson;

  setUpAll(() {
    seedJson = File('assets/data/notices.json').readAsStringSync();
  });

  Future<ProviderContainer> createContainer({
    Map<String, Object> initialPrefs = const <String, Object>{},
    NoticeDebugSettings debugSettings = const NoticeDebugSettings(
      fetchDelayMs: 0,
    ),
  }) async {
    SharedPreferences.setMockInitialValues(initialPrefs);
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: buildAppOverrides(
        prefs,
        assetLoader: () async => seedJson,
        initialDebugSettings: debugSettings,
      ),
    );
    final subscription = container.listen(noticesProvider, (_, _) {});
    addTearDown(subscription.close);
    addTearDown(container.dispose);
    return container;
  }

  group('Mock API & Repository', () {
    test('loads all 12 bilingual notices and filters unread', () async {
      final container = await createContainer();
      final repo = container.read(noticeRepositoryProvider);

      final allNotices = await repo.fetchNotices();
      final unreadNotices = await repo.fetchNotices(unreadOnly: true);

      expect(allNotices.length, 12);
      expect(unreadNotices.length, 6);
      expect(unreadNotices.every((n) => !n.isRead), isTrue);
    });

    test('read state survives mock restart via SharedPreferences', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final prefs1 = await SharedPreferences.getInstance();
      final firstContainer = ProviderContainer(
        overrides: buildAppOverrides(
          prefs1,
          assetLoader: () async => seedJson,
          initialDebugSettings: const NoticeDebugSettings(fetchDelayMs: 0),
        ),
      );

      final repo1 = firstContainer.read(noticeRepositoryProvider);
      await repo1.markAsRead('n_001');
      firstContainer.dispose();

      // Simulate fresh app restart reading the same SharedPreferences store.
      final prefs2 = await SharedPreferences.getInstance();
      final secondContainer = ProviderContainer(
        overrides: buildAppOverrides(
          prefs2,
          assetLoader: () async => seedJson,
          initialDebugSettings: const NoticeDebugSettings(fetchDelayMs: 0),
        ),
      );
      addTearDown(secondContainer.dispose);

      final repo2 = secondContainer.read(noticeRepositoryProvider);
      final reloaded = await repo2.fetchNotices();
      final n001 = reloaded.firstWhere((n) => n.id == 'n_001');
      expect(n001.isRead, isTrue);
    });
  });

  group('NoticesNotifier optimistic state & rollback', () {
    test('tapping unread notice expands in place and marks read', () async {
      final container = await createContainer();
      final state = await container.read(noticesProvider.future);
      expect(state.unreadCount, 6);

      final target = state.notices.firstWhere((n) => n.id == 'n_001');
      await container.read(noticesProvider.notifier).toggleNotice(target);

      final updated = container.read(noticesProvider).value!;
      expect(updated.expandedNoticeId, 'n_001');
      expect(updated.unreadCount, 5);
      expect(updated.notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
    });

    test('double-tap protection sends only one save while in flight', () async {
      var saveCalls = 0;
      final parsed = jsonDecode(seedJson) as Map<String, dynamic>;
      expect((parsed['notices'] as List<dynamic>).length, 12);

      final container = await createContainer(
        debugSettings: const NoticeDebugSettings(fetchDelayMs: 10),
      );
      final state = await container.read(noticesProvider.future);
      final notifier = container.read(noticesProvider.notifier);

      container.listen(noticesProvider, (_, next) {
        if (next.hasValue && next.value!.inFlightIds.contains('n_001')) {
          saveCalls++;
        }
      });

      final target = state.notices.firstWhere((n) => n.id == 'n_001');
      final f1 = notifier.markAsRead(target.id);
      final f2 = notifier.markAsRead(target.id);
      await Future.wait([f1, f2]);

      expect(saveCalls, 1);
      expect(
        container
            .read(noticesProvider)
            .value!
            .notices
            .firstWhere((n) => n.id == 'n_001')
            .isRead,
        isTrue,
      );
    });

    test(
      'failNextSaveOnce rolls back markAsRead and emits retry feedback',
      () async {
        final container = await createContainer();
        await container.read(noticesProvider.future);

        final events = <NoticeFeedback>[];
        container.listen(noticeFeedbackProvider, (_, next) {
          if (next != null) events.add(next.feedback);
        });

        container
            .read(noticeDebugSettingsProvider.notifier)
            .setFailNextSaveOnce(true);

        final target = container
            .read(noticesProvider)
            .value!
            .notices
            .firstWhere((n) => n.id == 'n_001');
        await container.read(noticesProvider.notifier).toggleNotice(target);

        final afterRollback = container.read(noticesProvider).value!;
        expect(afterRollback.unreadCount, 6);
        expect(afterRollback.expandedNoticeId, isNull);
        expect(
          afterRollback.notices.firstWhere((n) => n.id == 'n_001').isRead,
          isFalse,
        );
        expect(events.single, isA<MarkReadFailedFeedback>());

        // Auto-reset allows immediate retry to succeed.
        expect(
          container.read(noticeDebugSettingsProvider).failNextSaveOnce,
          isFalse,
        );
        await container.read(noticesProvider.notifier).markAsRead('n_001');
        expect(container.read(noticesProvider).value!.unreadCount, 5);
      },
    );

    test('markAllAsRead rolls back every item on simulated failure', () async {
      final container = await createContainer();
      await container.read(noticesProvider.future);

      final events = <NoticeFeedback>[];
      container.listen(noticeFeedbackProvider, (_, next) {
        if (next != null) events.add(next.feedback);
      });

      container
          .read(noticeDebugSettingsProvider.notifier)
          .setFailNextSaveOnce(true);

      await container.read(noticesProvider.notifier).markAllAsRead();

      final rolledBack = container.read(noticesProvider).value!;
      expect(rolledBack.unreadCount, 6);
      expect(events.single, isA<MarkAllReadFailedFeedback>());

      // Retry succeeds.
      await container.read(noticesProvider.notifier).markAllAsRead();
      expect(container.read(noticesProvider).value!.unreadCount, 0);
    });

    test(
      'failNextLoadOnce surfaces NoticeLoadException then recovers',
      () async {
        final container = await createContainer(
          debugSettings: const NoticeDebugSettings(
            fetchDelayMs: 0,
            failNextLoadOnce: true,
          ),
        );

        await expectLater(
          container.read(noticesProvider.future),
          throwsA(isA<NoticeLoadException>()),
        );
        expect(
          container.read(noticeDebugSettingsProvider).failNextLoadOnce,
          isFalse,
        );

        await container.read(noticesProvider.notifier).reloadWithSkeleton();
        expect(container.read(noticesProvider).value!.notices.length, 12);
      },
    );

    test('filters work for Unread and Category chips', () async {
      final container = await createContainer();
      await container.read(noticesProvider.future);
      final notifier = container.read(noticesProvider.notifier);

      notifier.selectUnreadFilter();
      var current = container.read(noticesProvider).value!;
      expect(current.readFilter, NoticeReadFilter.unread);
      expect(current.filteredNotices.length, 6);

      notifier.toggleCategory(NoticeCategory.exams);
      current = container.read(noticesProvider).value!;
      expect(
        current.filteredNotices.every(
          (n) => n.category == NoticeCategory.exams && !n.isRead,
        ),
        isTrue,
      );

      notifier.selectAllFilter();
      current = container.read(noticesProvider).value!;
      expect(current.filteredNotices.length, 12);
    });
  });
}
