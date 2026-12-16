import 'package:cms/features/notices/data/datasources/notice_mock_adapter.dart';
import 'package:cms/features/notices/data/dtos/notice_dto.dart';
import 'package:cms/features/notices/domain/entities/notice.dart';
import 'package:cms/features/notices/domain/entities/notice_exception.dart';
import 'package:cms/features/notices/domain/repositories/notice_repository.dart';
import 'package:dio/dio.dart';

/// Dio-backed [NoticeRepository] communicating with [NoticeMockAdapter].
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({required this._dio, required this._mockAdapter});

  final Dio _dio;
  final NoticeMockAdapter _mockAdapter;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly
            ? const <String, dynamic>{'filter': 'unread'}
            : null,
      );
      final data = response.data;
      if (data == null) {
        throw const NoticeLoadException();
      }
      final rawList = data['notices'] as List<dynamic>? ?? const <dynamic>[];
      return rawList
          .cast<Map<String, dynamic>>()
          .map(NoticeDto.fromJson)
          .map((dto) => dto.toDomain())
          .toList();
    } on DioException {
      throw const NoticeLoadException();
    } on FormatException {
      throw const NoticeLoadException();
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$id/read');
    } on DioException {
      throw const NoticeSaveException();
    }
  }

  @override
  Future<void> markAsUnread(String id) async {
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$id/unread');
    } on DioException {
      throw const NoticeSaveException();
    }
  }

  @override
  Future<int> markAllAsRead() async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      return (response.data?['updated'] as num?)?.toInt() ?? 0;
    } on DioException {
      throw const NoticeSaveException();
    }
  }

  @override
  Future<void> resetReadState() => _mockAdapter.resetReadState();
}
