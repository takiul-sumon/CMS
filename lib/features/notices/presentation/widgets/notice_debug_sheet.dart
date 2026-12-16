import 'package:cms/core/theme/app_theme_extensions.dart';
import 'package:cms/features/notices/presentation/providers/notices_notifier.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Deterministic debug bottom sheet for testing Loading, Empty, Error, and Rollback.
class NoticeDebugSheet extends ConsumerWidget {
  const NoticeDebugSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const NoticeDebugSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final palette = context.noticePalette;
    final textTheme = Theme.of(context).textTheme;
    final settings = ref.watch(noticeDebugSettingsProvider);
    final settingsNotifier = ref.read(noticeDebugSettingsProvider.notifier);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(spacing.md, 0, spacing.md, spacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'notices.debug.title'.tr(),
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: palette.ink,
              ),
            ),
            SizedBox(height: spacing.xxs),
            Text(
              'notices.debug.subtitle'.tr(),
              style: textTheme.bodySmall?.copyWith(color: palette.inkMuted),
            ),
            SizedBox(height: spacing.md),
            Text(
              'notices.debug.delayLabel'.tr(),
              style: textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: palette.ink,
              ),
            ),
            SizedBox(height: spacing.xs),
            SegmentedButton<int>(
              segments: [
                ButtonSegment<int>(
                  value: 5000,
                  label: Text('notices.debug.delay5s'.tr()),
                ),
                ButtonSegment<int>(
                  value: 500,
                  label: Text('notices.debug.delay500ms'.tr()),
                ),
              ],
              selected: <int>{settings.fetchDelayMs == 500 ? 500 : 5000},
              onSelectionChanged: (selection) {
                settingsNotifier.setFetchDelayMs(selection.first);
              },
            ),
            SizedBox(height: spacing.sm),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('notices.debug.failNextLoad'.tr()),
              subtitle: Text('notices.debug.failNextLoadHint'.tr()),
              value: settings.failNextLoadOnce,
              onChanged: settingsNotifier.setFailNextLoadOnce,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('notices.debug.failNextSave'.tr()),
              subtitle: Text('notices.debug.failNextSaveHint'.tr()),
              value: settings.failNextSaveOnce,
              onChanged: settingsNotifier.setFailNextSaveOnce,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('notices.debug.simulateEmpty'.tr()),
              subtitle: Text('notices.debug.simulateEmptyHint'.tr()),
              value: settings.simulateEmptyResponse,
              onChanged: settingsNotifier.setSimulateEmptyResponse,
            ),
            SizedBox(height: spacing.md),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      ref.read(noticesProvider.notifier).resetReadState();
                    },
                    child: Text('notices.debug.resetReadState'.tr()),
                  ),
                ),
                SizedBox(width: spacing.sm),
                Expanded(
                  child: FilledButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      ref.read(noticesProvider.notifier).reloadWithSkeleton();
                    },
                    child: Text('notices.debug.reloadNow'.tr()),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
