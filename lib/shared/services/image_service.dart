import "dart:io";

import "package:flutter_template/shared/services/image_compress_service.dart";
import "package:get/get.dart";
import "package:image_picker/image_picker.dart";
import "package:path/path.dart" as p;
import "package:path_provider/path_provider.dart";

class ImageService extends GetxService {
  static bool get isRegistered => Get.isRegistered<ImageService>();
  static ImageService get instance {
    if (isRegistered) return Get.find<ImageService>();
    return Get.put(ImageService());
  }

  final ImagePicker _picker = ImagePicker();

  Future<XFile?> pick(ImageSource source) async {
    return _picker.pickImage(source: source, imageQuality: 90);
  }

  Future<String?> savePickedFile(String subtaskId, XFile xfile) async {
    final Directory appDocDir = await getApplicationDocumentsDirectory();
    final Directory destDir = Directory(p.join(appDocDir.path, "acceptance", subtaskId));
    if (!await destDir.exists()) {
      await destDir.create(recursive: true);
    }
    final String filename = "${DateTime.now().millisecondsSinceEpoch}.jpg";
    final String destPath = p.join(destDir.path, filename);
    try {
      final inputBytes = await File(xfile.path).readAsBytes();
      final output = await ImageCompressService.instance.compressBytesInIsolate(inputBytes);
      final file = await File(destPath).create(recursive: true);
      await file.writeAsBytes(output, flush: true);
      return destPath;
    } catch (_) {
      await File(xfile.path).copy(destPath);
      return destPath;
    }
  }

  Future<String?> pickAndSaveForSubtask(String subtaskId, {required ImageSource source}) async {
    final XFile? xfile = await _picker.pickImage(source: source, imageQuality: 90);
    if (xfile == null) return null;
    return savePickedFile(subtaskId, xfile);
  }

  Future<void> deleteImage(String filePath) async {
    final file = File(filePath);
    if (await file.exists()) {
      await file.delete();
    }
  }

  Future<List<String>> listImagesForSubtask(String subtaskId) async {
    final Directory appDocDir = await getApplicationDocumentsDirectory();
    final Directory destDir = Directory(p.join(appDocDir.path, "acceptance", subtaskId));
    if (!await destDir.exists()) return [];
    final files = destDir.listSync().whereType<File>().toList()
      ..sort((a, b) => a.path.compareTo(b.path));
    return files.map((f) => f.path).toList();
  }
}
