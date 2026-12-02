part of 'base_bottom_sheet.dart';

class _NormalSheet extends StatelessWidget {
  final String title;
  final SheetContentBuilder builder;
  const new({required this.title, required this.builder, super.key});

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
        padding: EdgeInsets.only(bottom: context.mediaQueryPadding.bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _SheetHeader(title: title, showHandle: false),
            Flexible(child: builder(context, null)),
          ],
        ),
      ),
    );
  }
}
