import 'package:cms/core/theme/app_theme_extensions.dart';
import 'package:cms/features/notices/domain/entities/notice_debug_settings.dart';
import 'package:cms/features/notices/presentation/utils/notice_time_formatter.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Top header displaying the screen title, unread count badge, Mark all read,
/// language switch, light/dark theme toggle, and debug controls button.
class NoticesHeader extends StatelessWidget {
  const NoticesHeader({
    super.key,
    required this.unreadCount,
    required this.canMarkAllRead,
    required this.isDarkMode,
    required this.debugSettings,
    required this.onMarkAllRead,
    required this.onToggleLanguage,
    required this.onToggleTheme,
    required this.onOpenDebug,
  });

  final int unreadCount;
  final bool canMarkAllRead;
  final bool isDarkMode;
  final NoticeDebugSettings debugSettings;
  final VoidCallback onMarkAllRead;
  final VoidCallback onToggleLanguage;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenDebug;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radii = context.radii;
    final palette = context.noticePalette;
    final textTheme = Theme.of(context).textTheme;
    final langCode = context.locale.languageCode;
    final unreadText = NoticeTimeFormatter.localizeDigits(
      'notices.unreadBadge'.tr(args: [unreadCount.toString()]),
      langCode,
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(
        spacing.md,
        spacing.sm,
        spacing.xs,
        spacing.xs,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: spacing.xs,
                  runSpacing: spacing.xxs,
                  children: [
                    Text('notices.title'.tr(), style: textTheme.headlineSmall),
                    if (unreadCount > 0)
                      Semantics(
                        label: 'notices.accessibility.unreadCount'.tr(
                          args: [unreadCount.toString()],
                        ),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: spacing.xs,
                            vertical: spacing.xxs,
                          ),
                          decoration: BoxDecoration(
                            color: palette.primarySoft,
                            borderRadius: BorderRadius.circular(radii.pill),
                            border: Border.all(color: palette.unreadCardBorder),
                          ),
                          child: Text(
                            unreadText,
                            style: textTheme.labelSmall?.copyWith(
                              color: palette.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(width: spacing.xs),
              TextButton(
                onPressed: canMarkAllRead ? onMarkAllRead : null,
                style: TextButton.styleFrom(
                  foregroundColor: palette.primary,
                  disabledForegroundColor: palette.inkMuted.withValues(
                    alpha: 0.45,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: spacing.xs,
                    vertical: spacing.xxs,
                  ),
                ),
                child: Text(
                  'notices.markAllRead'.tr(),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          SizedBox(height: spacing.xxs),
          Row(
            children: [
              _CompactActionPill(
                label: langCode == 'bn' ? 'EN' : 'বাং',
                tooltip: 'notices.accessibility.switchLanguage'.tr(),
                icon: Icons.translate_rounded,
                onTap: onToggleLanguage,
              ),
              SizedBox(width: spacing.xs),
              IconButton(
                tooltip: 'notices.accessibility.toggleTheme'.tr(),
                onPressed: onToggleTheme,
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  isDarkMode
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                  size: 20,
                  color: palette.inkMuted,
                ),
              ),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  IconButton(
                    tooltip: 'notices.accessibility.openDebug'.tr(),
                    onPressed: onOpenDebug,
                    visualDensity: VisualDensity.compact,
                    icon: Icon(
                      Icons.tune_rounded,
                      size: 20,
                      color: debugSettings.hasActiveOverride
                          ? palette.primary
                          : palette.inkMuted,
                    ),
                  ),
                  if (debugSettings.hasActiveOverride)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: palette.error,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CompactActionPill extends StatelessWidget {
  const _CompactActionPill({
    required this.label,
    required this.tooltip,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final String tooltip;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radii = context.radii;
    final palette = context.noticePalette;
    final textTheme = Theme.of(context).textTheme;

    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radii.pill),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.sm,
            vertical: spacing.xxs + 1,
          ),
          decoration: BoxDecoration(
            color: palette.readCardSurface,
            borderRadius: BorderRadius.circular(radii.pill),
            border: Border.all(color: palette.readCardBorder),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: palette.primary),
              SizedBox(width: spacing.xxs),
              Text(
                label,
                style: textTheme.labelMedium?.copyWith(
                  color: palette.ink,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
