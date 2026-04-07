import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum AppButtonVariant { primary, secondary, outline, ghost, danger }
enum AppButtonSize { sm, md, lg }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final IconData? leftIcon;
  final bool loading;
  final bool fullWidth;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.md,
    this.leftIcon,
    this.loading = false,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final height = size == AppButtonSize.sm ? 40.0 : size == AppButtonSize.lg ? 56.0 : 48.0;
    final fontSize = size == AppButtonSize.sm ? 14.0 : 16.0;
    final padding = size == AppButtonSize.sm
        ? const EdgeInsets.symmetric(horizontal: 16)
        : const EdgeInsets.symmetric(horizontal: 24);

    Widget child = loading
        ? SizedBox(
            width: 20, height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: variant == AppButtonVariant.primary ? Colors.white : AppColors.primary,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (leftIcon != null) ...[
                Icon(leftIcon, size: fontSize + 2),
                const SizedBox(width: 8),
              ],
              Text(label, style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w600)),
            ],
          );

    ButtonStyle style;
    switch (variant) {
      case AppButtonVariant.secondary:
        style = ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary.withValues(alpha: 0.1),
          foregroundColor: AppColors.primary,
          elevation: 0,
          minimumSize: Size(fullWidth ? double.infinity : 0, height),
          padding: padding,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        );
      case AppButtonVariant.outline:
        style = OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary),
          minimumSize: Size(fullWidth ? double.infinity : 0, height),
          padding: padding,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        );
      case AppButtonVariant.ghost:
        style = TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          minimumSize: Size(fullWidth ? double.infinity : 0, height),
          padding: padding,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        );
      case AppButtonVariant.danger:
        style = ElevatedButton.styleFrom(
          backgroundColor: AppColors.error,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: Size(fullWidth ? double.infinity : 0, height),
          padding: padding,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        );
      case AppButtonVariant.primary:
      default:
        style = ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 2,
          shadowColor: AppColors.primary.withValues(alpha: 0.4),
          minimumSize: Size(fullWidth ? double.infinity : 0, height),
          padding: padding,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        );
    }

    if (variant == AppButtonVariant.outline) {
      return SizedBox(
        width: fullWidth ? double.infinity : null,
        child: OutlinedButton(onPressed: loading ? null : onPressed, style: style, child: child),
      );
    }
    if (variant == AppButtonVariant.ghost) {
      return SizedBox(
        width: fullWidth ? double.infinity : null,
        child: TextButton(onPressed: loading ? null : onPressed, style: style, child: child),
      );
    }
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      child: ElevatedButton(onPressed: loading ? null : onPressed, style: style, child: child),
    );
  }
}
