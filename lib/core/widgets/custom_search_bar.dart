import 'package:flutter/material.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({
    super.key,
    required this.hint,
    this.onChanged,
    this.controller,
    this.suffixIcon,
    this.filled,
    this.fillColor,
    this.borderRadius,
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 12,
      vertical: 14,
    ),
    this.prefixIconPadding,
  });

  final String hint;
  final void Function(String)? onChanged;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final bool? filled;
  final Color? fillColor;
  final double? borderRadius;
  final EdgeInsetsGeometry contentPadding;
  final EdgeInsetsGeometry? prefixIconPadding;

  @override
  Widget build(BuildContext context) {
    final Widget prefixIcon = prefixIconPadding != null
        ? Padding(
            padding: prefixIconPadding!,
            child: const Icon(Icons.search, size: 22),
          )
        : const Icon(Icons.search, size: 22);

    return TextField(
      controller: controller,
      cursorHeight: 20,
      onChanged: onChanged,
      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: prefixIcon,
        prefixIconConstraints: const BoxConstraints(minWidth: 40, minHeight: 0),
        suffixIcon: suffixIcon,
        filled: filled,
        fillColor: fillColor,
        border: borderRadius != null
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius!),
                borderSide: BorderSide.none,
              )
            : null,
        contentPadding: contentPadding,
      ),
    );
  }
}
