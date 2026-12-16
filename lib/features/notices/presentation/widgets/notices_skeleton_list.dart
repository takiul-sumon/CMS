import 'package:cms/core/theme/app_theme_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// Pulsing skeleton placeholder list displayed while notices are loading.
class NoticesSkeletonList extends StatefulWidget {
  const NoticesSkeletonList({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  State<NoticesSkeletonList> createState() => _NoticesSkeletonListState();
}

class _NoticesSkeletonListState extends State<NoticesSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final palette = context.noticePalette;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final barColor =
            Color.lerp(
              palette.skeletonBase,
              palette.skeletonHighlight,
              _controller.value,
            ) ??
            palette.skeletonBase;

        return ListView.separated(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.md,
            vertical: spacing.xs,
          ),
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: widget.itemCount,
          separatorBuilder: (_, _) => SizedBox(height: spacing.sm),
          itemBuilder: (context, index) => _SkeletonCard(barColor: barColor),
        );
      },
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard({required this.barColor});

  final Color barColor;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radii = context.radii;
    final palette = context.noticePalette;

    return Container(
      padding: EdgeInsets.all(spacing.md),
      decoration: BoxDecoration(
        color: palette.unreadCardSurface,
        borderRadius: BorderRadius.circular(radii.lg),
        border: Border.all(color: palette.readCardBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: barColor,
              borderRadius: BorderRadius.circular(radii.md),
            ),
          ),
          SizedBox(width: spacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FractionallySizedBox(
                  widthFactor: 0.78,
                  child: Container(
                    height: 14,
                    decoration: BoxDecoration(
                      color: barColor,
                      borderRadius: BorderRadius.circular(radii.pill),
                    ),
                  ),
                ),
                SizedBox(height: spacing.xs),
                FractionallySizedBox(
                  widthFactor: 0.48,
                  child: Container(
                    height: 11,
                    decoration: BoxDecoration(
                      color: barColor,
                      borderRadius: BorderRadius.circular(radii.pill),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
