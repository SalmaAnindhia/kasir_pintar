import 'package:flutter/material.dart';
import '../tokens/design_tokens.dart';

/// Komponen input teks standar: label + border + placeholder.
class AppInput extends StatelessWidget {
  final String label;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final Widget? suffix;
  final TextInputType? keyboardType;
  final int? maxLines;
  final double? height;
  final FocusNode? focusNode;

  const AppInput({
    super.key,
    required this.label,
    this.controller,
    this.validator,
    this.suffix,
    this.keyboardType,
    this.maxLines = 1,
    this.height,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? DesignTokens.inputHeight,
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: DesignTokens.bodySmall.copyWith(color: DesignTokens.inputLabel),
          hintStyle: DesignTokens.bodySmall.copyWith(color: DesignTokens.textAssistive),
          filled: true,
          fillColor: DesignTokens.inputFill,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
            borderSide: BorderSide(color: DesignTokens.inputBorder),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
            borderSide: BorderSide(color: DesignTokens.inputBorder),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
            borderSide: BorderSide(color: DesignTokens.inputBorderFocused, width: 2),
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 0),
          suffixIcon: suffix,
        ),
        validator: validator,
      ),
    );
  }
}

/// Input khusus password (toggles visibilitas + tombol tampilkan sandi).
class AppPasswordInput extends StatelessWidget {
  final String label;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final bool obscureText;

  const AppPasswordInput({
    super.key,
    required this.label,
    this.controller,
    this.validator,
    this.focusNode,
    this.obscureText = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: DesignTokens.inputHeight,
      child: TextFormField(
        focusNode: focusNode,
        controller: controller,
        obscureText: obscureText,
        keyboardType: TextInputType.visiblePassword,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: DesignTokens.bodySmall.copyWith(color: DesignTokens.inputLabel),
          hintStyle: DesignTokens.bodySmall.copyWith(color: DesignTokens.textAssistive),
          filled: true,
          fillColor: DesignTokens.inputFill,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
            borderSide: BorderSide(color: DesignTokens.inputBorder),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
            borderSide: BorderSide(color: DesignTokens.inputBorder),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
            borderSide: BorderSide(color: DesignTokens.inputBorderFocused, width: 2),
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 0),
          suffixIcon: IconButton(
            icon: Icon(
              obscureText ? Icons.visibility_off : Icons.visibility,
              size: 18,
              color: DesignTokens.textAssistive,
            ),
            onPressed: () {},
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ),
        validator: validator,
      ),
    );
  }
}
