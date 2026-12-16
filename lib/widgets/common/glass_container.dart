import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class GlassContainer extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final Color? borderColor;
  final Color? backgroundColor;
  final double blur;
  final bool enableHoverEffect;
  final VoidCallback? onTap;

  const GlassContainer({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius = 16,
    this.borderColor,
    this.backgroundColor,
    this.blur = 12.0,
    this.enableHoverEffect = true,
    this.onTap,
  });

  @override
  State<GlassContainer> createState() => _GlassContainerState();
}

class _GlassContainerState extends State<GlassContainer> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final defaultBg = isDark
        ? (_isHovered
              ? AppColors.darkCardHover.withAlpha(200)
              : AppColors.darkGlass)
        : (_isHovered ? Colors.white : AppColors.lightGlass);

    final defaultBorder = isDark
        ? (_isHovered ? AppColors.primary.withAlpha(140) : AppColors.darkBorder)
        : (_isHovered
              ? AppColors.primary.withAlpha(180)
              : AppColors.lightBorder);

    final isMobile = MediaQuery.of(context).size.width < 680;
    final effectiveBlur = isMobile
        ? 0.0
        : (widget.blur > 8 ? 8.0 : widget.blur);
    Widget container = ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: effectiveBlur, sigmaY: effectiveBlur),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: widget.padding ?? const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: widget.backgroundColor ?? defaultBg,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(
              color: widget.borderColor ?? defaultBorder,
              width: _isHovered && widget.enableHoverEffect ? 1.5 : 1.2,
            ),
            boxShadow: isDark
                ? (_isHovered && widget.enableHoverEffect
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withAlpha(40),
                            blurRadius: 24,
                            offset: const Offset(0, 8),
                          ),
                        ]
                      : [
                          BoxShadow(
                            color: Colors.black.withAlpha(30),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ])
                : (_isHovered && widget.enableHoverEffect
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withAlpha(40),
                            blurRadius: 24,
                            offset: const Offset(0, 10),
                          ),
                          const BoxShadow(
                            color: Color(0x0A0F172A),
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ]
                      : const [
                          BoxShadow(
                            color: Color(0x0F0F172A),
                            blurRadius: 16,
                            offset: Offset(0, 4),
                          ),
                          BoxShadow(
                            color: Color(0x060F172A),
                            blurRadius: 4,
                            offset: Offset(0, 1),
                          ),
                        ]),
          ),
          child: widget.child,
        ),
      ),
    );

    if (widget.margin != null) {
      container = Padding(padding: widget.margin!, child: container);
    }

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      child: widget.onTap != null
          ? GestureDetector(onTap: widget.onTap, child: container)
          : container,
    );
  }
}
