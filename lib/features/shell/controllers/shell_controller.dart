import 'package:get/get.dart';

class ShellController extends GetxController {
  static ShellController get instance => Get.find();

  final RxInt currentIndex = 0.obs;

  void selectTab(int index) {
    currentIndex.value = index;
  }
}
