import 'package:flutter/material.dart';
import 'package:flutter_getx_starter_template/features/settings/controllers/settings_controller.dart';
import 'package:flutter_getx_starter_template/utils/theme/app_typography.dart';
import 'package:flutter_getx_starter_template/utils/theme/theme_extensions.dart';
import 'package:get/get.dart';

class AboutTile extends GetView<SettingsController> {
  const AboutTile({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Icon(Icons.info_outline_rounded, color: colors.onSurface),
        title: Text('About', style: AppTypography.getParagraphBold(false)),
        subtitle: Text(
          'What this app is and how it works',
          style: AppTypography.getParagraphSmallRegular(false),
        ),
        trailing: Icon(
          Icons.chevron_right_rounded,
          color: colors.onSurfaceVariant,
        ),
        onTap: controller.openAbout,
      ),
    );
  }
}
