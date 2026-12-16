import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Brand mark: a gradient terminal icon — no initials box.
class BrandMark extends StatelessWidget {
  final double size;
  const BrandMark({super.key, this.size = 30});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) =>
          AppColors.primaryGradient.createShader(bounds),
      child: Icon(Icons.terminal_rounded, size: size, color: Colors.white),
    );
  }
}
