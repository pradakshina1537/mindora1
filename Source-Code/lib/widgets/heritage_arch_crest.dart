import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/mindora_theme.dart';

/// Custom-painted classical heritage arch crest for Mindora branding.
class HeritageArchCrest extends StatelessWidget {
  const HeritageArchCrest({
    super.key,
    this.size = 48,
    this.showBackplate = true,
  });

  /// Square bounding dimension for the crest.
  final double size;

  /// Whether to render the subtle niche fill inside the heritage arch.
  final bool showBackplate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final feedback = HeritageFeedbackColors.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Semantics(
      label: 'Mindora heritage arch crest',
      image: true,
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: _HeritageArchCrestPainter(
            archColor: colors.secondary,
            accentColor: colors.primary,
            goldColor: feedback.goldAccent,
            nicheTopColor: isDark
                ? colors.secondaryContainer.withValues(alpha: 0.65)
                : colors.primaryContainer.withValues(alpha: 0.55),
            nicheBottomColor: colors.surfaceContainerLowest,
            showBackplate: showBackplate,
          ),
        ),
      ),
    );
  }
}

class _HeritageArchCrestPainter extends CustomPainter {
  const _HeritageArchCrestPainter({
    required this.archColor,
    required this.accentColor,
    required this.goldColor,
    required this.nicheTopColor,
    required this.nicheBottomColor,
    required this.showBackplate,
  });

  final Color archColor;
  final Color accentColor;
  final Color goldColor;
  final Color nicheTopColor;
  final Color nicheBottomColor;
  final bool showBackplate;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = (w * 0.055).clamp(1.4, 5.5);
    final fineStroke = (w * 0.032).clamp(1.0, 3.2);

    final archLeft = w * 0.19;
    final archRight = w * 0.81;
    final archWidth = archRight - archLeft;
    final archRadius = archWidth / 2;
    final springY = h * 0.45;
    final baseY = h * 0.84;
    final centerX = w * 0.5;

    final outerArchPath = Path()
      ..moveTo(archLeft, baseY)
      ..lineTo(archLeft, springY)
      ..arcTo(
        Rect.fromCircle(center: Offset(centerX, springY), radius: archRadius),
        math.pi,
        math.pi,
        false,
      )
      ..lineTo(archRight, baseY);

    if (showBackplate) {
      final nichePath = Path.from(outerArchPath)..close();
      final nichePaint = Paint()
        ..style = PaintingStyle.fill
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [nicheTopColor, nicheBottomColor],
        ).createShader(Rect.fromLTWH(archLeft, springY - archRadius, archWidth, baseY - (springY - archRadius)));
      canvas.drawPath(nichePath, nichePaint);
    }

    // Stepped classical plinth base
    final plinthPaint = Paint()
      ..color = archColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w * 0.12, baseY), Offset(w * 0.88, baseY), plinthPaint);
    canvas.drawLine(
      Offset(w * 0.18, baseY + stroke * 1.15),
      Offset(w * 0.82, baseY + stroke * 1.15),
      plinthPaint..strokeWidth = fineStroke,
    );

    // Outer classical arch frame
    final archPaint = Paint()
      ..color = archColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(outerArchPath, archPaint);

    // Inner antique-gold arch filleted trim
    final innerInset = w * 0.068;
    final innerRadius = archRadius - innerInset;
    final innerArchPath = Path()
      ..moveTo(archLeft + innerInset, baseY - fineStroke)
      ..lineTo(archLeft + innerInset, springY)
      ..arcTo(
        Rect.fromCircle(center: Offset(centerX, springY), radius: innerRadius),
        math.pi,
        math.pi,
        false,
      )
      ..lineTo(archRight - innerInset, baseY - fineStroke);
    final goldTrimPaint = Paint()
      ..color = goldColor.withValues(alpha: 0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = fineStroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(innerArchPath, goldTrimPaint);

    // Classical pilaster capitals at springline
    final capHalf = stroke * 0.95;
    final capPaint = Paint()
      ..color = goldColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = fineStroke
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(archLeft - capHalf, springY),
      Offset(archLeft + capHalf, springY),
      capPaint,
    );
    canvas.drawLine(
      Offset(archRight - capHalf, springY),
      Offset(archRight + capHalf, springY),
      capPaint,
    );

    // Keystone diamond at apex
    final apexY = springY - archRadius;
    final keyR = w * 0.052;
    final keystone = Path()
      ..moveTo(centerX, apexY - keyR)
      ..lineTo(centerX + keyR * 0.78, apexY)
      ..lineTo(centerX, apexY + keyR)
      ..lineTo(centerX - keyR * 0.78, apexY)
      ..close();
    canvas.drawPath(keystone, Paint()..color = goldColor);

    // Sculpted Mindora "M" vault arches inside the niche
    final mStroke = (w * 0.062).clamp(1.5, 6.2);
    final mPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = mStroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final mLeftX = w * 0.335;
    final mRightX = w * 0.665;
    final mBaseY = h * 0.73;
    final mPeakY = h * 0.50;
    final mValleyY = h * 0.63;

    final mPath = Path()
      ..moveTo(mLeftX, mBaseY)
      ..lineTo(w * 0.415, mPeakY)
      ..lineTo(centerX, mValleyY)
      ..lineTo(w * 0.585, mPeakY)
      ..lineTo(mRightX, mBaseY);
    canvas.drawPath(mPath, mPaint);

    // Clarity 4-point star spark nestled under the arch crown
    final starCy = h * 0.36;
    final rOuter = w * 0.088;
    final rInner = w * 0.030;
    final starPath = Path();
    for (var i = 0; i < 8; i++) {
      final angle = -math.pi / 2 + i * math.pi / 4;
      final r = i.isEven ? rOuter : rInner;
      final x = centerX + r * math.cos(angle);
      final y = starCy + r * math.sin(angle);
      if (i == 0) {
        starPath.moveTo(x, y);
      } else {
        starPath.lineTo(x, y);
      }
    }
    starPath.close();
    canvas.drawPath(starPath, Paint()..color = goldColor);
  }

  @override
  bool shouldRepaint(covariant _HeritageArchCrestPainter oldDelegate) {
    return archColor != oldDelegate.archColor ||
        accentColor != oldDelegate.accentColor ||
        goldColor != oldDelegate.goldColor ||
        nicheTopColor != oldDelegate.nicheTopColor ||
        nicheBottomColor != oldDelegate.nicheBottomColor ||
        showBackplate != oldDelegate.showBackplate;
  }
}
