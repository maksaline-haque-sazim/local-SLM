import 'package:flutter_getx_starter_template/routes.dart';
import 'package:flutter_getx_starter_template/utils/theme/theme_service.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {
  final ThemeService _themeService = ThemeService.instance;

  final RxBool isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    isDarkMode.value = _themeService.isDarkMode;
  }

  void toggleTheme(bool value) {
    isDarkMode.value = value;
    _themeService.setDarkMode(value);
  }

  void openAbout() {
    Get.toNamed(Routes.about);
  }
}
