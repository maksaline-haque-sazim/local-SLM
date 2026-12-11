import 'dart:io';

import 'package:flutter_getx_starter_template/domain/entitys/slm_model_entity.dart';
import 'package:flutter_getx_starter_template/shared/services/acceleration.service.dart';
import 'package:flutter_getx_starter_template/shared/services/model_download.service.dart';
import 'package:get/get.dart';
import 'package:llamadart/llamadart.dart';

enum ModelLoadStatus { idle, loading, ready, error }

class ModelService extends GetxService {
  static ModelService get instance => Get.find<ModelService>();

  static const int _contextSize = 4096;

  static const ModelParams _cpuParams = ModelParams(
    contextSize: _contextSize,
    device: ComputeDevice.cpu,
    gpuLayers: 0,
    preferredBackend: GpuBackend.cpu,
  );

  /// GPU backends tried in order. On Android llamadart's `auto` always means
  /// the CPU, so each GPU backend is asked for by name: OpenCL first (the
  /// path for Qualcomm Adreno GPUs), then Vulkan (needs Vulkan 1.2). Elsewhere
  /// `auto` already picks the GPU (Metal on iOS and macOS).
  static List<GpuBackend> get _gpuBackends => Platform.isAndroid
      ? const [GpuBackend.opencl, GpuBackend.vulkan]
      : const [GpuBackend.auto];

  static ModelParams _gpuParams(GpuBackend backend) => ModelParams(
    contextSize: _contextSize,
    device: ComputeDevice.gpu,
    gpuLayers: ModelParams.maxGpuLayers,
    preferredBackend: backend,
  );

  /// Why the GPU could not be used on this device, remembered for the rest
  /// of the app run so Auto mode does not retry it on every chat.
  static String? _gpuUnavailableReason;

  final Rx<ModelLoadStatus> status = ModelLoadStatus.idle.obs;

  final RxnString errorDetails = RxnString();

  /// Backend the loaded model runs on, as reported by llamadart (e.g. "CPU",
  /// "Metal", "OpenCL"). Null while nothing is loaded.
  final RxnString backendName = RxnString();

  /// True when Auto mode tried the GPU but the model had to load on the CPU.
  final RxBool gpuFallback = false.obs;

  SlmModelEntity? _loadedModel;
  LlamaEngine? _engine;
  Future<void>? _loading;
  Future<void>? _unloading;

  int _generation = 0;

  LlamaEngine? get engine => _engine;

  bool get isReady => status.value == ModelLoadStatus.ready && _engine != null;

  Future<void> loadModel(SlmModelEntity model) {
    return _loading ??= _loadModel(model).whenComplete(() => _loading = null);
  }

  Future<void> unloadModel() {
    return _unloading ??= _unloadModel().whenComplete(() => _unloading = null);
  }

  Future<void> _loadModel(SlmModelEntity model) async {
    await _unloading;
    if (isReady && _loadedModel?.id == model.id) {
      return;
    }
    if (isReady) {
      await _unloadModel();
    }

    final generation = _generation;
    errorDetails.value = null;

    try {
      status.value = ModelLoadStatus.loading;
      final modelPath = await _resolveModelPath(model);
      _throwIfStale(generation);

      final engine = await _loadEngine(modelPath);

      if (generation != _generation) {
        await engine.dispose();
        return;
      }

      String? backend;
      try {
        backend = await engine.getBackendName();
      } catch (_) {
        backend = null;
      }
      if (generation != _generation) {
        await engine.dispose();
        return;
      }

      _engine = engine;
      backendName.value = backend;
      _loadedModel = model;
      status.value = ModelLoadStatus.ready;
    } on _StaleLoad {
      //TODO: The page was left while loading; unloadModel already reset the state.
    } catch (error) {
      errorDetails.value = error.toString();
      status.value = ModelLoadStatus.error;
    }
  }

  /// Loads with the saved [AccelerationMode]:
  /// - CPU: CPU only.
  /// - GPU: the first GPU backend that loads; if none does, the load fails
  ///   with the reason so it is clear this device has no usable GPU.
  /// - Auto: like GPU, but falls back to the CPU when no GPU backend loads.
  Future<LlamaEngine> _loadEngine(String modelPath) async {
    gpuFallback.value = false;
    final mode = AccelerationService.instance.mode.value;

    if (mode != AccelerationMode.cpu) {
      final knownReason = _gpuUnavailableReason;
      if (knownReason == null) {
        final failures = <String>[];
        for (final backend in _gpuBackends) {
          try {
            return await LlamaEngine.load(
              LlamaModel(ModelSource.path(modelPath)),
              params: _gpuParams(backend),
            );
          } catch (error) {
            failures.add('${backend.name}: $error');
          }
        }
        _gpuUnavailableReason = failures.join('\n');
      }
      if (mode == AccelerationMode.gpu) {
        throw StateError(
          'This device has no GPU that llamadart can use. Switch to Auto or '
          'CPU in Settings.\n$_gpuUnavailableReason',
        );
      }
      gpuFallback.value = true;
    }

    return LlamaEngine.load(
      LlamaModel(ModelSource.path(modelPath)),
      params: _cpuParams,
    );
  }

  Future<void> _unloadModel() async {
    _generation++;
    final engine = _engine;
    _engine = null;
    _loadedModel = null;
    backendName.value = null;
    gpuFallback.value = false;
    status.value = ModelLoadStatus.idle;
    await engine?.dispose();
  }

  void _throwIfStale(int generation) {
    if (generation != _generation) {
      throw const _StaleLoad();
    }
  }

  Future<String> _resolveModelPath(SlmModelEntity model) async {
    final downloads = ModelDownloadService.instance;
    final file = await downloads.fileFor(model);
    if (!downloads.isDownloaded(model) || !await file.exists()) {
      throw StateError('${model.name} has not been downloaded yet.');
    }
    return file.path;
  }

  @override
  void onClose() {
    unloadModel();
    super.onClose();
  }
}

class _StaleLoad implements Exception {
  const _StaleLoad();
}
