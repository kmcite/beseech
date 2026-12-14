import 'package:cupertino_ui/cupertino_ui.dart';

abstract final class BeseechSpace {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 10;
  static const double lg = 12;
  static const double xl = 16;

  /// Screen edge padding (all main tabs).
  static const EdgeInsets page = EdgeInsets.fromLTRB(sm, xs, sm, sm);

  /// Default interior padding for [BeseechSection] and primary surfaces.
  static const EdgeInsets cardInset = EdgeInsets.symmetric(
    horizontal: sm,
    vertical: sm,
  );

  /// Compact row padding (salat rows, list rows).
  static const EdgeInsets rowInset = cardInset;

  /// Chips, pills, segmented labels.
  static const EdgeInsets chipInset = EdgeInsets.symmetric(
    horizontal: sm,
    vertical: xs,
  );

  /// Text fields and pickers.
  static const EdgeInsets fieldInset = cardInset;

  /// Space above tab bar when scrolling to end.
  static const double scrollBottom = 56;

  static SizedBox get gapXs => const SizedBox(height: xs, width: xs);
  static SizedBox get gapSm => const SizedBox(height: sm, width: sm);
  static SizedBox get gapMd => const SizedBox(height: md, width: md);
  static SizedBox get gapLg => const SizedBox(height: lg, width: lg);
}

/// Sharp outlines shared by surfaces.
abstract final class BeseechStroke {
  static const double width = 1;
  static Color line(BuildContext context) =>
      context.scheme.onSurfaceVariant.withValues(alpha: 0.22);
}

abstract final class BeseechColors {
  static const ada = Color(0xFF059669);
  static const adaContainer = Color(0xFFD1FAE5);
  static const awaiting = Color(0xFF2563EB);
  static const awaitingContainer = Color(0xFFDBEAFE);
  static const qaza = Color(0xFFDC2626);
  static const qazaContainer = Color(0xFFFEE2E2);
  static const accentWarm = Color(0xFFF59E0B);
}

/// Cupertino-oriented palette (Material-style names kept for call-site stability).
class BeseechSemanticColors {
  const BeseechSemanticColors({
    required this.primary,
    required this.onPrimary,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.error,
    required this.primaryContainer,
    required this.surfaceContainerHighest,
  });

  final Color primary;
  final Color onPrimary;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color error;
  final Color primaryContainer;
  final Color surfaceContainerHighest;

  static BeseechSemanticColors resolve(BuildContext context) {
    final theme = CupertinoTheme.of(context);
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    return BeseechSemanticColors(
      primary: theme.primaryColor,
      onPrimary: theme.primaryContrastingColor,
      onSurface: CupertinoColors.label.resolveFrom(context),
      onSurfaceVariant: CupertinoColors.secondaryLabel.resolveFrom(context),
      error: CupertinoColors.destructiveRed.resolveFrom(context),
      primaryContainer: isDark
          ? const Color(0xFF134E4A)
          : const Color(0xFFCCFBF1),
      surfaceContainerHighest:
          CupertinoColors.tertiarySystemFill.resolveFrom(context),
    );
  }
}

extension BeseechTypography on BuildContext {
  BeseechSemanticColors get scheme => BeseechSemanticColors.resolve(this);

  CupertinoTextThemeData get _text => CupertinoTheme.of(this).textTheme;

  TextStyle get sectionTitle => _text.navTitleTextStyle.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: scheme.onSurface,
      );

  TextStyle get cardTitle => _text.textStyle.copyWith(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: scheme.onSurface,
      );

  TextStyle get bodyStrong => _text.textStyle.copyWith(
        fontSize: 17,
        fontWeight: FontWeight.w500,
        height: 1.45,
        color: scheme.onSurface,
      );

  TextStyle get fieldLabel => _text.textStyle.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: scheme.onSurfaceVariant,
      );

  TextStyle get muted => _text.textStyle.copyWith(
        fontSize: 15,
        color: scheme.onSurfaceVariant,
        height: 1.4,
      );

  TextStyle get statValue => _text.textStyle.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
        color: scheme.onSurface,
      );

  TextStyle get statLabel => _text.textStyle.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: scheme.onSurfaceVariant,
      );
}