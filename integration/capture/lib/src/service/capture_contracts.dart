// cam_contracts.dart
import 'dart:ui' show Offset;

import 'package:camera/camera.dart' show FlashMode;

abstract interface class CaptureAction<T extends Object> {
  Future<T> takeImage();
  Future<T> moveImage(T picture);
}

abstract interface class CaptureLifecycle<T extends Object, C extends Object> {
  C? get controller;

  List<T> get cameras;

  Future<void> switchCamera();
  Future<void> initializeCamera(T description);
  Future<void> initializeAvailableCameras();
  void dispose();
}

abstract interface class CaptureSettings {
  Future<void> presetting();

  Future<void> setFlashMode(FlashMode mode);
  void setGridMode({bool isEnabled = false});
  Future<void> setZoomLevel(double zoomLevel);
  Future<void> setFocusPoint(Offset point);
  Future<void> setExposurePoint(Offset point);
}
