import 'package:flutter/material.dart';
import 'package:flutter_getx_starter_template/features/home/pages/home_page.dart';
import 'package:flutter_getx_starter_template/features/settings/pages/settings_page.dart';
import 'package:flutter_getx_starter_template/features/shell/controllers/shell_controller.dart';
import 'package:flutter_getx_starter_template/features/shell/widgets/app_bottom_nav.dart';
import 'package:get/get.dart';

class ShellPage extends GetView<ShellController> {
  const ShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Obx(
        () => IndexedStack(
          index: controller.currentIndex.value,
          children: const [HomePage(), SettingsPage()],
        ),
      ),
      bottomNavigationBar: const AppBottomNav(),
    );
  }
}
