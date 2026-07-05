import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class BubbleWrapper extends StatefulWidget {
  final Widget child;
  final Color backgroundColor;
  final Color shadowColor;
  final VoidCallback? onPress;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final double borderThickness;
  final double shadowOffset;

  const BubbleWrapper({
    Key? key,
    required this.child,
    required this.backgroundColor,
    required this.shadowColor,
    this.onPress,
    this.padding = const EdgeInsets.all(16.0),
    this.borderRadius = 24.0,
    this.borderThickness = 3.0,
    this.shadowOffset = 6.0,
  }) : super(key: key);

  @override
  State<BubbleWrapper> createState() => _BubbleWrapperState();
}

class _BubbleWrapperState extends State<BubbleWrapper> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    // When pressed, the container translates down, and the shadow shrinks
    final double currentOffset = _isPressed ? 2.0 : widget.shadowOffset;
    final double transformOffset = _isPressed ? widget.shadowOffset - 2.0 : 0.0;

    Widget container = AnimatedContainer(
      duration: const Duration(milliseconds: 60),
      padding: widget.padding,
      transform: Matrix4.translationValues(0, transformOffset, 0),
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(
          color: AppColors.charcoalBorder,
          width: widget.borderThickness,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.charcoalBorder,
            offset: Offset(0, currentOffset),
            blurRadius: 0,
          ),
        ],
      ),
      child: widget.child,
    );

    if (widget.onPress != null) {
      return GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: widget.onPress,
        behavior: HitTestBehavior.opaque,
        child: container,
      );
    }

    return container;
  }
}
