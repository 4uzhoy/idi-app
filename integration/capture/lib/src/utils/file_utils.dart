import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:common/common.dart';
import 'package:crypto/crypto.dart';
import 'package:exif/exif.dart';
import 'package:image/image.dart';
import 'package:path_provider/path_provider.dart';

/// Утилитарный sealed класс для работы с файлами

abstract final class FileUtils {
  FileUtils._();

  static Future<Image?> toImageFrom({XFile? xFile}) async {
    if (xFile != null) {
      final path = xFile.path;
      final bytes = await File(path).readAsBytes();
      final image = decodeImage(bytes);
      return image;
    }
    return null;
  }

  static bool isExist(String localPath) {
    return File(localPath).existsSync();
  }

  /// Привести base64 к файл
  static XFile b64ToFile(String b64) {
    final bytes = base64Decode(b64);
    return XFile.fromData(bytes);
  }

  /// Привести файл к base64
  static Future<String> xFileToB64({String? filePath, XFile? xFile}) async {
    if (filePath == null && xFile == null) {
      throw Exception('should pass filePath or xFile for b64 conversion');
    } else {
      xFile ??= XFile(filePath!);

      final bytes = await xFile.readAsBytes();
      final fileInB64 = base64Encode(bytes);
      return fileInB64;
    }
  }

  /// Привести файл к hash
  static Future<String> cryptFileToSha256({
    String? filePath,
    XFile? xFile,
  }) async {
    if (filePath == null && xFile == null) {
      throw Exception('should pass filePath or xFile for sha256 crypt');
    } else {
      xFile ??= XFile(filePath!);
      final bytes = await xFile.readAsBytes();
      final hash = sha256.convert(bytes).toString();
      return hash;
    }
  }

  /// Проверить соответствие HASH функций
  static Future<bool> areHashesEquals(
    String hash, {
    String? filePath,
    XFile? xFile,
  }) async {
    final otherHash = await cryptFileToSha256(filePath: filePath, xFile: xFile);
    return hash == otherHash;
  }

  /// Достать Exif теги для [bytes]
  static Future<Map<String, IfdTag>?> getExifFromBytes(Uint8List bytes) async {
    final data = await readExifFromBytes(bytes);
    return data;
  }

  /// Достать Exif теги для [bytes]
  static Future<Map<String, IfdTag>?> getExifFromFile(XFile file) async {
    try {
      final data = await readExifFromBytes(await file.readAsBytes());
      return data;
    } on Exception catch (e, st) {
      l.e('Exception when getExifFromFile() | $e', st);

      return null;
    }
  }

  static Future<XFile> moveImageFromCacheToCustomLocation({
    required XFile photoReportImage,
  }) async {
    final appRootDirectory = await getApplicationDocumentsDirectory();

    final photoReportsImagesPath = Directory('${appRootDirectory.path}/images');

    if (!photoReportsImagesPath.existsSync()) {
      try {
        await photoReportsImagesPath.create(recursive: true);
        l.i('The "images" folder was created successfully.');
      } on Exception catch (e, _) {
        l.e('Error creating "images" folder: $e');
      }
    }

    final newFile = await File(
      photoReportImage.path,
    ).rename('${photoReportsImagesPath.path}/${photoReportImage.name}');
    l.i('xFile old path: ${photoReportImage.path} | new path: ${newFile.path}');
    return XFile(newFile.path);
  }

  /// Представление размера в читаемом виде
  static String readableFileSize(Object size, [int round = 2]) {
    const divider = 1024;
    int size0;
    try {
      size0 = int.parse(size.toString());
    } on Exception catch (e) {
      throw ArgumentError('Can not parse the size parameter: $e');
    }

    if (size0 < divider) {
      return '$size0 B';
    }

    if (size0 < divider * divider && size0 % divider == 0) {
      return '${(size0 / divider).toStringAsFixed(0)} KB';
    }

    if (size0 < divider * divider) {
      return '${(size0 / divider).toStringAsFixed(round)} KB';
    }

    if (size0 < divider * divider * divider && size0 % divider == 0) {
      return '${(size0 / (divider * divider)).toStringAsFixed(0)} MB';
    }

    if (size0 < divider * divider * divider) {
      return '${(size0 / divider / divider).toStringAsFixed(round)} MB';
    }

    if (size0 < divider * divider * divider * divider && size0 % divider == 0) {
      return '${(size0 / (divider * divider * divider)).toStringAsFixed(0)} GB';
    }

    if (size0 < divider * divider * divider * divider) {
      return '${(size0 / divider / divider / divider).toStringAsFixed(round)}'
          'GB';
    }

    if (size0 < divider * divider * divider * divider * divider &&
        size0 % divider == 0) {
      final r = size0 / divider / divider / divider / divider;
      return '${r.toStringAsFixed(0)} TB';
    }

    if (size0 < divider * divider * divider * divider * divider) {
      final r = size0 / divider / divider / divider / divider;
      return '${r.toStringAsFixed(round)} TB';
    }

    if (size0 < divider * divider * divider * divider * divider * divider &&
        size0 % divider == 0) {
      final r = size0 / divider / divider / divider / divider / divider;
      return '${r.toStringAsFixed(0)} PB';
    } else {
      final r = size0 / divider / divider / divider / divider / divider;
      return '${r.toStringAsFixed(round)} PB';
    }
  }
}
