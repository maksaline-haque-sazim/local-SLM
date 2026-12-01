import 'package:flutter/material.dart';
import 'package:flutter_getx_starter_template/utils/constants/sizes.dart';
import 'package:flutter_getx_starter_template/utils/theme/app_typography.dart';
import 'package:flutter_getx_starter_template/utils/theme/theme_extensions.dart';

/// A titled block of rich text.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key, required this.title, required this.spans});

  final String title;
  final List<InlineSpan> spans;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Padding(
      padding: const EdgeInsets.only(bottom: Sizes.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.getHeading4(false)),
          const SizedBox(height: Sizes.sm + Sizes.xs),
          Text.rich(
            TextSpan(children: spans),
            style: AppTypography.getParagraphRegular(false)
                .copyWith(color: colors.onSurfaceVariant, height: 1.55),
          ),
        ],
      ),
    );
  }
}
