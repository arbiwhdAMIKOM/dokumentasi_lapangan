import 'package:permission_handler/permission_handler.dart';

enum StatusIzin { diizinkan, ditolak, ditolakPermanen }

Future<StatusIzin> mintaIzinKamera() async {
  final status = await Permission.camera.request();
  return _petakanStatus(status);
}

Future<StatusIzin> mintaIzinGaleri() async {
  final status = await Permission.photos.request();
  return _petakanStatus(status);
}

StatusIzin _petakanStatus(PermissionStatus status) {
  if (status.isGranted || status.isLimited) {
    return StatusIzin.diizinkan;
  }
  if (status.isPermanentlyDenied || status.isRestricted) {
    return StatusIzin.ditolakPermanen;
  }
  return StatusIzin.ditolak;
}

Future<void> bukaPengaturanAplikasi() async {
  await openAppSettings();
}