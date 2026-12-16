import 'package:cms/core/theme/app_theme_extensions.dart';
import 'package:cms/features/notices/domain/entities/notice.dart';
import 'package:cms/features/notices/domain/entities/notice_category.dart';
import 'package:cms/features/notices/presentation/utils/notice_time_formatter.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// Notice list item that expands in place, emphasizes unread items without relying
/// on color alone, supports swipe-to-toggle read state, and renders optional link chips.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.isBusy,
    required this.onTap,
    required this.onSwipeToggleRead,
  });

  final Notice notice;
  final bool isExpanded;
  final bool isBusy;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggleRead;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radii = context.radii;
    final palette = context.noticePalette;
    final textTheme = Theme.of(context).textTheme;
    final langCode = context.locale.languageCode;
    final isUnread = !notice.isRead;

    final title = notice.localizedTitle(langCode);
    final body = notice.localizedBody(langCode);
    final formattedTime = NoticeTimeFormatter.formatPublishedTime(
      notice.publishedAt,
      langCode,
    );
    final categoryLabel = notice.category.translationKey.tr();
    final attachmentLabel = notice.localizedAttachmentLabel(langCode);

    return Semantics(
      button: true,
      expanded: isExpanded,
      label:
          '$title, ${isUnread ? 'notices.accessibility.unreadNotice'.tr() : 'notices.accessibility.readNotice'.tr()}, ${isExpanded ? 'notices.accessibility.collapseHint'.tr() : 'notices.accessibility.expandHint'.tr()}',
      child: Dismissible(
        key: ValueKey<String>('dismiss_${notice.id}'),
        direction: isBusy ? DismissDirection.none : DismissDirection.horizontal,
        confirmDismiss: (_) async {
          onSwipeToggleRead();
          return false;
        },
        background: _SwipeFeedbackBackground(
          alignment: Alignment.centerLeft,
          isUnread: isUnread,
        ),
        secondaryBackground: _SwipeFeedbackBackground(
          alignment: Alignment.centerRight,
          isUnread: isUnread,
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: isUnread
                ? palette.unreadCardSurface
                : palette.readCardSurface,
            borderRadius: BorderRadius.circular(radii.lg),
            border: Border.all(
              color: isExpanded || isUnread
                  ? palette.unreadCardBorder
                  : palette.readCardBorder,
              width: isUnread ? 1.3 : 1,
            ),
            boxShadow: isUnread
                ? [
                    BoxShadow(
                      color: palette.ink.withValues(alpha: 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(radii.lg),
              child: Padding(
                padding: EdgeInsets.all(spacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _CategoryIconBox(
                          category: notice.category,
                          isUnread: isUnread,
                        ),
                        SizedBox(width: spacing.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (isUnread) ...[
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: spacing.xxs + 2,
                                        right: spacing.xs,
                                      ),
                                      child: Container(
                                        width: 8,
                                        height: 8,
                                        decoration: BoxDecoration(
                                          color: palette.primary,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                  ],
                                  Expanded(
                                    child: Text(
                                      title,
                                      style: textTheme.titleMedium?.copyWith(
                                        fontWeight: isUnread
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                        color: isUnread
                                            ? palette.ink
                                            : palette.inkMuted,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: spacing.xxs),
                              Text(
                                '$formattedTime · $categoryLabel',
                                style: textTheme.bodySmall?.copyWith(
                                  color: palette.inkMuted,
                                  fontWeight: isUnread
                                      ? FontWeight.w500
                                      : FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: spacing.xs),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (isUnread)
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: spacing.xs,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: palette.primarySoft,
                                  borderRadius: BorderRadius.circular(
                                    radii.pill,
                                  ),
                                  border: Border.all(
                                    color: palette.unreadCardBorder,
                                  ),
                                ),
                                child: Text(
                                  'notices.newLabel'.tr(),
                                  style: textTheme.labelSmall?.copyWith(
                                    color: palette.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            SizedBox(height: isUnread ? spacing.xxs : 0),
                            AnimatedRotation(
                              turns: isExpanded ? 0.5 : 0,
                              duration: const Duration(milliseconds: 200),
                              child: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 20,
                                color: palette.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.topCenter,
                      child: isExpanded
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: spacing.sm),
                                const Divider(height: 1),
                                SizedBox(height: spacing.sm),
                                Text(
                                  body,
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: palette.ink,
                                  ),
                                ),
                                if (notice.attachmentUrl != null &&
                                    attachmentLabel != null) ...[
                                  SizedBox(height: spacing.sm),
                                  _AttachmentChip(
                                    label: attachmentLabel,
                                    url: notice.attachmentUrl!,
                                  ),
                                ],
                              ],
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryIconBox extends StatelessWidget {
  const _CategoryIconBox({required this.category, required this.isUnread});

  final NoticeCategory category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final radii = context.radii;
    final palette = context.noticePalette;

    final iconData = switch (category) {
      NoticeCategory.exams => Icons.assignment_outlined,
      NoticeCategory.classes => Icons.videocam_outlined,
      NoticeCategory.general => Icons.campaign_outlined,
    };

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: isUnread ? palette.unreadIconBg : palette.readIconBg,
        borderRadius: BorderRadius.circular(radii.md),
      ),
      child: Icon(
        iconData,
        size: 22,
        color: isUnread ? palette.primary : palette.inkMuted,
      ),
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.label, required this.url});

  final String label;
  final String url;

  Future<void> _openAttachment(BuildContext context) async {
    final uri = Uri.tryParse(url);
    if (uri == null) {
      _showLaunchError(context);
      return;
    }

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        _showLaunchError(context);
      }
    } catch (_) {
      if (context.mounted) {
        _showLaunchError(context);
      }
    }
  }

  void _showLaunchError(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('notices.feedback.attachmentUnavailable'.tr())),
      );
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radii = context.radii;
    final palette = context.noticePalette;
    final textTheme = Theme.of(context).textTheme;

    return ActionChip(
      onPressed: () => _openAttachment(context),
      avatar: Icon(Icons.attach_file_rounded, size: 16, color: palette.primary),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelMedium?.copyWith(
                color: palette.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(width: spacing.xxs),
          Icon(Icons.open_in_new_rounded, size: 14, color: palette.primary),
        ],
      ),
      backgroundColor: palette.primarySoft,
      side: BorderSide(color: palette.unreadCardBorder),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radii.pill),
      ),
    );
  }
}

class _SwipeFeedbackBackground extends StatelessWidget {
  const _SwipeFeedbackBackground({
    required this.alignment,
    required this.isUnread,
  });

  final Alignment alignment;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radii = context.radii;
    final palette = context.noticePalette;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: spacing.lg),
      decoration: BoxDecoration(
        color: palette.primarySoft,
        borderRadius: BorderRadius.circular(radii.lg),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isUnread
                ? Icons.mark_email_read_outlined
                : Icons.mark_email_unread_outlined,
            color: palette.primary,
            size: 20,
          ),
          SizedBox(width: spacing.xs),
          Text(
            (isUnread ? 'notices.swipe.markRead' : 'notices.swipe.markUnread')
                .tr(),
            style: textTheme.labelLarge?.copyWith(
              color: palette.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
