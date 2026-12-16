import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// Spacing design tokens shared across the app.
@immutable
class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing({
    required this.xxs,
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.xxl,
    required this.maxContentWidth,
  });

  static const standard = AppSpacing(
    xxs: 4,
    xs: 8,
    sm: 12,
    md: 16,
    lg: 20,
    xl: 24,
    xxl: 32,
    maxContentWidth: 640,
  );

  final double xxs;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;
  final double maxContentWidth;

  @override
  AppSpacing copyWith({
    double? xxs,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
    double? maxContentWidth,
  }) {
    return AppSpacing(
      xxs: xxs ?? this.xxs,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      xxl: xxl ?? this.xxl,
      maxContentWidth: maxContentWidth ?? this.maxContentWidth,
    );
  }

  @override
  AppSpacing lerp(covariant ThemeExtension<AppSpacing>? other, double t) {
    if (other is! AppSpacing) return this;
    return AppSpacing(
      xxs: lerpDouble(xxs, other.xxs, t) ?? xxs,
      xs: lerpDouble(xs, other.xs, t) ?? xs,
      sm: lerpDouble(sm, other.sm, t) ?? sm,
      md: lerpDouble(md, other.md, t) ?? md,
      lg: lerpDouble(lg, other.lg, t) ?? lg,
      xl: lerpDouble(xl, other.xl, t) ?? xl,
      xxl: lerpDouble(xxl, other.xxl, t) ?? xxl,
      maxContentWidth:
          lerpDouble(maxContentWidth, other.maxContentWidth, t) ??
          maxContentWidth,
    );
  }
}

/// Corner-radius tokens shared across cards, chips, and containers.
@immutable
class AppRadii extends ThemeExtension<AppRadii> {
  const AppRadii({
    required this.sm,
    required this.md,
    required this.lg,
    required this.pill,
  });

  static const standard = AppRadii(sm: 8, md: 12, lg: 16, pill: 999);

  final double sm;
  final double md;
  final double lg;
  final double pill;

  @override
  AppRadii copyWith({double? sm, double? md, double? lg, double? pill}) {
    return AppRadii(
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      pill: pill ?? this.pill,
    );
  }

  @override
  AppRadii lerp(covariant ThemeExtension<AppRadii>? other, double t) {
    if (other is! AppRadii) return this;
    return AppRadii(
      sm: lerpDouble(sm, other.sm, t) ?? sm,
      md: lerpDouble(md, other.md, t) ?? md,
      lg: lerpDouble(lg, other.lg, t) ?? lg,
      pill: lerpDouble(pill, other.pill, t) ?? pill,
    );
  }
}

/// Semantic color tokens derived from the Notice 101 palette:
/// `#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`.
@immutable
class NoticePalette extends ThemeExtension<NoticePalette> {
  const NoticePalette({
    required this.primary,
    required this.primarySoft,
    required this.ink,
    required this.inkMuted,
    required this.error,
    required this.errorSoft,
    required this.scaffoldBg,
    required this.unreadCardSurface,
    required this.unreadCardBorder,
    required this.readCardSurface,
    required this.readCardBorder,
    required this.unreadIconBg,
    required this.readIconBg,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.snackbarBg,
    required this.snackbarText,
    required this.snackbarAction,
  });

  static const light = NoticePalette(
    primary: Color(0xFF0891B2),
    primarySoft: Color(0xFFE6F6FA),
    ink: Color(0xFF0F2530),
    inkMuted: Color(0xFF526873),
    error: Color(0xFFE5484D),
    errorSoft: Color(0xFFFDECEC),
    scaffoldBg: Color(0xFFF6FAFB),
    unreadCardSurface: Color(0xFFFFFFFF),
    unreadCardBorder: Color(0xFFB8E4EE),
    readCardSurface: Color(0xFFF2F6F8),
    readCardBorder: Color(0xFFE2EAEE),
    unreadIconBg: Color(0xFFE6F6FA),
    readIconBg: Color(0xFFE6EDF0),
    skeletonBase: Color(0xFFDCE5E9),
    skeletonHighlight: Color(0xFFEEF4F6),
    snackbarBg: Color(0xFF0F2530),
    snackbarText: Color(0xFFFFFFFF),
    snackbarAction: Color(0xFFF5B841),
  );

  static const dark = NoticePalette(
    primary: Color(0xFF22B8CF),
    primarySoft: Color(0xFF123845),
    ink: Color(0xFFECF6F9),
    inkMuted: Color(0xFF8DA8B5),
    error: Color(0xFFF06A6E),
    errorSoft: Color(0xFF3A1D21),
    scaffoldBg: Color(0xFF0B1921),
    unreadCardSurface: Color(0xFF132A36),
    unreadCardBorder: Color(0xFF1E4E61),
    readCardSurface: Color(0xFF0E202A),
    readCardBorder: Color(0xFF183240),
    unreadIconBg: Color(0xFF153D4B),
    readIconBg: Color(0xFF172D38),
    skeletonBase: Color(0xFF1A3644),
    skeletonHighlight: Color(0xFF244759),
    snackbarBg: Color(0xFFE6F6FA),
    snackbarText: Color(0xFF0F2530),
    snackbarAction: Color(0xFF0891B2),
  );

  final Color primary;
  final Color primarySoft;
  final Color ink;
  final Color inkMuted;
  final Color error;
  final Color errorSoft;
  final Color scaffoldBg;
  final Color unreadCardSurface;
  final Color unreadCardBorder;
  final Color readCardSurface;
  final Color readCardBorder;
  final Color unreadIconBg;
  final Color readIconBg;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color snackbarBg;
  final Color snackbarText;
  final Color snackbarAction;

  @override
  NoticePalette copyWith({
    Color? primary,
    Color? primarySoft,
    Color? ink,
    Color? inkMuted,
    Color? error,
    Color? errorSoft,
    Color? scaffoldBg,
    Color? unreadCardSurface,
    Color? unreadCardBorder,
    Color? readCardSurface,
    Color? readCardBorder,
    Color? unreadIconBg,
    Color? readIconBg,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? snackbarBg,
    Color? snackbarText,
    Color? snackbarAction,
  }) {
    return NoticePalette(
      primary: primary ?? this.primary,
      primarySoft: primarySoft ?? this.primarySoft,
      ink: ink ?? this.ink,
      inkMuted: inkMuted ?? this.inkMuted,
      error: error ?? this.error,
      errorSoft: errorSoft ?? this.errorSoft,
      scaffoldBg: scaffoldBg ?? this.scaffoldBg,
      unreadCardSurface: unreadCardSurface ?? this.unreadCardSurface,
      unreadCardBorder: unreadCardBorder ?? this.unreadCardBorder,
      readCardSurface: readCardSurface ?? this.readCardSurface,
      readCardBorder: readCardBorder ?? this.readCardBorder,
      unreadIconBg: unreadIconBg ?? this.unreadIconBg,
      readIconBg: readIconBg ?? this.readIconBg,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      snackbarBg: snackbarBg ?? this.snackbarBg,
      snackbarText: snackbarText ?? this.snackbarText,
      snackbarAction: snackbarAction ?? this.snackbarAction,
    );
  }

  @override
  NoticePalette lerp(covariant ThemeExtension<NoticePalette>? other, double t) {
    if (other is! NoticePalette) return this;
    return NoticePalette(
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t) ?? primarySoft,
      ink: Color.lerp(ink, other.ink, t) ?? ink,
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t) ?? inkMuted,
      error: Color.lerp(error, other.error, t) ?? error,
      errorSoft: Color.lerp(errorSoft, other.errorSoft, t) ?? errorSoft,
      scaffoldBg: Color.lerp(scaffoldBg, other.scaffoldBg, t) ?? scaffoldBg,
      unreadCardSurface:
          Color.lerp(unreadCardSurface, other.unreadCardSurface, t) ??
          unreadCardSurface,
      unreadCardBorder:
          Color.lerp(unreadCardBorder, other.unreadCardBorder, t) ??
          unreadCardBorder,
      readCardSurface:
          Color.lerp(readCardSurface, other.readCardSurface, t) ??
          readCardSurface,
      readCardBorder:
          Color.lerp(readCardBorder, other.readCardBorder, t) ?? readCardBorder,
      unreadIconBg:
          Color.lerp(unreadIconBg, other.unreadIconBg, t) ?? unreadIconBg,
      readIconBg: Color.lerp(readIconBg, other.readIconBg, t) ?? readIconBg,
      skeletonBase:
          Color.lerp(skeletonBase, other.skeletonBase, t) ?? skeletonBase,
      skeletonHighlight:
          Color.lerp(skeletonHighlight, other.skeletonHighlight, t) ??
          skeletonHighlight,
      snackbarBg: Color.lerp(snackbarBg, other.snackbarBg, t) ?? snackbarBg,
      snackbarText:
          Color.lerp(snackbarText, other.snackbarText, t) ?? snackbarText,
      snackbarAction:
          Color.lerp(snackbarAction, other.snackbarAction, t) ?? snackbarAction,
    );
  }
}

/// Convenient theme token accessors on [BuildContext].
extension AppThemeContext on BuildContext {
  AppSpacing get spacing =>
      Theme.of(this).extension<AppSpacing>() ?? AppSpacing.standard;

  AppRadii get radii =>
      Theme.of(this).extension<AppRadii>() ?? AppRadii.standard;

  NoticePalette get noticePalette =>
      Theme.of(this).extension<NoticePalette>() ?? NoticePalette.light;
}
