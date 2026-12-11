import 'package:flutter/material.dart';
import 'package:flutter_getx_starter_template/features/settings/controllers/settings_controller.dart';
import 'package:flutter_getx_starter_template/shared/services/acceleration.service.dart';
import 'package:flutter_getx_starter_template/utils/constants/sizes.dart';
import 'package:flutter_getx_starter_template/utils/theme/app_typography.dart';
import 'package:flutter_getx_starter_template/utils/theme/theme_extensions.dart';
import 'package:get/get.dart';

class AccelerationTile extends GetView<SettingsController> {
  const AccelerationTile({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.memory_rounded, color: colors.onSurface),
                const SizedBox(width: Sizes.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hardware acceleration',
                        style: AppTypography.getParagraphBold(false),
                      ),
                      Text(
                        'Where the model runs. Compare the tokens/sec '
                        'on a reply to find the fastest for this device. '
                        'Applies the next time a chat opens.',
                        style: AppTypography.getParagraphSmallRegular(false),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: Sizes.md),
            Obx(
              () => SegmentedButton<AccelerationMode>(
                showSelectedIcon: false,
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.resolveWith(
                    (states) => states.contains(WidgetState.selected)
                        ? colors.primary
                        : null,
                  ),
                  foregroundColor: WidgetStateProperty.resolveWith(
                    (states) => states.contains(WidgetState.selected)
                        ? colors.surface
                        : colors.onSurface,
                  ),
                ),
                segments: const [
                  ButtonSegment(
                    value: AccelerationMode.auto,
                    label: Text('Auto'),
                  ),
                  ButtonSegment(
                    value: AccelerationMode.cpu,
                    label: Text('CPU'),
                  ),
                  ButtonSegment(
                    value: AccelerationMode.gpu,
                    label: Text('GPU'),
                  ),
                ],
                selected: {controller.accelerationMode.value},
                onSelectionChanged: (selection) =>
                    controller.setAccelerationMode(selection.first),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
