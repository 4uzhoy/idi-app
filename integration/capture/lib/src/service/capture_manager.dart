// cam_manager.dart
import 'dart:async';
import 'dart:ui' show Offset;

import 'package:camera/camera.dart';

import '../utils/file_utils.dart';
import 'capture_contracts.dart';

/// Единый менеджер камеры (синглтон).
final class CaptureManager
    with CaptureLifecycleMixin, CamSettingsMixin, CamActionMixin {
  CaptureManager._();
  static final CaptureManager instance = CaptureManager._();

  static CaptureLifecycle<CameraDescription, CameraController> get lifecycle =>
      instance;
  static CaptureSettings get settings => instance;
  static CaptureAction<XFile> get action => instance;
}

/// ===================================
/// === Mixins for CaptureManager ===
/// ===================================
mixin CaptureLifecycleMixin
    implements CaptureLifecycle<CameraDescription, CameraController> {
  CameraController? _controller;
  final List<CameraDescription> _availableCameras = <CameraDescription>[];
  bool _reconfiguring = false;
  @override
  CameraController? get controller => _controller;

  @override
  List<CameraDescription> get cameras => List.unmodifiable(_availableCameras);

  @override
  Future<void> initializeAvailableCameras() async {
    _availableCameras
      ..clear()
      ..addAll(await availableCameras());
  }

  @override
  Future<void> initializeCamera(CameraDescription description) async {
    if (_reconfiguring) return;
    _reconfiguring = true;
    try {
      final old = _controller;
      if (old != null) await old.dispose();
      final next = CameraController(
        description,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );
      await next.initialize();
      _controller = next;
    } finally {
      _reconfiguring = false;
    }
  }

  @override
  Future<void> switchCamera() async {
    if (_availableCameras.isEmpty) {
      await initializeAvailableCameras();
      if (_availableCameras.isEmpty) throw StateError('No cameras available');
    }
    final current = _controller;
    final nextIdx =
        current == null
            ? 0
            : (_availableCameras.indexOf(current.description) + 1) %
                _availableCameras.length;
    await initializeCamera(_availableCameras[nextIdx]);
  }

  @override
  void dispose() {
    unawaited(_controller?.dispose());
    _controller = null;
  }
}

mixin CamActionMixin on CaptureLifecycleMixin implements CaptureAction<XFile> {
  bool _inProgress = false;

  @override
  Future<XFile> takeImage() async {
    final c = controller;
    if (c == null || !c.value.isInitialized) {
      throw StateError('Camera is not initialized');
    }
    if (_inProgress || c.value.isTakingPicture) {
      throw StateError('Another capture is in progress');
    }

    _inProgress = true;
    try {
      final raw = await c.takePicture();
      return await moveImage(raw); // сохраняем из tmp в кастомное место
    } finally {
      _inProgress = false;
    }
  }

  @override
  Future<XFile> moveImage(XFile picture) {
    return FileUtils.moveImageFromCacheToCustomLocation(
      photoReportImage: picture,
    );
  }
}

mixin CamSettingsMixin on CaptureLifecycleMixin implements CaptureSettings {
  double _maxAvailableZoom = 1.0;
  double _minAvailableZoom = 1.0;
  bool _gridMode = false;

  bool get gridMode => _gridMode;
  double get maxAvailableZoom => _maxAvailableZoom;
  double get minAvailableZoom => _minAvailableZoom;

  @override
  Future<void> presetting() async {
    final c = controller;
    if (c == null || !c.value.isInitialized) return;
    _maxAvailableZoom = await c.getMaxZoomLevel();
    _minAvailableZoom = await c.getMinZoomLevel();
    await c.setFlashMode(FlashMode.off);
  }

  @override
  Future<void> setFlashMode(FlashMode mode) async {
    final c = controller;
    if (c == null || !c.value.isInitialized) return;
    await c.setFlashMode(mode);
  }

  @override
  void setGridMode({bool isEnabled = false}) {
    _gridMode = isEnabled;
  }

  @override
  Future<void> setZoomLevel(double zoomLevel) async {
    final c = controller;
    if (c == null || !c.value.isInitialized) return;
    final clamped =
        zoomLevel.clamp(_minAvailableZoom, _maxAvailableZoom).toDouble();
    await c.setZoomLevel(clamped);
  }

  @override
  Future<void> setFocusPoint(Offset point) async {
    final c = controller;
    if (c == null || !c.value.isInitialized) return;
    await c.setFocusPoint(point);
  }

  @override
  Future<void> setExposurePoint(Offset point) async {
    final c = controller;
    if (c == null || !c.value.isInitialized) return;
    await c.setExposurePoint(point);
  }
}
