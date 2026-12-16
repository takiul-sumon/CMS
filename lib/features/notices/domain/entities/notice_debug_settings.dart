import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice_debug_settings.freezed.dart';

/// Deterministic debug switches for testing loading, empty, error, and rollback states.
@freezed
abstract class NoticeDebugSettings with _$NoticeDebugSettings {
  const NoticeDebugSettings._();

  const factory NoticeDebugSettings({
    @Default(5000) int fetchDelayMs,
    @Default(false) bool failNextLoadOnce,
    @Default(false) bool failNextSaveOnce,
    @Default(false) bool simulateEmptyResponse,
  }) = _NoticeDebugSettings;

  bool get hasActiveOverride =>
      failNextLoadOnce || failNextSaveOnce || simulateEmptyResponse;
}
