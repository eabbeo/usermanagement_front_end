import 'package:afrifanom_app/utils/app_colors/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.validatorMsg,
    this.suffix,
  });
  final TextEditingController controller;
  final String hintText;
  final String validatorMsg;
  final Widget? suffix;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: AppColors().primaryColor,
      textInputAction: TextInputAction.next,
      maxLines: 1,
      decoration: InputDecoration(
        // contentPadding: contentCustomPaddings,
        filled: true,
        fillColor: Colors.white,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        hintText: widget.hintText,
        hintStyle: TextStyle(fontSize: 14, color: Colors.grey.shade300),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: AppColors().primaryColor),
        ),
        suffixIcon: widget.suffix,
      ),
      controller: widget.controller,
      keyboardType: TextInputType.emailAddress,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return widget.validatorMsg;
        }
        return null;
      },
    );
  }
}
