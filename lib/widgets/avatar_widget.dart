import 'package:material_ui/material_ui.dart';

class AvatarWidget extends Container {
  final double size;

  AvatarWidget({this.size = 42.0, super.key})
    : super(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.black,
        ),
      );
}
