import 'dart:convert';
import 'dart:io';

import 'package:cms/app.dart';
import 'package:cms/core/di/app_providers.dart';
import 'package:cms/features/notices/domain/entities/notice_debug_settings.dart';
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
  testWidgets('NoticeApp renders Notices screen smoke test', (tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    EasyLocalization.logger.enableBuildModes = const [];
    await EasyLocalization.ensureInitialized();
    final prefs = await SharedPreferences.getInstance();
    final seedJson = File('assets/data/notices.json').readAsStringSync();
    final assetLoader = _FileAssetLoader({
      'en': jsonDecode(
        File('assets/translations/en.json').readAsStringSync(),
      ) as Map<String, dynamic>,
      'bn': jsonDecode(
        File('assets/translations/bn.json').readAsStringSync(),
      ) as Map<String, dynamic>,
    });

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
            initialDebugSettings: const NoticeDebugSettings(fetchDelayMs: 0),
          ),
          child: const NoticeApp(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Notices'), findsOneWidget);
    expect(find.text('Mark all read'), findsOneWidget);
  });
}
