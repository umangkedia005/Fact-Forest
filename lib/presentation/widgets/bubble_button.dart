import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import 'bubble_wrapper.dart';

class BubbleButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final Color backgroundColor;
  final Color shadowColor;
  final VoidCallback onPress;
  final double fontSize;
  final double height;
  final double? width;

  const BubbleButton({
    Key? key,
    required this.text,
    this.icon,
    required this.backgroundColor,
    required this.shadowColor,
    required this.onPress,
    this.fontSize = 20.0,
    this.height = 64.0,
    this.width,
  }) : super(key: key);

  factory BubbleButton.primary({
    required String text,
    IconData? icon,
    required VoidCallback onPress,
    double? width,
  }) {
    return BubbleButton(
      text: text,
      icon: icon,
      backgroundColor: AppColors.space,
      shadowColor: AppColors.spaceShadow,
      onPress: onPress,
      width: width,
    );
  }

  factory BubbleButton.accent({
    required String text,
    IconData? icon,
    required VoidCallback onPress,
    double? width,
  }) {
    return BubbleButton(
      text: text,
      icon: icon,
      backgroundColor: AppColors.science,
      shadowColor: AppColors.scienceShadow,
      onPress: onPress,
      width: width,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: BubbleWrapper(
        backgroundColor: backgroundColor,
        shadowColor: shadowColor,
        onPress: onPress,
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, color: AppColors.charcoalBorder, size: 26),
                const SizedBox(width: 8),
              ],
              Text(
                text,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w800,
                  color: AppColors.charcoalBorder,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
