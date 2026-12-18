import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/case_info.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/utilities/bold_markup.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/shared/nav_hero_card.dart';
import 'package:navika/widgets/shared/stitch_border.dart';
import 'package:url_launcher/url_launcher.dart';

/// The case's name, questions and motif, what it is for, and a video about
/// it when there is one.
class DeclensionHero extends StatelessWidget {
  const DeclensionHero({
    super.key,
    required this.info,
    required this.dialect,
    required this.intro,
    required this.accent,
    this.videoUrl = '',
  });

  final CaseInfo info;
  final DialectType dialect;

  /// Paragraphs split by a blank line; `_` marks italic words.
  final String intro;
  final Color accent;
  final String videoUrl;

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onInverseSurface;
    final paragraphStyle = TextStyle(
      fontSize: 16,
      height: 1.4,
      fontWeight: FontWeight.w500,
      color: textColor.withValues(alpha: 0.9),
    );

    return NavHeroCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StitchBorder(color: accent),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 10, 22, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Semantics(
                            header: true,
                            // "Instrumental" shrinks instead of breaking.
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(
                                info.name,
                                maxLines: 1,
                                style: TextStyle(
                                  fontSize: 38,
                                  height: 1.1,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -1,
                                  color: textColor,
                                ),
                              ),
                            ),
                          ),
                          Text(
                            info.question(dialect),
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              color: accent,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    SvgPicture.asset(
                      info.motifAsset,
                      width: 60,
                      height: 60,
                      excludeFromSemantics: true,
                    ),
                  ],
                ),
                for (final paragraph in intro.split('\n\n')) ...[
                  const SizedBox(height: 12),
                  Text.rich(
                    TextSpan(
                      children: guideMarkup(
                        paragraph,
                        boldStyle: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                    style: paragraphStyle,
                  ),
                ],
                if (videoUrl.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  _PlayVideoButton(url: videoUrl, color: textColor),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PlayVideoButton extends StatelessWidget {
  const _PlayVideoButton({required this.url, required this.color});

  final String url;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withValues(alpha: 0.12),
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => launchUrl(
          Uri.parse(url),
          mode: LaunchMode.externalApplication,
        ),
        child: SizedBox(
          height: 52,
          width: double.infinity,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.play_arrow_rounded, color: color, size: 26),
              const SizedBox(width: 6),
              Text(
                N.t('recommendedVideo'),
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
