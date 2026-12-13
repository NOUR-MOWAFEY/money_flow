import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:money_flow/core/constants/app_palette.dart';

class CustomTextFormFiled extends StatelessWidget {
  const CustomTextFormFiled({
    super.key,
    this.isEnabled = true,
    this.title,
    this.hintText,
    this.border = 20,
    this.padding,
    this.borderColor,
    this.onTap,
    this.controller,
    this.icon,
    this.showPrefixIcon = true,
    this.centerText = true,
    this.keyboardType,
    this.showCursor = false,
    this.isNormalTextField = false,
    this.formatter,
    this.validator,
    this.focusNode,
    this.maxLines,
    this.onChanged,
    this.textInputAction,
    this.maxLength,
    this.maxLengthEnforcement,
    this.autofocus = false,
  });

  final void Function(String)? onChanged;

  final bool isEnabled;
  final String? title;
  final String? hintText;
  final double border;
  final EdgeInsetsGeometry? padding;
  final Color? borderColor;
  final void Function()? onTap;
  final TextEditingController? controller;
  final IconData? icon;
  final bool showPrefixIcon;
  final bool centerText;
  final TextInputType? keyboardType;
  final bool showCursor;
  final bool isNormalTextField;
  final List<TextInputFormatter>? formatter;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final int? maxLines;
  final TextInputAction? textInputAction;
  final int? maxLength;
  final MaxLengthEnforcement? maxLengthEnforcement;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: TextFormField(
        autofocus: autofocus,
        focusNode: focusNode,
        maxLength: maxLength,

        textInputAction: textInputAction,

        maxLengthEnforcement:
            maxLengthEnforcement ??
            (maxLength != null
                ? MaxLengthEnforcement.enforced
                : MaxLengthEnforcement.none),

        minLines: 1,
        maxLines: maxLines ?? 2,

        buildCounter: (
          context, {
          required currentLength,
          required isFocused,
          required maxLength,
        }) => null,

        validator: validator,

        onChanged: onChanged,

        showCursor: showCursor,

        cursorColor: Theme.of(context).primaryColor,

        cursorHeight: 20,

        controller: controller,

        autovalidateMode: .onUserInteraction,

        style: isNormalTextField
            ? TextStyle(
                color: context.palette.text,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              )
            : TextStyle(
                color: context.palette.text,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),

        textAlign: centerText ? TextAlign.center : TextAlign.start,

        enabled: isEnabled,

        keyboardType: keyboardType,

        inputFormatters: formatter,

        decoration: InputDecoration(
          contentPadding: padding ?? const EdgeInsets.symmetric(vertical: 20),
          alignLabelWithHint: false,

          prefixIcon: showPrefixIcon
              ? Container(
                  padding: const EdgeInsetsDirectional.only(start: 20, end: 8),
                  child: Icon(icon, color: context.palette.icon),
                )
              : null,

          fillColor: context.palette.surface,
          filled: true,

          hintText: hintText,
          hintStyle: isNormalTextField
              ? TextStyle(
                  color: context.palette.textMuted,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                )
              : null,

          labelText: title,
          labelStyle: TextStyle(
            color: context.palette.textSecondary,
            fontSize: isNormalTextField ? 16 : 14,
            fontWeight: isNormalTextField ? FontWeight.w600 : FontWeight.bold,
          ),

          border: _borderBuilder(),
          enabledBorder: _borderBuilder(),
          focusedBorder: _borderBuilder(),
          disabledBorder: _borderBuilder(),
        ),
      ),
    );
  }

  OutlineInputBorder _borderBuilder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(border),
      borderSide: const BorderSide(color: Colors.transparent),
    );
  }
}
