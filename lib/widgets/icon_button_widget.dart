import 'package:material_ui/material_ui.dart';

class IconButtonWidget extends IconButton {
  final IconData? iconData;

  IconButtonWidget({
    required this.iconData,
    required super.onPressed, super.key,
    super.color,
  }) : super(icon: Icon(iconData));

  IconButtonWidget.filled({
    required this.iconData,
    required super.onPressed,
    super.key,
    Color? backgroundColor,
    super.color,
  }) : super.filled(
         icon: Icon(iconData),
         style: backgroundColor != null
             ? IconButton.styleFrom(backgroundColor: backgroundColor)
             : null,
       );
}
