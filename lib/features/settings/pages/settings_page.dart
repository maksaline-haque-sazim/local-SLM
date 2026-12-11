import 'package:flutter/material.dart';
import 'package:flutter_getx_starter_template/features/settings/controllers/settings_controller.dart';
import 'package:flutter_getx_starter_template/features/settings/widgets/about_tile.dart';
import 'package:flutter_getx_starter_template/features/settings/widgets/acceleration_tile.dart';
import 'package:flutter_getx_starter_template/features/settings/widgets/theme_switch_tile.dart';
import 'package:flutter_getx_starter_template/utils/constants/sizes.dart';
import 'package:flutter_getx_starter_template/utils/theme/app_typography.dart';
import 'package:flutter_getx_starter_template/utils/theme/theme_extensions.dart';
import 'package:get/get.dart';

class SettingsPage extends GetView<SettingsController> {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;
    final colors = context.colors;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(Sizes.lg),
          children: [
            const SizedBox(height: Sizes.lg),
            Text(
              'Settings',
              style: AppTypography.getHeading1(
                isArabic,
              ).copyWith(color: colors.onSurface),
            ),
            const SizedBox(height: Sizes.xl),
            const ThemeSwitchTile(),
            const SizedBox(height: Sizes.md),
            const AccelerationTile(),
            const SizedBox(height: Sizes.md),
            const AboutTile(),
          ],
        ),
      ),
    );
  }
}
