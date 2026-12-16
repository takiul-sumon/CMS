import 'dart:convert';
import 'dart:io';

import 'package:cms/app.dart';
import 'package:cms/core/di/app_providers.dart';
import 'package:cms/features/notices/domain/entities/notice_debug_settings.dart';
import 'package:cms/features/notices/presentation/widgets/notices_empty_view.dart';
import 'package:cms/features/notices/presentation/widgets/notices_error_view.dart';
import 'package:cms/features/notices/presentation/widgets/notices_skeleton_list.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FileAssetLoader extends AssetLoader {
  const _FileAssetLoader(this.translations);

  final Map<String, Map<String, dynamic>> translations;

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    return translations[locale.languageCode];
  }
}

void main() {
  late String seedJson;
  late _FileAssetLoader assetLoader;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues(<String, Object>{});
    EasyLocalization.logger.enableBuildModes = const [];
    await EasyLocalization.ensureInitialized();
    seedJson = File('assets/data/notices.json').readAsStringSync();
    assetLoader = _FileAssetLoader({
      'en': jsonDecode(
        File('assets/translations/en.json').readAsStringSync(),
      ) as Map<String, dynamic>,
      'bn': jsonDecode(
        File('assets/translations/bn.json').readAsStringSync(),
      ) as Map<String, dynamic>,
    });
  });

  Future<void> pumpNoticeApp(
    WidgetTester tester, {
    NoticeDebugSettings debugSettings = const NoticeDebugSettings(
      fetchDelayMs: 0,
    ),
    bool settle = true,
  }) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('bn')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        startLocale: const Locale('en'),
        saveLocale: false,
        assetLoader: assetLoader,
        child: ProviderScope(
          overrides: buildAppOverrides(
            prefs,
            assetLoader: () async => seedJson,
            initialDebugSettings: debugSettings,
          ),
          child: const NoticeApp(),
        ),
      ),
    );
    if (settle) {
      await tester.pumpAndSettle();
    }
  }

  testWidgets('displays loading skeletons for 5-second mock delay', (
    tester,
  ) async {
    await pumpNoticeApp(
      tester,
      debugSettings: const NoticeDebugSettings(fetchDelayMs: 5000),
      settle: false,
    );

    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    expect(find.byType(NoticesSkeletonList), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.byType(NoticesSkeletonList), findsNothing);
    expect(find.text('Class rescheduled'), findsOneWidget);
  });

  testWidgets('tapping unread notice expands in place and decrements badge', (
    tester,
  ) async {
    await pumpNoticeApp(tester);

    expect(find.text('6 unread'), findsOneWidget);
    expect(
      find.text("Tomorrow's Math class moves from 4 PM to 5 PM."),
      findsNothing,
    );

    await tester.tap(find.text('Class rescheduled'));
    await tester.pumpAndSettle();

    expect(
      find.text("Tomorrow's Math class moves from 4 PM to 5 PM."),
      findsOneWidget,
    );
    expect(find.text('5 unread'), findsOneWidget);
  });

  testWidgets('save failure rolls back kindly and offers RETRY snackbar', (
    tester,
  ) async {
    await pumpNoticeApp(
      tester,
      debugSettings: const NoticeDebugSettings(
        fetchDelayMs: 0,
        failNextSaveOnce: true,
      ),
    );

    await tester.tap(find.text('Class rescheduled'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't mark as read"), findsOneWidget);
    expect(find.text('RETRY'), findsOneWidget);
    expect(find.text('6 unread'), findsOneWidget);

    await tester.tap(find.text('RETRY'));
    await tester.pumpAndSettle();
    expect(find.text('5 unread'), findsOneWidget);
  });

  testWidgets('shows empty state when response is empty', (tester) async {
    await pumpNoticeApp(
      tester,
      debugSettings: const NoticeDebugSettings(
        fetchDelayMs: 0,
        simulateEmptyResponse: true,
      ),
    );
    expect(find.byType(NoticesEmptyView), findsOneWidget);
    expect(find.text('No notices yet'), findsOneWidget);
  });

  testWidgets('shows error state and recovers on Retry', (tester) async {
    await pumpNoticeApp(
      tester,
      debugSettings: const NoticeDebugSettings(
        fetchDelayMs: 0,
        failNextLoadOnce: true,
      ),
    );
    expect(find.byType(NoticesErrorView), findsOneWidget);
    expect(find.text("Couldn't load notices"), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Class rescheduled'), findsOneWidget);
  });

  testWidgets('unread filter shows caught-up view after mark all read', (
    tester,
  ) async {
    await pumpNoticeApp(tester);

    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Unread'));
    await tester.pumpAndSettle();

    expect(find.text("You're all caught up"), findsOneWidget);
  });

  testWidgets('swipe toggles read state with UNDO snackbar', (tester) async {
    await pumpNoticeApp(tester);

    expect(find.text('6 unread'), findsOneWidget);

    await tester.drag(find.text('Class rescheduled'), const Offset(500, 0));
    await tester.pumpAndSettle();

    expect(find.text('Marked as read'), findsOneWidget);
    expect(find.text('UNDO'), findsOneWidget);
    expect(find.text('5 unread'), findsOneWidget);

    await tester.tap(find.text('UNDO'));
    await tester.pumpAndSettle();
    expect(find.text('6 unread'), findsOneWidget);
  });

  testWidgets('switches between English and Bangla and toggles theme', (
    tester,
  ) async {
    await pumpNoticeApp(tester);

    expect(find.text('Notices'), findsOneWidget);
    expect(
      Theme.of(tester.element(find.byType(Scaffold))).brightness,
      Brightness.light,
    );

    await tester.tap(find.text('বাং'));
    await tester.pumpAndSettle();

    expect(find.text('বিজ্ঞপ্তি'), findsOneWidget);
    expect(find.text('ক্লাসের সময় পরিবর্তন'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.dark_mode_outlined));
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.byType(Scaffold))).brightness,
      Brightness.dark,
    );
  });
}
