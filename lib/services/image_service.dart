import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ImageService {
  final picker = ImagePicker();

  Future<File?> capture() async {
    final img = await picker.pickImage(source: ImageSource.camera);
    if (img == null) return null;
    return File(img.path);
  }
}
