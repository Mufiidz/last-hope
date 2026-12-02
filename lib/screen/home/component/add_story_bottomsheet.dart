import 'package:material_ui/material_ui.dart';

import '../../../utils/export_utils.dart';

class AddStoryBottomsheet extends StatelessWidget {
  final DraggableScrollableController controller;
  final ScrollController scrollController;
  const AddStoryBottomsheet(
    this.controller,
    this.scrollController, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      child: Column(
        children: [
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: 30,
              itemBuilder: (context, index) =>
                  ListTile(title: Text('Item ke-${index + 1}')),
            ),
          ),
        ],
      ),
      builder: (context, child) {
        final currentSize = controller.isAttached ? controller.size : 0.5;

        // 0.0 saat di ukuran awal -> 1.0 saat full screen
        final progress = ((currentSize - 0.5) / (1.0 - 0.5)).clamp(0.0, 1.0);

        // Radius mengecil dari 24 ke 0 saat mendekati full screen
        final radius = 24.0 * (1.0 - progress);
        return Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: context.colorScheme.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(radius)),
          ),
          child: Column(
            children: [
              // Status bar inset tumbuh halus mengikuti progress
              SizedBox(height: context.mediaQueryPadding.top * progress),

              // Drag handle memudar saat mendekati full
              Opacity(
                opacity: (1.0 - progress * 2).clamp(0.0, 1.0),
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // Header
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Detail Konten',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),

              // ListView statis, tidak ikut rebuild
              Expanded(child: child!),
            ],
          ),
        );
      },
    );
  }
}
