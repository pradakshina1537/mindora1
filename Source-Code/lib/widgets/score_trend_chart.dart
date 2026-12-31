import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../models/quiz_models.dart';
import '../theme/mindora_theme.dart';

/// Custom-painted trend chart visualizing recent quiz accuracy percentages.
class ScoreTrendChart extends StatelessWidget {
  const ScoreTrendChart({
    super.key,
    required this.attempts,
    this.maxPoints = 10,
    this.height = 170,
  });

  final List<QuizAttempt> attempts;
  final int maxPoints;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final feedback = HeritageFeedbackColors.of(context);

    final sorted = List<QuizAttempt>.from(attempts)
      ..sort((a, b) => a.completedAt.compareTo(b.completedAt));
    final recent = sorted.length > maxPoints
        ? sorted.sublist(sorted.length - maxPoints)
        : sorted;

    return Card(
      color: colors.surfaceContainerLowest,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Accuracy Trend (Last ${recent.isEmpty ? maxPoints : recent.length})',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                if (recent.isNotEmpty)
                  Text(
                    'Latest ${recent.last.accuracyPercent}%',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            if (recent.isEmpty)
              SizedBox(
                height: height,
                child: Center(
                  child: Text(
                    'Complete a quiz to plot your accuracy trend.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
              )
            else
              SizedBox(
                height: height,
                width: double.infinity,
                child: CustomPaint(
                  painter: _ScoreTrendPainter(
                    percentages: recent
                        .map((a) => (a.accuracy * 100.0).clamp(0.0, 100.0))
                        .toList(growable: false),
                    lineColor: colors.primary,
                    fillColor: colors.primary.withValues(alpha: 0.16),
                    nodeColor: feedback.goldAccent,
                    gridColor: colors.outlineVariant,
                    labelColor: colors.onSurfaceVariant,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ScoreTrendPainter extends CustomPainter {
  const _ScoreTrendPainter({
    required this.percentages,
    required this.lineColor,
    required this.fillColor,
    required this.nodeColor,
    required this.gridColor,
    required this.labelColor,
  });

  final List<double> percentages;
  final Color lineColor;
  final Color fillColor;
  final Color nodeColor;
  final Color gridColor;
  final Color labelColor;

  @override
  void paint(Canvas canvas, Size size) {
    const leftPad = 34.0;
    const rightPad = 12.0;
    const topPad = 12.0;
    const bottomPad = 18.0;

    final chartW = math.max(10.0, size.width - leftPad - rightPad);
    final chartH = math.max(10.0, size.height - topPad - bottomPad);

    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;

    for (final tick in const [0, 50, 100]) {
      final y = topPad + chartH * (1 - tick / 100.0);
      canvas.drawLine(
        Offset(leftPad, y),
        Offset(leftPad + chartW, y),
        gridPaint,
      );

      final tp = TextPainter(
        text: TextSpan(
          text: '$tick%',
          style: TextStyle(color: labelColor, fontSize: 10),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(0, y - tp.height / 2));
    }

    final points = <Offset>[];
    if (percentages.length == 1) {
      final y = topPad + chartH * (1 - percentages.first / 100.0);
      points.add(Offset(leftPad + chartW / 2, y));
    } else {
      for (var i = 0; i < percentages.length; i++) {
        final x = leftPad + (chartW * i / (percentages.length - 1));
        final y = topPad + chartH * (1 - percentages[i] / 100.0);
        points.add(Offset(x, y));
      }
    }

    if (points.length >= 2) {
      final linePath = Path()..moveTo(points.first.dx, points.first.dy);
      for (var i = 1; i < points.length; i++) {
        linePath.lineTo(points[i].dx, points[i].dy);
      }

      final areaPath = Path.from(linePath)
        ..lineTo(points.last.dx, topPad + chartH)
        ..lineTo(points.first.dx, topPad + chartH)
        ..close();

      canvas.drawPath(
        areaPath,
        Paint()
          ..style = PaintingStyle.fill
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [fillColor, fillColor.withValues(alpha: 0.0)],
          ).createShader(Rect.fromLTWH(leftPad, topPad, chartW, chartH)),
      );

      canvas.drawPath(
        linePath,
        Paint()
          ..color = lineColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.6
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }

    final nodeFill = Paint()..color = nodeColor;
    final nodeBorder = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    for (final pt in points) {
      canvas.drawCircle(pt, 4.5, nodeFill);
      canvas.drawCircle(pt, 4.5, nodeBorder);
    }
  }

  @override
  bool shouldRepaint(covariant _ScoreTrendPainter oldDelegate) {
    return percentages != oldDelegate.percentages ||
        lineColor != oldDelegate.lineColor ||
        nodeColor != oldDelegate.nodeColor ||
        gridColor != oldDelegate.gridColor;
  }
}
