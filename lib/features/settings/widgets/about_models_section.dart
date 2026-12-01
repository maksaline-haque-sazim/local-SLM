import 'package:flutter/material.dart';
import 'package:flutter_getx_starter_template/features/settings/widgets/about_section.dart';
import 'package:flutter_getx_starter_template/utils/constants/model_catalog.dart';
import 'package:flutter_getx_starter_template/utils/theme/theme_extensions.dart';

/// One short paragraph per downloadable model, built from the catalog.
class AboutModelsSection extends StatelessWidget {
  const AboutModelsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final models = ModelCatalog.models;

    return AboutSection(
      title: 'The models',
      spans: [
        for (var i = 0; i < models.length; i++) ...[
          TextSpan(
            text: models[i].name,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: colors.onSurface,
            ),
          ),
          TextSpan(text: '  ·  ${models[i].sizeLabel}\n'),
          TextSpan(text: models[i].summary),
          if (i < models.length - 1) const TextSpan(text: '\n\n'),
        ],
      ],
    );
  }
}
