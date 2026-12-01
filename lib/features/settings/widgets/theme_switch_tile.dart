import 'package:flutter/material.dart';
import 'package:flutter_getx_starter_template/features/settings/controllers/settings_controller.dart';
import 'package:flutter_getx_starter_template/utils/theme/app_typography.dart';
import 'package:flutter_getx_starter_template/utils/theme/theme_extensions.dart';
import 'package:get/get.dart';

class ThemeSwitchTile extends GetView<SettingsController> {
  const ThemeSwitchTile({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Obx(
          () => Icon(
            controller.isDarkMode.value
                ? Icons.dark_mode_rounded
                : Icons.light_mode_rounded,
            color: colors.onSurface,
          ),
        ),
        title: Text('Dark mode', style: AppTypography.getParagraphBold(false)),
        subtitle: Text(
          'Switch between the light and dark look',
          style: AppTypography.getParagraphSmallRegular(false),
        ),
        trailing: Obx(
          () => Switch.adaptive(
            value: controller.isDarkMode.value,
            onChanged: controller.toggleTheme,
          ),
        ),
      ),
    );
  }
}
