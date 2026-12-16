import 'package:easy_localization/easy_localization.dart';

/// Formats `HH:mm:ss` timestamps and digits for English and Bangla locales.
abstract final class NoticeTimeFormatter {
  static const _banglaDigits = <String>[
    '০',
    '১',
    '২',
    '৩',
    '৪',
    '৫',
    '৬',
    '৭',
    '৮',
    '৯',
  ];

  static String localizeDigits(String input, String languageCode) {
    if (languageCode != 'bn') return input;
    final buffer = StringBuffer();
    for (final codeUnit in input.codeUnits) {
      if (codeUnit >= 48 && codeUnit <= 57) {
        buffer.write(_banglaDigits[codeUnit - 48]);
      } else {
        buffer.writeCharCode(codeUnit);
      }
    }
    return buffer.toString();
  }

  static String formatPublishedTime(String rawTime, String languageCode) {
    final parts = rawTime.split(':');
    if (parts.length < 2) {
      return localizeDigits(rawTime, languageCode);
    }
    final hour24 = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour24 == null || minute == null) {
      return localizeDigits(rawTime, languageCode);
    }

    final isPm = hour24 >= 12;
    final hour12 = switch (hour24 % 12) {
      0 => 12,
      final h => h,
    };
    final minuteStr = minute.toString().padLeft(2, '0');
    final period = (isPm ? 'notices.time.pm' : 'notices.time.am').tr();
    final formatted = '$hour12:$minuteStr $period';
    return localizeDigits(formatted, languageCode);
  }
}
