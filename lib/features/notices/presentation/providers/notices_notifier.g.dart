// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Manages notice fetching, filtering, in-place expansion, and optimistic read/rollback.

@ProviderFor(NoticesNotifier)
final noticesProvider = NoticesNotifierProvider._();

/// Manages notice fetching, filtering, in-place expansion, and optimistic read/rollback.
final class NoticesNotifierProvider
    extends $AsyncNotifierProvider<NoticesNotifier, NoticesViewState> {
  /// Manages notice fetching, filtering, in-place expansion, and optimistic read/rollback.
  NoticesNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noRetry,
        name: r'noticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesNotifierHash();

  @$internal
  @override
  NoticesNotifier create() => NoticesNotifier();
}

String _$noticesNotifierHash() => r'daf0c343485540dd471b25160a299e039903369d';

/// Manages notice fetching, filtering, in-place expansion, and optimistic read/rollback.

abstract class _$NoticesNotifier extends $AsyncNotifier<NoticesViewState> {
  FutureOr<NoticesViewState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<NoticesViewState>, NoticesViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticesViewState>, NoticesViewState>,
              AsyncValue<NoticesViewState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Reactive mirror of the mock API debug switches for the debug bottom sheet.

@ProviderFor(NoticeDebugSettingsNotifier)
final noticeDebugSettingsProvider = NoticeDebugSettingsNotifierProvider._();

/// Reactive mirror of the mock API debug switches for the debug bottom sheet.
final class NoticeDebugSettingsNotifierProvider
    extends
        $NotifierProvider<NoticeDebugSettingsNotifier, NoticeDebugSettings> {
  /// Reactive mirror of the mock API debug switches for the debug bottom sheet.
  NoticeDebugSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeDebugSettingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeDebugSettingsNotifierHash();

  @$internal
  @override
  NoticeDebugSettingsNotifier create() => NoticeDebugSettingsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeDebugSettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeDebugSettings>(value),
    );
  }
}

String _$noticeDebugSettingsNotifierHash() =>
    r'699c8589f548b020fe189521868056b01c7a0ecf';

/// Reactive mirror of the mock API debug switches for the debug bottom sheet.

abstract class _$NoticeDebugSettingsNotifier
    extends $Notifier<NoticeDebugSettings> {
  NoticeDebugSettings build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeDebugSettings, NoticeDebugSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeDebugSettings, NoticeDebugSettings>,
              NoticeDebugSettings,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
