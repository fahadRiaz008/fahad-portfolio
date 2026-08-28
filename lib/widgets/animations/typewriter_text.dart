import 'dart:async';
import 'package:flutter/material.dart';

class TypewriterText extends StatefulWidget {
  final List<String> texts;
  final TextStyle? style;
  final TextAlign? textAlign;
  final Duration typingSpeed;
  final Duration pauseDuration;
  final Duration deletingSpeed;

  const TypewriterText({
    super.key,
    required this.texts,
    this.style,
    this.textAlign,
    this.typingSpeed = const Duration(milliseconds: 90),
    this.pauseDuration = const Duration(milliseconds: 1800),
    this.deletingSpeed = const Duration(milliseconds: 50),
  });

  @override
  State<TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText> {
  int _textIndex = 0;
  int _charIndex = 0;
  bool _isDeleting = false;
  Timer? _timer;
  bool _showCursor = true;
  Timer? _cursorTimer;

  @override
  void initState() {
    super.initState();
    _startCursorBlink();
    _startTyping();
  }

  void _startCursorBlink() {
    _cursorTimer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      if (mounted) {
        setState(() {
          _showCursor = !_showCursor;
        });
      }
    });
  }

  void _startTyping() {
    final currentText = widget.texts[_textIndex];

    if (_isDeleting) {
      if (_charIndex > 0) {
        _timer = Timer(widget.deletingSpeed, () {
          if (mounted) {
            setState(() {
              _charIndex--;
            });
            _startTyping();
          }
        });
      } else {
        _isDeleting = false;
        _textIndex = (_textIndex + 1) % widget.texts.length;
        _timer = Timer(const Duration(milliseconds: 400), _startTyping);
      }
    } else {
      if (_charIndex < currentText.length) {
        _timer = Timer(widget.typingSpeed, () {
          if (mounted) {
            setState(() {
              _charIndex++;
            });
            _startTyping();
          }
        });
      } else {
        _timer = Timer(widget.pauseDuration, () {
          if (mounted) {
            setState(() {
              _isDeleting = true;
            });
            _startTyping();
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _cursorTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentText = widget.texts[_textIndex];
    final displayedText = currentText.substring(0, _charIndex);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            displayedText,
            textAlign: widget.textAlign,
            style: widget.style,
          ),
        ),
        Opacity(
          opacity: _showCursor ? 1.0 : 0.0,
          child: Text(
            "|",
            style: widget.style?.copyWith(
              fontWeight: FontWeight.w300,
            ),
          ),
        ),
      ],
    );
  }
}
