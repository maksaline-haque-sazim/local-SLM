import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Where the model runs. Saved so the choice survives app restarts.
enum AccelerationMode {
  /// Let llamadart offload to the GPU when one is usable, else the CPU.
  auto,

  /// Keep every layer on the CPU.
  cpu,

  /// Require the GPU; if it cannot be used the model loads on the CPU.
  gpu,
}

class AccelerationService extends GetxService {
  static AccelerationService get instance => Get.find<AccelerationService>();

  static const String _storageKey = 'accelerationMode';

  final GetStorage _box = GetStorage();

  final Rx<AccelerationMode> mode = AccelerationMode.auto.obs;

  Future<AccelerationService> init() async {
    final saved = _box.read<String>(_storageKey);
    mode.value = AccelerationMode.values.firstWhere(
      (value) => value.name == saved,
      orElse: () => AccelerationMode.auto,
    );
    return this;
  }

  void setMode(AccelerationMode value) {
    mode.value = value;
    _box.write(_storageKey, value.name);
  }
}
