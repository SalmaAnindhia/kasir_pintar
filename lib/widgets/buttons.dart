import 'package:flutter/material.dart';
import '../tokens/design_tokens.dart';

/// Tombol utama berbentuk ElevatedButton dengan label + icon opsional.
class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color? color;
  final Color? textColor;
  final double? width;
  final bool fullWidth;
  final ButtonStyle? style;
  final TextStyle? textStyle;
  final double? radius;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.color,
    this.textColor,
    this.width,
    this.fullWidth = true,
    this.style,
    this.textStyle,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? (fullWidth ? double.infinity : null),
      height: DesignTokens.buttonHeight,
      child: ElevatedButton(
        onPressed: onPressed,
        style: style ??
            ElevatedButton.styleFrom(
              backgroundColor: color ?? DesignTokens.primary,
              foregroundColor: DesignTokens.textWhite,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(radius ?? DesignTokens.radiusMd),
              ),
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
        child: icon != null || !fullWidth
            ? Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: fullWidth
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: [
                  if (icon != null)
                    Padding(padding: EdgeInsetsDirectional.only(end: 8)),
                  Text(
                    label,
                    style: textStyle ??
                        TextStyle(color: textColor ?? DesignTokens.textWhite),
                    textAlign:
                        fullWidth ? TextAlign.center : TextAlign.start,
                  ),
                  if (icon != null)
                    Icon(icon, size: 18, color: textColor ?? DesignTokens.textWhite),
                ],
              )
            : Text(
                label,
                style: textStyle ??
                    TextStyle(color: textColor ?? DesignTokens.textWhite),
                textAlign:
                    fullWidth ? TextAlign.center : TextAlign.start,
              ),
      ),
    );
  }
}

/// Tombol ikon.
class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color? color;
  final double? size;
  final String? tooltip;

  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.color,
    this.size,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon, size: size, color: color ?? DesignTokens.textPrimary),
      onPressed: onPressed,
      tooltip: tooltip,
    );
  }
}

/// Tombol teks (untuk link-like action).
class AppTextButtonWidget extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color? color;
  final TextStyle? textStyle;
  final bool fullWidth;

  const AppTextButtonWidget({
    super.key,
    required this.label,
    required this.onPressed,
    this.color,
    this.textStyle,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      child: Container(
        height: DesignTokens.buttonHeight,
        decoration: BoxDecoration(
          color: color ?? DesignTokens.primaryContainer,
          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
        ),
        alignment: fullWidth ? Alignment.center : Alignment.centerLeft,
        child: Text(
          label,
          style: textStyle ??
              TextStyle(
                color: DesignTokens.primary,
                fontWeight: FontWeight.w600,
              ),
          textAlign: fullWidth ? TextAlign.center : TextAlign.start,
        ),
      ),
    );
  }
}
