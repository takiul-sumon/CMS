import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:cms/features/notices/data/datasources/notice_local_storage.dart';
import 'package:cms/features/notices/domain/entities/notice_debug_settings.dart';
import 'package:cms/features/notices/domain/repositories/notice_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;

typedef AssetJsonLoader = Future<String> Function();

/// In-memory + locally persisted Dio mock adapter implementing the Notice 101 API contract:
/// - `GET /notices`
/// - `GET /notices?filter=unread`
/// - `POST /notices/{id}/read`
/// - `POST /notices/{id}/unread` (bonus swipe support)
/// - `POST /notices/read-all`
class NoticeMockAdapter implements HttpClientAdapter, NoticeDebugController {
  NoticeMockAdapter({
    required this._localStorage,
    AssetJsonLoader? assetLoader,
    NoticeDebugSettings initialSettings = const NoticeDebugSettings(),
  }) : _assetLoader =
           assetLoader ??
           (() => rootBundle.loadString('assets/data/notices.json')),
       _settings = initialSettings;

  final NoticeLocalStorage _localStorage;
  final AssetJsonLoader _assetLoader;
  final StreamController<NoticeDebugSettings> _settingsController =
      StreamController<NoticeDebugSettings>.broadcast();

  NoticeDebugSettings _settings;
  List<Map<String, dynamic>>? _inMemoryNotices;

  @override
  NoticeDebugSettings get currentSettings => _settings;

  @override
  Stream<NoticeDebugSettings> get settingsStream => _settingsController.stream;

  @override
  void updateSettings(NoticeDebugSettings settings) {
    _settings = settings;
    if (!_settingsController.isClosed) {
      _settingsController.add(settings);
    }
  }

  /// Resets in-memory notices back to seed JSON and clears persisted read flags.
  Future<void> resetReadState() async {
    await _localStorage.clearOverrides();
    _inMemoryNotices = null;
  }

  Future<List<Map<String, dynamic>>> _ensureLoaded() async {
    if (_inMemoryNotices != null) {
      return _inMemoryNotices!;
    }

    final rawJson = await _assetLoader();
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final rawList = (decoded['notices'] as List<dynamic>? ?? const <dynamic>[])
        .cast<Map<String, dynamic>>();

    final overrides = _localStorage.loadReadOverrides();
    _inMemoryNotices = rawList.map((item) {
      final copy = Map<String, dynamic>.from(item);
      final id = copy['id'] as String?;
      if (id != null && overrides.containsKey(id)) {
        copy['is_read'] = overrides[id];
      }
      return copy;
    }).toList();

    return _inMemoryNotices!;
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final method = options.method.toUpperCase();
    final path = options.uri.path;

    if (method == 'GET' && path == '/notices') {
      return _handleGetNotices(options);
    }
    if (method == 'POST' && path == '/notices/read-all') {
      return _handleMarkAllRead();
    }
    if (method == 'POST') {
      final readMatch = RegExp(r'^/notices/([^/]+)/read$').firstMatch(path);
      if (readMatch != null) {
        return _handleSetRead(readMatch.group(1)!, isRead: true);
      }

      final unreadMatch = RegExp(r'^/notices/([^/]+)/unread$').firstMatch(path);
      if (unreadMatch != null) {
        return _handleSetRead(unreadMatch.group(1)!, isRead: false);
      }
    }

    return _jsonResponse(404, <String, dynamic>{'error': 'not_found'});
  }

  Future<ResponseBody> _handleGetNotices(RequestOptions options) async {
    if (_settings.fetchDelayMs > 0) {
      await Future<void>.delayed(
        Duration(milliseconds: _settings.fetchDelayMs),
      );
    }

    if (_settings.failNextLoadOnce) {
      updateSettings(_settings.copyWith(failNextLoadOnce: false));
      return _jsonResponse(503, <String, dynamic>{
        'error': 'simulated_load_failure',
      });
    }

    final serverTime = DateTime.now().toUtc().toIso8601String();
    if (_settings.simulateEmptyResponse) {
      return _jsonResponse(200, <String, dynamic>{
        'server_time': serverTime,
        'notices': <Map<String, dynamic>>[],
      });
    }

    final notices = await _ensureLoaded();
    final unreadOnly = options.uri.queryParameters['filter'] == 'unread';
    final filtered = unreadOnly
        ? notices.where((n) => n['is_read'] == false).toList()
        : notices;

    return _jsonResponse(200, <String, dynamic>{
      'server_time': serverTime,
      'notices': filtered.map((e) => Map<String, dynamic>.from(e)).toList(),
    });
  }

  Future<ResponseBody> _handleSetRead(String id, {required bool isRead}) async {
    final saveDelayMs = _settings.fetchDelayMs == 0 ? 0 : 400;
    if (saveDelayMs > 0) {
      await Future<void>.delayed(Duration(milliseconds: saveDelayMs));
    }

    if (_settings.failNextSaveOnce) {
      updateSettings(_settings.copyWith(failNextSaveOnce: false));
      return _jsonResponse(503, <String, dynamic>{
        'error': 'simulated_save_failure',
      });
    }

    final notices = await _ensureLoaded();
    final index = notices.indexWhere((n) => n['id'] == id);
    if (index == -1) {
      return _jsonResponse(404, <String, dynamic>{'error': 'notice_not_found'});
    }

    notices[index]['is_read'] = isRead;
    await _localStorage.saveReadOverride(id, isRead);

    return _jsonResponse(200, <String, dynamic>{'id': id, 'is_read': isRead});
  }

  Future<ResponseBody> _handleMarkAllRead() async {
    final saveDelayMs = _settings.fetchDelayMs == 0 ? 0 : 400;
    if (saveDelayMs > 0) {
      await Future<void>.delayed(Duration(milliseconds: saveDelayMs));
    }

    if (_settings.failNextSaveOnce) {
      updateSettings(_settings.copyWith(failNextSaveOnce: false));
      return _jsonResponse(503, <String, dynamic>{
        'error': 'simulated_save_failure',
      });
    }

    final notices = await _ensureLoaded();
    var updatedCount = 0;
    final overrides = <String, bool>{};

    for (final notice in notices) {
      final id = notice['id'] as String?;
      if (notice['is_read'] == false) {
        updatedCount++;
      }
      notice['is_read'] = true;
      if (id != null) {
        overrides[id] = true;
      }
    }

    await _localStorage.saveAllReadOverrides(overrides);

    return _jsonResponse(200, <String, dynamic>{'updated': updatedCount});
  }

  ResponseBody _jsonResponse(int statusCode, Map<String, dynamic> body) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {
    if (!_settingsController.isClosed) {
      _settingsController.close();
    }
  }
}
