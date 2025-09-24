import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';

Future<String> saveImageToLocalDirectory(File imageFile) async {
  final appDir = await getApplicationDocumentsDirectory();
  final fileName = basename(imageFile.path);
  final savedImage = await imageFile.copy('${appDir.path}/$fileName');
  return savedImage.path;
}
