// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_feedback.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeFeedbackNotifier)
final noticeFeedbackProvider = NoticeFeedbackNotifierProvider._();

final class NoticeFeedbackNotifierProvider
    extends $NotifierProvider<NoticeFeedbackNotifier, NoticeFeedbackEvent?> {
  NoticeFeedbackNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeFeedbackProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeFeedbackNotifierHash();

  @$internal
  @override
  NoticeFeedbackNotifier create() => NoticeFeedbackNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeFeedbackEvent? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeFeedbackEvent?>(value),
    );
  }
}

String _$noticeFeedbackNotifierHash() =>
    r'0043218c5dee13d61a260103643c495c82e6d71e';

abstract class _$NoticeFeedbackNotifier
    extends $Notifier<NoticeFeedbackEvent?> {
  NoticeFeedbackEvent? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeFeedbackEvent?, NoticeFeedbackEvent?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeFeedbackEvent?, NoticeFeedbackEvent?>,
              NoticeFeedbackEvent?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
