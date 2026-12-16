/// Domain-level exceptions so raw network or adapter errors never reach UI.
sealed class NoticeException implements Exception {
  const NoticeException();
}

/// Raised when fetching the notice list fails.
final class NoticeLoadException extends NoticeException {
  const NoticeLoadException();
}

/// Raised when persisting a read-state change fails.
final class NoticeSaveException extends NoticeException {
  const NoticeSaveException();
}
