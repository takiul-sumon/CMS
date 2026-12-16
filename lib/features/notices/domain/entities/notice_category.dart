/// Categories supported by Notice 101 notices.
enum NoticeCategory {
  exams('exams', 'notices.category.exams'),
  classes('classes', 'notices.category.classes'),
  general('general', 'notices.category.general');

  const NoticeCategory(this.apiValue, this.translationKey);

  final String apiValue;
  final String translationKey;

  /// Parses an API category string, falling back to [NoticeCategory.general].
  static NoticeCategory fromApiValue(String value) {
    final normalized = value.trim().toLowerCase();
    for (final category in NoticeCategory.values) {
      if (category.apiValue == normalized) {
        return category;
      }
    }
    return NoticeCategory.general;
  }
}
