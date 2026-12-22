import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Clean secondary outlined button following Glanceable's white / stone-bordered variant
class SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isFullWidth;
  final Color? textColor;
  final Color? borderColor;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;

  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isFullWidth = true,
    this.textColor,
    this.borderColor,
    this.backgroundColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Color defaultBg =
        isDark ? const Color(0xFF252940) : AppColors.lilacSurface;
    final Color defaultFg = isDark ? Colors.white : AppColors.lilacText;
    final Color resolvedBg = backgroundColor ?? defaultBg;
    final Color resolvedFg = textColor ?? defaultFg;
    final BorderSide resolvedSide = borderColor != null
        ? BorderSide(color: borderColor!, width: 1.2)
        : (isDark
            ? const BorderSide(color: AppColors.borderDark, width: 1.2)
            : BorderSide.none);

    final Widget content = Row(
      mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(
            icon,
            size: 18,
            color: resolvedFg,
          ),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelLarge?.copyWith(
              color: resolvedFg,
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
          ),
        ),
      ],
    );

    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      height: 52,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: resolvedBg,
          side: resolvedSide,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(28),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20),
        ),
        child: content,
      ),
    );
  }
}
