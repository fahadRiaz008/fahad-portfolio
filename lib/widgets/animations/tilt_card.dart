import 'package:flutter/material.dart';

class TiltCard extends StatefulWidget {
  final Widget child;
  final double maxTiltAngle;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;

  const TiltCard({
    super.key,
    required this.child,
    this.maxTiltAngle = 0.08,
    this.borderRadius,
    this.onTap,
  });

  @override
  State<TiltCard> createState() => _TiltCardState();
}

class _TiltCardState extends State<TiltCard>
    with SingleTickerProviderStateMixin {
  double _tiltX = 0;
  double _tiltY = 0;
  bool _isHovered = false;

  void _onHover(PointerEvent details, Size size) {
    final x = details.localPosition.dx / size.width - 0.5;
    final y = details.localPosition.dy / size.height - 0.5;

    setState(() {
      _tiltX = -y * widget.maxTiltAngle;
      _tiltY = x * widget.maxTiltAngle;
    });
  }

  void _onEnter(PointerEvent details) {
    setState(() {
      _isHovered = true;
    });
  }

  void _onExit(PointerEvent details) {
    setState(() {
      _isHovered = false;
      _tiltX = 0;
      _tiltY = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).size.width < 680) {
      return GestureDetector(onTap: widget.onTap, child: widget.child);
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);

        return MouseRegion(
          onHover: (e) => _onHover(e, size),
          onEnter: _onEnter,
          onExit: _onExit,
          cursor: widget.onTap != null
              ? SystemMouseCursors.click
              : SystemMouseCursors.basic,
          child: GestureDetector(
            onTap: widget.onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              curve: Curves.easeOut,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001) // perspective
                ..rotateX(_tiltX)
                ..rotateY(_tiltY)
                ..multiply(
                  Matrix4.diagonal3Values(
                    _isHovered ? 1.02 : 1.0,
                    _isHovered ? 1.02 : 1.0,
                    1.0,
                  ),
                ),
              transformAlignment: Alignment.center,
              child: widget.child,
            ),
          ),
        );
      },
    );
  }
}
