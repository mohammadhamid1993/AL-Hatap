import 'dart:typed_data';

import 'package:share_plus/share_plus.dart';

Future<void> shareText(String text) =>
    SharePlus.instance.share(ShareParams(text: text));

Future<void> shareFile(String name, String mimeType, Uint8List bytes) =>
    SharePlus.instance.share(
      ShareParams(
        files: [XFile.fromData(bytes, mimeType: mimeType, name: name)],
        fileNameOverrides: [name],
      ),
    );
