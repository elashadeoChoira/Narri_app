import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';

class ShortlistNotificationBanner extends StatelessWidget {
  const new({required this.songTitle, required this.onTap, super.key});

  final String songTitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
        child: Material(
          color: Colors.transparent,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: NaariColors.ink1,
                borderRadius: BorderRadius.circular(NaariRadii.sheet),
                boxShadow: NaariSpacing.bannerShadow,
              ),
              child: Row(
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: NaariColors.creamText,
                      borderRadius: NaariRadii.fieldRadius,
                    ),
                    child: Image.asset(
                      'assets/images/umg-crest.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const NaariEyebrow(
                          'naari · now',
                          color: NaariColors.crimsonTint,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'UMG A&R shortlisted "$songTitle"',
                          style: NaariTypography.uiLabel(
                            color: NaariColors.creamText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
