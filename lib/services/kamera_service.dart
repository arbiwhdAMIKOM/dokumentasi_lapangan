import 'package:image_picker/image_picker.dart';

class KameraService {
  final ImagePicker _picker = ImagePicker();
  static const double _lebarMaksimum = 1600;
  static const int _kualitasGambar = 85;

  Future<String?> ambilDariKamera() async {
    final XFile? hasil = await _picker.pickImage(
      source: ImageSource.camera,
      maxWidth: _lebarMaksimum,
      imageQuality: _kualitasGambar,
    );
    return hasil?.path;
  }

  Future<String?> pilihDariGaleri() async {
    final XFile? hasil = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: _lebarMaksimum,
      imageQuality: _kualitasGambar,
    );
    return hasil?.path;
  }
}