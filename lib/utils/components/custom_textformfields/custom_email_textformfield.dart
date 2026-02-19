import 'package:afrifanom_app/utils/app_colors/app_colors.dart';
import 'package:flutter/material.dart';

class CustomEmailTextFormField extends StatefulWidget {
  const CustomEmailTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.validatorMsg,
  });
  final TextEditingController controller;
  final String hintText;
  final String validatorMsg;

  @override
  State<CustomEmailTextFormField> createState() =>
      _CustomEmailTextFormFieldState();
}

class _CustomEmailTextFormFieldState extends State<CustomEmailTextFormField> {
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
        hintStyle: TextStyle(fontSize: 15, color: Colors.grey.shade300),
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
      ),
      controller: widget.controller,
      keyboardType: TextInputType.emailAddress,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return widget.validatorMsg;
        }
        if (!RegExp(
          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
        ).hasMatch(value)) {
          return 'Please enter a valid email ';
        }
        return null;
      },
      // onChanged: widget.onChange,
    );
  }
}
