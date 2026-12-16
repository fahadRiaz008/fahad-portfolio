import 'package:flutter/material.dart';

/// Swipeable card carousel with dot indicator (mobile only).
class MobileCarousel extends StatefulWidget {
  final int count;
  final IndexedWidgetBuilder builder;
  final double height;
  final double fraction;
  final Color Function(int) colorAt;

  const MobileCarousel({
    super.key,
    required this.count,
    required this.builder,
    required this.height,
    required this.colorAt,
    this.fraction = 0.88,
  });

  @override
  State<MobileCarousel> createState() => _MobileCarouselState();
}

class _MobileCarouselState extends State<MobileCarousel> {
  late final PageController _controller = PageController(
    viewportFraction: widget.fraction,
  );
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.count == 0) return const SizedBox.shrink();
    return Column(
      children: [
        SizedBox(
          height: widget.height,
          child: PageView.builder(
            controller: _controller,
            padEnds: false,
            itemCount: widget.count,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (context, i) => Padding(
              padding: const EdgeInsets.only(right: 10),
              child: widget.builder(context, i),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.count, (i) {
            final active = i == _index;
            final color = widget.colorAt(i);
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: active ? 20 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: active ? color : color.withAlpha(70),
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }
}
