import 'package:flutter/material.dart';
import 'package:flutter_getx_starter_template/utils/constants/sizes.dart';
import 'package:flutter_getx_starter_template/utils/theme/app_typography.dart';
import 'package:flutter_getx_starter_template/utils/theme/theme_extensions.dart';

/// Closing credit shown at the bottom of the About page.
class DevelopedBy extends StatelessWidget {
  const DevelopedBy({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Divider(color: colors.outline)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Sizes.md),
              child: Icon(
                Icons.auto_awesome_rounded,
                size: 16,
                color: colors.onSurfaceVariant,
              ),
            ),
            Expanded(child: Divider(color: colors.outline)),
          ],
        ),
        const SizedBox(height: Sizes.lg),
        Container(
          width: 56,
          height: 56,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colors.primary,
            shape: BoxShape.circle,
          ),
          child: Text(
            'M',
            style: AppTypography.getHeading3(false)
                .copyWith(color: colors.onPrimary),
          ),
        ),
        const SizedBox(height: Sizes.md),
        Text(
          'DEVELOPED BY',
          style: AppTypography.getParagraphMiniMedium(false)
              .copyWith(color: colors.onSurfaceVariant, letterSpacing: 3),
        ),
        const SizedBox(height: Sizes.xs),
        Text(
          'Maksaline',
          style: AppTypography.getHeading2(false).copyWith(letterSpacing: -0.5),
        ),
      ],
    );
  }
}
