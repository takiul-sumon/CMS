import 'package:cms/features/notices/data/datasources/notice_local_storage.dart';
import 'package:cms/features/notices/data/datasources/notice_mock_adapter.dart';
import 'package:cms/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:cms/features/notices/domain/entities/notice_debug_settings.dart';
import 'package:cms/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:shared_preferences/shared_preferences.dart';

/// Builds root Riverpod overrides wiring domain contracts to the data layer.
List<Override> buildAppOverrides(
  SharedPreferences prefs, {
  AssetJsonLoader? assetLoader,
  NoticeDebugSettings initialDebugSettings = const NoticeDebugSettings(),
}) {
  final localStorage = NoticeLocalStorage(prefs);
  final mockAdapter = NoticeMockAdapter(
    localStorage: localStorage,
    assetLoader: assetLoader,
    initialSettings: initialDebugSettings,
  );

  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://mock.notice101.local',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  )..httpClientAdapter = mockAdapter;

  final repository = NoticeRepositoryImpl(dio: dio, mockAdapter: mockAdapter);

  return [
    sharedPreferencesProvider.overrideWithValue(prefs),
    noticeDebugControllerProvider.overrideWithValue(mockAdapter),
    noticeRepositoryProvider.overrideWithValue(repository),
  ];
}
