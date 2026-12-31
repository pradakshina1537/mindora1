import 'package:material_ui/material_ui.dart';

import '../theme/mindora_theme.dart';
import 'heritage_arch_crest.dart';

export 'heritage_arch_crest.dart';

/// Display variants supported by [MindoraLogo].
enum MindoraLogoVariant {
  /// Standalone classical heritage arch crest without wordmark.
  crest,

  /// Horizontal lockup tailored for AppBars and compact navigation headers.
  compactHeader,

  /// Vertical lockup tailored for authentication and welcome hero surfaces.
  loginHero,
}

/// Reusable Mindora brand mark combining the classical heritage arch crest
/// with adaptive light/dark typography lockups.
class MindoraLogo extends StatelessWidget {
  const MindoraLogo({
    super.key,
    this.variant = MindoraLogoVariant.compactHeader,
    this.crestSize,
    this.title = 'MINDORA',
    this.subtitle,
    this.showSubtitle = true,
  });

  /// Standalone arch crest constructor.
  const MindoraLogo.crest({
    super.key,
    this.crestSize = 48,
  })  : variant = MindoraLogoVariant.crest,
        title = 'MINDORA',
        subtitle = null,
        showSubtitle = false;

  /// Compact horizontal header lockup constructor.
  const MindoraLogo.compactHeader({
    super.key,
    this.crestSize = 34,
    this.title = 'MINDORA',
    this.subtitle,
    this.showSubtitle = false,
  }) : variant = MindoraLogoVariant.compactHeader;

  /// Vertical login hero lockup constructor.
  const MindoraLogo.loginHero({
    super.key,
    this.crestSize = 96,
    this.title = 'MINDORA',
    this.subtitle = 'MINDFUL CLARITY & REFLECTION',
    this.showSubtitle = true,
  }) : variant = MindoraLogoVariant.loginHero;

  final MindoraLogoVariant variant;
  final double? crestSize;
  final String title;
  final String? subtitle;
  final bool showSubtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final feedback = HeritageFeedbackColors.of(context);

    switch (variant) {
      case MindoraLogoVariant.crest:
        return HeritageArchCrest(size: crestSize ?? 48);

      case MindoraLogoVariant.compactHeader:
        final iconSize = crestSize ?? 34;
        return Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            HeritageArchCrest(size: iconSize),
            const SizedBox(width: 10),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2.4,
                    color: colors.onSurface,
                    height: 1.1,
                  ),
                ),
                if (showSubtitle && (subtitle?.isNotEmpty ?? false)) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: theme.textTheme.labelSmall?.copyWith(
                      letterSpacing: 1.2,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ],
        );

      case MindoraLogoVariant.loginHero:
        final heroSize = crestSize ?? 96;
        final resolvedSubtitle = subtitle ?? 'MINDFUL CLARITY & REFLECTION';
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(heroSize * 0.14),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.surfaceContainerLow,
                border: Border.all(
                  color: feedback.goldAccent.withValues(alpha: 0.45),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: colors.shadow,
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: HeritageArchCrest(size: heroSize),
            ),
            const SizedBox(height: 18),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: 4.5,
                color: colors.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _HeroOrnamentLine(color: feedback.goldAccent),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Icon(
                    Icons.auto_awesome,
                    size: 13,
                    color: feedback.goldAccent,
                  ),
                ),
                _HeroOrnamentLine(color: feedback.goldAccent),
              ],
            ),
            if (showSubtitle && resolvedSubtitle.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                resolvedSubtitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.labelMedium?.copyWith(
                  letterSpacing: 2.0,
                  fontWeight: FontWeight.w600,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ],
        );
    }
  }
}

class _HeroOrnamentLine extends StatelessWidget {
  const _HeroOrnamentLine({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 1.2,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(1),
      ),
    );
  }
}
