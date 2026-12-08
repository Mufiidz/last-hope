import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../utils/export_utils.dart';

enum ImageType { network, local, auto }

class ImageWidget extends StatelessWidget {
  final ImageType type;
  final String src;
  final BoxFit? fit;
  const ImageWidget(this.src, {this.type = .auto, super.key, this.fit});

  @override
  Widget build(BuildContext context) => switch (type) {
    ImageType.network => _networkImage(),
    ImageType.local => _localImage(),
    ImageType.auto => _autoImage(),
  };

  Widget _networkImage() => Image.network(src, fit: fit);
  Widget _localImage() => Image.file(File(src), fit: fit);

  Widget _autoImage() {
    if (src.isValidUrl()) return _networkImage();
    return _localImage();
  }
}
