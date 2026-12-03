part of 'base_bottom_sheet.dart';

class _SheetHeader extends StatelessWidget {
  final String? title;
  final bool showHandle;
  final double handleOpacity;
  final double topInset;
  final BorderRadiusGeometry? borderRadius;
  final Widget? leading;
  final Widget? trailing;

  const new({
    this.title,
    this.showHandle = true,
    this.handleOpacity = 1.0,
    this.topInset = 0.0,
    this.borderRadius,
    this.leading,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor = context.colorScheme.surface;
    return SizedBox(
      height: kToolbarHeight + 16,
      child: Stack(
        children: [
          if ((title != null && title?.isNotEmpty == true) ||
              leading != null ||
              trailing != null)
            Positioned.fill(
              child: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: borderRadius,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: const [0.0, 0.4, 1],
                        colors: [
                          backgroundColor.withValues(alpha: 0.6),
                          backgroundColor.withValues(alpha: 0.2),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Space.vertical(topInset),
              if (showHandle)
                Opacity(
                  opacity: handleOpacity,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    width: 40,
                    height: 3,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    leading ?? const EmptyWidget(),
                    title != null && title?.isNotEmpty == true
                        ? Text(
                            title!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: context
                                  .textTheme
                                  .headlineSmall
                                  ?.fontSize
                                  ?.sp(context),
                            ),
                          )
                        : const EmptyWidget(),
                    SizedBox.square(
                      dimension: 32,
                      child: trailing ?? const EmptyWidget(),
                    ),
                  ],
                ),
              ),
              Divider(thickness: 2, color: Colors.grey.shade200),
            ],
          ),
        ],
      ),
    );
  }
}
