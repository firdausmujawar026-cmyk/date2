import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Primary CTA button matching Glanceable's high-contrast action system:
/// - Light mode: Deep Encre ink (#1C2134) fill with crisp white label.
/// - Dark mode: Signature Ice-Cyan (#7DE8E8) fill with deep Encre ink label.
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final bool isFullWidth;
  final Color? backgroundColor;
  final Color? textColor;
  final BorderRadius? borderRadius;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.isFullWidth = true,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = onPressed != null && !isLoading;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Color defaultBg =
        isDark ? const Color(0xFF5B36D6) : AppColors.limeAccent;
    final Color defaultFg = isDark ? Colors.white : AppColors.ink;
    final Color resolvedBg = backgroundColor ?? defaultBg;
    final Color resolvedFg = textColor ??
        (backgroundColor != null
            ? (backgroundColor!.computeLuminance() > 0.5
                ? AppColors.ink
                : Colors.white)
            : defaultFg);
    final Color disabledFg =
        isDark ? AppColors.textTertiaryDark : AppColors.textTertiary;

    final bool hasShadow = !isDark &&
        (backgroundColor == null || backgroundColor == AppColors.limeAccent);
    final BorderRadius radius = borderRadius ?? BorderRadius.circular(28);

    final Widget content = Row(
      mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading) ...[
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              valueColor: AlwaysStoppedAnimation<Color>(resolvedFg),
            ),
          ),
          const SizedBox(width: 12),
        ] else if (icon != null) ...[
          Icon(
            icon,
            size: 20,
            color: isEnabled ? resolvedFg : disabledFg,
          ),
          const SizedBox(width: 10),
        ],
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelLarge?.copyWith(
              color: isEnabled ? resolvedFg : disabledFg,
              fontWeight: FontWeight.w700,
              fontSize: 16,
              letterSpacing: -0.2,
            ),
          ),
        ),
      ],
    );

    return Container(
      width: isFullWidth ? double.infinity : null,
      height: 54,
      decoration: hasShadow
          ? BoxDecoration(
              borderRadius: radius,
              boxShadow: const [
                BoxShadow(
                  color: AppColors.ink,
                  offset: Offset(0, 3.5),
                  blurRadius: 0,
                ),
              ],
            )
          : null,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: resolvedBg,
          foregroundColor: resolvedFg,
          side: hasShadow
              ? const BorderSide(color: AppColors.ink, width: 2.0)
              : null,
          disabledBackgroundColor:
              isDark ? AppColors.surfaceMutedDark : AppColors.surfaceMuted,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 22),
        ),
        child: content,
      ),
    );
  }
}
