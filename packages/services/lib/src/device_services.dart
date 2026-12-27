import 'dart:typed_data';

import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

final class Photo {
  const Photo(this.bytes, this.mimeType);

  final Uint8List bytes;
  final String mimeType;
}

final class GeoPoint {
  const GeoPoint(this.latitude, this.longitude);

  final double latitude;
  final double longitude;
}

/// What the apps ask of the phone or browser.
abstract interface class DeviceServices {
  /// Lets the user choose a picture, already scaled down and compressed. Null
  /// when they change their mind or the file is not a supported picture.
  Future<Photo?> pickPhoto();

  /// Null when location is off or not allowed.
  Future<GeoPoint?> currentLocation();

  /// False when nothing on the device can open [uri].
  Future<bool> open(Uri uri);

  Future<void> share(String text);

  /// Saves or shares a generated file, whichever the platform offers.
  Future<void> shareFile(String name, String mimeType, Uint8List bytes);
}

final class PluginDeviceServices implements DeviceServices {
  const PluginDeviceServices();

  @override
  Future<Photo?> pickPhoto() async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 80,
      requestFullMetadata: false,
    );
    if (file == null) return null;
    final bytes = await file.readAsBytes();
    final type = imageType(bytes);
    return type == null ? null : Photo(bytes, type);
  }

  @override
  Future<GeoPoint?> currentLocation() async {
    if (!await Geolocator.isLocationServiceEnabled()) return null;
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return null;
    }
    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          timeLimit: Duration(seconds: 15),
        ),
      );
      return GeoPoint(position.latitude, position.longitude);
    } on Exception {
      return null;
    }
  }

  @override
  Future<bool> open(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on Exception {
      return false;
    }
  }

  @override
  Future<void> share(String text) =>
      SharePlus.instance.share(ShareParams(text: text));

  @override
  Future<void> shareFile(String name, String mimeType, Uint8List bytes) =>
      SharePlus.instance.share(
        ShareParams(
          files: [XFile.fromData(bytes, mimeType: mimeType, name: name)],
          fileNameOverrides: [name],
        ),
      );
}

/// The type by content, since file names and declared types can lie. Only the
/// types the server accepts.
String? imageType(Uint8List bytes) {
  bool at(int offset, List<int> signature) =>
      bytes.length >= offset + signature.length &&
      [for (var i = 0; i < signature.length; i++) bytes[offset + i]]
              .join(',') ==
          signature.join(',');
  if (at(0, [0xFF, 0xD8, 0xFF])) return 'image/jpeg';
  if (at(0, [0x89, 0x50, 0x4E, 0x47])) return 'image/png';
  if (at(0, [0x52, 0x49, 0x46, 0x46]) && at(8, [0x57, 0x45, 0x42, 0x50])) {
    return 'image/webp';
  }
  return null;
}
