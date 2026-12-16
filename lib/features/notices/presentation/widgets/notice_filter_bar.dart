import 'package:cms/core/theme/app_theme_extensions.dart';
import 'package:cms/features/notices/domain/entities/notice_category.dart';
import 'package:cms/features/notices/domain/entities/notice_filter.dart';
import 'package:cms/features/notices/presentation/utils/notice_time_formatter.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Filter chip bar supporting All / Unread and bonus Category filter chips.
class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.readFilter,
    required this.selectedCategory,
    required this.unreadCount,
    required this.onSelectAll,
    required this.onSelectUnread,
    required this.onToggleCategory,
  });

  final NoticeReadFilter readFilter;
  final NoticeCategory? selectedCategory;
  final int unreadCount;
  final VoidCallback onSelectAll;
  final VoidCallback onSelectUnread;
  final ValueChanged<NoticeCategory> onToggleCategory;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final langCode = context.locale.languageCode;
    final unreadLabel = unreadCount > 0
        ? '${'notices.filters.unread'.tr()} (${NoticeTimeFormatter.localizeDigits(unreadCount.toString(), langCode)})'
        : 'notices.filters.unread'.tr();

    return Padding(
      padding: EdgeInsets.fromLTRB(
        spacing.md,
        spacing.xxs,
        spacing.md,
        spacing.sm,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Wrap(
          spacing: spacing.xs,
          runSpacing: spacing.xs,
          children: [
            _FilterPill(
              label: 'notices.filters.all'.tr(),
              selected:
                  readFilter == NoticeReadFilter.all &&
                  selectedCategory == null,
              onTap: onSelectAll,
            ),
            _FilterPill(
              label: unreadLabel,
              selected: readFilter == NoticeReadFilter.unread,
              onTap: onSelectUnread,
            ),
            for (final category in NoticeCategory.values)
              _FilterPill(
                label: category.translationKey.tr(),
                selected: selectedCategory == category,
                onTap: () => onToggleCategory(category),
              ),
          ],
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radii = context.radii;
    final palette = context.noticePalette;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radii.pill),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.symmetric(
            horizontal: spacing.md,
            vertical: spacing.xs,
          ),
          decoration: BoxDecoration(
            color: selected ? palette.primary : palette.unreadCardSurface,
            borderRadius: BorderRadius.circular(radii.pill),
            border: Border.all(
              color: selected ? palette.primary : palette.readCardBorder,
            ),
          ),
          child: Text(
            label,
            style: textTheme.labelLarge?.copyWith(
              color: selected ? colorScheme.onPrimary : palette.inkMuted,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
