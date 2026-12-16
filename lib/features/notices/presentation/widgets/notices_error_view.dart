import 'package:cms/core/theme/app_theme_extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Friendly error view with Retry button (no raw error details shown).
class NoticesErrorView extends StatelessWidget {
  const NoticesErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final palette = context.noticePalette;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(spacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: palette.errorSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.warning_amber_rounded,
                size: 38,
                color: palette.error,
              ),
            ),
            SizedBox(height: spacing.md),
            Text(
              'notices.error.title'.tr(),
              textAlign: TextAlign.center,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: palette.ink,
              ),
            ),
            SizedBox(height: spacing.xs),
            Text(
              'notices.error.subtitle'.tr(),
              textAlign: TextAlign.center,
              style: textTheme.bodySmall?.copyWith(color: palette.inkMuted),
            ),
            SizedBox(height: spacing.md),
            FilledButton(
              onPressed: onRetry,
              child: Text('notices.error.retry'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
