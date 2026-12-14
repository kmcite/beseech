import 'dart:math' as math;

import 'package:beseech/ui/design/beseech_design.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

class BeseechSurface extends StatelessWidget {
  const BeseechSurface({
    super.key,
    required this.child,
    this.color,
    this.padding,
    this.margin,
    this.onTap,
    this.borderColor,
  });

  final Widget child;
  final Color? color;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final fill = color ??
        CupertinoColors.secondarySystemGroupedBackground.resolveFrom(context);
    final stroke = borderColor ?? BeseechStroke.line(context);

    Widget content = DecoratedBox(
      decoration: BoxDecoration(
        color: fill,
        border: Border.all(color: stroke, width: BeseechStroke.width),
      ),
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: child,
      ),
    );

    if (onTap != null) {
      content = GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: content,
      );
    }

    if (margin != null) {
      content = Padding(padding: margin!, child: content);
    }

    return content;
  }
}

class BeseechSection extends StatelessWidget {
  const BeseechSection({
    super.key,
    this.title,
    this.trailing,
    required this.child,
    this.padding,
  });

  final String? title;
  final Widget? trailing;
  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null) BeseechSectionHeader(title: title!, trailing: trailing),
        BeseechSurface(
          padding: padding ?? BeseechSpace.cardInset,
          child: child,
        ),
      ],
    );
  }
}

class BeseechSectionHeader extends StatelessWidget {
  const BeseechSectionHeader({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: BeseechSpace.xs),
      child: Row(
        children: [
          Expanded(
            child: Text(title, style: context.fieldLabel.copyWith(fontSize: 15)),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class BeseechFieldLabel extends StatelessWidget {
  const BeseechFieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: BeseechSpace.xs),
      child: Text(text, style: context.fieldLabel),
    );
  }
}

class BeseechThemeToggle extends StatelessWidget {
  const BeseechThemeToggle({
    super.key,
    required this.isDark,
    required this.onSelectLight,
    required this.onSelectDark,
  });

  final bool isDark;
  final VoidCallback onSelectLight;
  final VoidCallback onSelectDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: BeseechChoiceChip(
            label: 'Light',
            selected: !isDark,
            onTap: onSelectLight,
          ),
        ),
        BeseechSpace.gapXs,
        Expanded(
          child: BeseechChoiceChip(
            label: 'Dark',
            selected: isDark,
            onTap: onSelectDark,
          ),
        ),
      ],
    );
  }
}

class BeseechChoiceChip extends StatelessWidget {
  const BeseechChoiceChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.scheme;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: selected
              ? scheme.primary.withValues(alpha: 0.18)
              : scheme.surfaceContainerHighest.withValues(alpha: 0.5),
          border: Border.all(
            color: selected ? scheme.primary : BeseechStroke.line(context),
            width: BeseechStroke.width,
          ),
        ),
        child: Padding(
          padding: BeseechSpace.chipInset,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: selected ? scheme.primary : scheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}

class BeseechActionButton extends StatelessWidget {
  const BeseechActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.tint,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final scheme = context.scheme;
    final color = tint ?? scheme.primary;
    return BeseechSurface(
      onTap: onPressed,
      color: color.withValues(alpha: 0.12),
      borderColor: color.withValues(alpha: 0.45),
      padding: BeseechSpace.cardInset,
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.w600, color: color),
      ),
    );
  }
}

class BeseechDestructiveButton extends StatelessWidget {
  const BeseechDestructiveButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = context.scheme;
    return BeseechSurface(
      onTap: onPressed,
      color: scheme.error.withValues(alpha: 0.1),
      borderColor: scheme.error,
      padding: BeseechSpace.cardInset,
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: scheme.error,
        ),
      ),
    );
  }
}

class BeseechToggleRow extends StatelessWidget {
  const BeseechToggleRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: BeseechSpace.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.bodyStrong.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(subtitle, style: context.muted),
              ],
            ),
          ),
          CupertinoSwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

class BeseechEmptyState extends StatelessWidget {
  const BeseechEmptyState({
    super.key,
    required this.icon,
    required this.message,
  });

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final scheme = context.scheme;
    return Center(
      child: BeseechSurface(
        padding: BeseechSpace.cardInset,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 40, color: scheme.onSurfaceVariant),
            BeseechSpace.gapSm,
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: scheme.onSurfaceVariant, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}

class BeseechPill extends StatelessWidget {
  const BeseechPill({
    super.key,
    required this.icon,
    required this.label,
    required this.tone,
  });

  final IconData icon;
  final String label;
  final Color tone;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: tone.withValues(alpha: 0.12),
        border: Border.all(color: tone.withValues(alpha: 0.4), width: BeseechStroke.width),
      ),
      child: Padding(
        padding: BeseechSpace.chipInset,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: tone),
            const SizedBox(width: BeseechSpace.xs),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: tone,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BeseechSummaryStat extends StatelessWidget {
  const BeseechSummaryStat({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.tone,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color tone;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BeseechSurface(
        padding: BeseechSpace.cardInset,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: tone, size: 20),
            BeseechSpace.gapXs,
            Text(value, style: context.statValue.copyWith(color: tone)),
            Text(label, style: context.statLabel),
          ],
        ),
      ),
    );
  }
}

class BeseechRingProgress extends StatelessWidget {
  const BeseechRingProgress({
    super.key,
    required this.value,
    required this.color,
    required this.backgroundColor,
    this.strokeWidth = 7,
    required this.child,
  });

  final double value;
  final Color color;
  final Color backgroundColor;
  final double strokeWidth;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _RingPainter(
        value: value.clamp(0, 1),
        color: color,
        backgroundColor: backgroundColor,
        strokeWidth: strokeWidth,
      ),
      child: Center(child: child),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.value,
    required this.color,
    required this.backgroundColor,
    required this.strokeWidth,
  });

  final double value;
  final Color color;
  final Color backgroundColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide - strokeWidth) / 2;
    final base = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;
    final arc = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    canvas.drawCircle(center, radius, base);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * value,
      false,
      arc,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.value != value ||
        oldDelegate.color != color ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}