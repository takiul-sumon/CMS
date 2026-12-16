import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_feedback.g.dart';

/// Feedback actions emitted by notice mutations and displayed as snackbars.
sealed class NoticeFeedback {
  const NoticeFeedback();
}

final class MarkReadFailedFeedback extends NoticeFeedback {
  const MarkReadFailedFeedback(this.noticeId);
  final String noticeId;
}

final class MarkUnreadFailedFeedback extends NoticeFeedback {
  const MarkUnreadFailedFeedback(this.noticeId);
  final String noticeId;
}

final class MarkAllReadFailedFeedback extends NoticeFeedback {
  const MarkAllReadFailedFeedback();
}

final class SwipeMarkedReadFeedback extends NoticeFeedback {
  const SwipeMarkedReadFeedback(this.noticeId);
  final String noticeId;
}

final class SwipeMarkedUnreadFeedback extends NoticeFeedback {
  const SwipeMarkedUnreadFeedback(this.noticeId);
  final String noticeId;
}

/// Event wrapper with monotonic [sequence] so repeated failures always notify listeners.
class NoticeFeedbackEvent {
  const NoticeFeedbackEvent(this.sequence, this.feedback);

  final int sequence;
  final NoticeFeedback feedback;
}

@riverpod
class NoticeFeedbackNotifier extends _$NoticeFeedbackNotifier {
  int _sequence = 0;

  @override
  NoticeFeedbackEvent? build() => null;

  void emit(NoticeFeedback feedback) {
    _sequence++;
    state = NoticeFeedbackEvent(_sequence, feedback);
  }
}
