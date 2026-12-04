import 'package:image_picker/image_picker.dart';

/// Opens the gallery; returns the file path or null if cancelled.
Future<String?> pickPhoto({ImageSource source = ImageSource.gallery}) async {
  final x = await ImagePicker().pickImage(
    source: source,
    maxWidth: 1600,
    imageQuality: 82,
  );
  return x?.path;
}
