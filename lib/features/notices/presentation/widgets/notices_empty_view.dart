import 'package:cms/core/theme/app_theme_extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Variants of the friendly empty state view.
enum NoticesEmptyReason { noNotices, allCaughtUp, categoryEmpty }

/// Centered empty state matching the Notice 101 wireframe.
class NoticesEmptyView extends StatelessWidget {
  const NoticesEmptyView({super.key, required this.reason, this.onShowAll});

  final NoticesEmptyReason reason;
  final VoidCallback? onShowAll;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final palette = context.noticePalette;
    final textTheme = Theme.of(context).textTheme;

    final (icon, titleKey, subtitleKey) = switch (reason) {
      NoticesEmptyReason.noNotices => (
        Icons.campaign_outlined,
        'notices.empty.noNoticesTitle',
        'notices.empty.noNoticesSubtitle',
      ),
      NoticesEmptyReason.allCaughtUp => (
        Icons.done_all_rounded,
        'notices.empty.allCaughtUpTitle',
        'notices.empty.allCaughtUpSubtitle',
      ),
      NoticesEmptyReason.categoryEmpty => (
        Icons.filter_alt_off_outlined,
        'notices.empty.categoryEmptyTitle',
        'notices.empty.categoryEmptySubtitle',
      ),
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(spacing.xl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        color: palette.primarySoft,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 38, color: palette.primary),
                    ),
                    SizedBox(height: spacing.md),
                    Text(
                      titleKey.tr(),
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: palette.ink,
                      ),
                    ),
                    SizedBox(height: spacing.xs),
                    Text(
                      subtitleKey.tr(),
                      textAlign: TextAlign.center,
                      style: textTheme.bodySmall?.copyWith(
                        color: palette.inkMuted,
                      ),
                    ),
                    if (reason == NoticesEmptyReason.categoryEmpty &&
                        onShowAll != null) ...[
                      SizedBox(height: spacing.md),
                      FilledButton(
                        onPressed: onShowAll,
                        child: Text('notices.empty.showAll'.tr()),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
