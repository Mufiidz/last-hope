part of 'base_bottom_sheet.dart';

class _DraggableSheet extends StatefulWidget {
  final String title;
  final SheetContentBuilder builder;
  final double minSize;
  final double maxSize;
  final double startToRounded;
  final bool snap;
  final List<double>? snapSizes;
  final double radius;
  final Widget? leading;
  final Widget? trailing;

  const new({
    required this.builder,
    this.title = kEmptyString,
    this.minSize = 0.5,
    this.maxSize = 1.0,
    this.snap = true,
    this.snapSizes,
    this.radius = 24,
    this.startToRounded = 0.6,
    this.leading,
    this.trailing,
  });

  @override
  State<_DraggableSheet> createState() => __DraggableSheetState();
}

class __DraggableSheetState extends State<_DraggableSheet> {
  final DraggableScrollableController _controller =
      DraggableScrollableController();

  @override
  Widget build(BuildContext context) {
    final surface = context.colorScheme.surface;
    final topInset = context.mediaQueryPadding.top;
    return DraggableScrollableSheet(
      controller: _controller,
      initialChildSize: widget.minSize,
      maxChildSize: widget.maxSize,
      snapSizes: widget.snapSizes,
      snap: widget.snap,
      expand: false,
      builder: (context, scrollController) {
        return AnimatedBuilder(
          animation: _controller,
          child: widget.builder(context, scrollController),
          builder: (context, child) {
            if (child == null) return const SizedBox.shrink();

            final size = _controller.isAttached
                ? _controller.size
                : widget.minSize;

            final progress =
                ((size - widget.minSize) / (widget.maxSize - widget.minSize))
                    .clamp(0.0, 1.0);

            final radiusProgress =
                ((size - widget.startToRounded) /
                        (widget.maxSize - widget.startToRounded))
                    .clamp(0.0, 1.0);

            return Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(widget.radius * (1 - radiusProgress)),
                ),
              ),
              child: Stack(
                children: [
                  child,
                  _SheetHeader(
                    title: widget.title,
                    topInset: topInset * progress,
                    handleOpacity: (1 - progress * 2).clamp(0.0, 1.0),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(
                        widget.radius * (1 - radiusProgress),
                      ),
                    ),
                    leading: widget.leading,
                    trailing: widget.trailing,
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
