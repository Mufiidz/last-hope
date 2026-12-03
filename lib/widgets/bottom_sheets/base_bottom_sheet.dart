import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../../utils/export_utils.dart';
import '../../utils/unit_sizing_ext.dart';
import '../widgets_export.dart';

part 'draggable_sheet.dart';
part 'sheet_header.dart';
part 'normal_sheet.dart';

typedef SheetContentBuilder = Widget Function(
  BuildContext context,
  ScrollController? scrollController,
);

abstract class BaseBottomSheet {
  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    required SheetContentBuilder builder,
    bool isDismissible = true,
    Widget? leading,
    Widget? trailing,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      isDismissible: isDismissible,
      enableDrag: true,
      builder: (context) => _NormalSheet(
        title: title,
        builder: builder,
        leading: leading,
        trailing: trailing,
      ),
    );
  }

  static Future<T?> draggable<T>({
    required BuildContext context,
    required SheetContentBuilder builder,
    double minSize = 0.5,
    double maxSize = 1.0,
    double radiusStartSize = 0.6,
    bool snap = true,
    List<double>? snapSizes,
    double cornerRadius = 24.0,
    bool isDismissible = true,
    String title = kEmptyString,
    Widget? leading,
    Widget? trailing,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      isDismissible: isDismissible,
      enableDrag: true,
      builder: (context) => _DraggableSheet(
        title: title,
        builder: builder,
        minSize: minSize,
        maxSize: maxSize,
        startToRounded: radiusStartSize,
        snap: snap,
        snapSizes: snapSizes,
        radius: cornerRadius,
        leading: leading,
        trailing: trailing,
      ),
    );
  }
}
