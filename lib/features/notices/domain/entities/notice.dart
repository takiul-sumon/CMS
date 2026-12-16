import 'package:cms/features/notices/domain/entities/notice_category.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

/// Immutable domain representation of a bilingual notice board item.
@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? attachmentUrl,
    String? attachmentLabelEn,
    String? attachmentLabelBn,
  }) = _Notice;

  String localizedTitle(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  String localizedBody(String languageCode) =>
      languageCode == 'bn' ? bodyBn : bodyEn;

  String? localizedAttachmentLabel(String languageCode) {
    if (attachmentUrl == null || attachmentUrl!.isEmpty) return null;
    if (languageCode == 'bn') {
      return attachmentLabelBn ?? attachmentLabelEn ?? attachmentUrl;
    }
    return attachmentLabelEn ?? attachmentLabelBn ?? attachmentUrl;
  }
}
