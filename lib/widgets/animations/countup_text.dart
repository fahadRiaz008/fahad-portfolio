import 'package:flutter/material.dart';

class CountUpText extends StatefulWidget {
  final int targetValue;
  final String prefix;
  final String suffix;
  final bool isDecimal; // e.g. 338 -> 3.38
  final TextStyle? style;
  final Duration duration;

  const CountUpText({
    super.key,
    required this.targetValue,
    this.prefix = "",
    this.suffix = "",
    this.isDecimal = false,
    this.style,
    this.duration = const Duration(milliseconds: 1600),
  });

  @override
  State<CountUpText> createState() => _CountUpTextState();
}

class _CountUpTextState extends State<CountUpText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutExpo,
    );

    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant CountUpText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.targetValue != widget.targetValue) {
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) {
        final currentNumber = (_animation.value * widget.targetValue);
        String formatted;

        if (widget.isDecimal) {
          formatted = (currentNumber / 100).toStringAsFixed(2);
        } else {
          formatted = currentNumber.toInt().toString();
        }

        return Text(
          "${widget.prefix}$formatted${widget.suffix}",
          style: widget.style,
        );
      },
    );
  }
}
