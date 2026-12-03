part of 'base_bottom_sheet.dart';

class _NormalSheet extends StatelessWidget {
  final String title;
  final SheetContentBuilder builder;
  final Widget? trailing;
  final Widget? leading;
  const new({
    required this.builder,
    this.title = kEmptyString,
    this.trailing,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: context.mediaSize.height * 0.9),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: context.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: EdgeInsets.only(bottom: context.mediaQueryViewInsets.bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _SheetHeader(
              title: title,
              showHandle: true,
              leading: leading,
              trailing: trailing,
            ),
            Flexible(child: builder(context, null)),
          ],
        ),
      ),
    );
  }
}
