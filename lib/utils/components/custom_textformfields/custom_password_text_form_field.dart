import 'package:afrifanom_app/utils/app_colors/app_colors.dart';
import 'package:afrifanom_app/utils/app_images/app_images.dart';
import 'package:afrifanom_app/utils/reqular_expressions/regualar_expressions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class CustomPasswordTextFormField extends StatefulWidget {
  const CustomPasswordTextFormField({
    super.key,
    required this.hintText,
    required this.controller,
    required this.validatorMsg,
    this.onChange,
  });
  final String hintText;
  final TextEditingController controller;
  final String validatorMsg;
  final Function(String)? onChange;

  @override
  State<CustomPasswordTextFormField> createState() =>
      _CustomPasswordTextFormFieldState();
}

class _CustomPasswordTextFormFieldState
    extends State<CustomPasswordTextFormField> {
  FocusNode passwordFocusNode = FocusNode();
  bool isPasswordFieldFocused = false;
  //
  // Variables to hold the status of validation
  bool hasUppercase = false;
  bool hasLowercase = false;
  bool hasNumber = false;
  bool hasSpecialCharacter = false;
  bool hasMinLength = false;

  @override
  void initState() {
    super.initState();

    // Listen to the password field changes
    widget.controller.addListener(() {
      String password = widget.controller.text;
      setState(() {
        hasUppercase = password.contains(upperCase);
        hasLowercase = password.contains(lowerCase);
        hasNumber = password.contains(numberCase);
        hasSpecialCharacter = password.contains(specialCharacter);
        hasMinLength = password.length >= 6;
      });
    });

    passwordFocusNode.addListener(() {
      setState(() {
        isPasswordFieldFocused = passwordFocusNode.hasFocus;
      });
    });
  }

  bool isObscure = true;
  @override
  Widget build(BuildContext context) {
    final screenFullWidthSize = MediaQuery.of(context).size.width;
    return Column(
      children: [
        SizedBox(
          width: screenFullWidthSize,
          // height: f44,
          child: TextFormField(
            textInputAction: TextInputAction.next,
            focusNode: passwordFocusNode,
            obscureText: isObscure,
            cursorColor: AppColors().primaryColor,
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.allow(passwordSqlInjections),
              LengthLimitingTextInputFormatter(16),
            ],
            // maxLength: 6,
            decoration: InputDecoration(
              //contentPadding: contentCustomPaddings,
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
              suffixIcon: SizedBox(
                width: 10,
                child: InkWell(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: isObscure
                          ? SvgPicture.asset(AppImages.eyeOfflineImage)
                          : SvgPicture.asset(AppImages.eyeOnlineImage),
                    ),
                  ),
                  onTap: () {
                    // show password
                    setState(() {
                      isObscure = !isObscure;
                    });
                  },
                ),
              ),
            ),
            controller: widget.controller,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return widget.validatorMsg;
              }
              if (value.length < 6) {
                return 'Password must be at least 6 charactes';
              } else if (value.length > 16) {
                return 'Password length can\'t be more than 16';
              }
              return null;
            },
            onChanged: widget.onChange,
          ),
        ),
        SizedBox(width: 8),
        isPasswordFieldFocused
            ? Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      checkers('Uppercase', hasUppercase),
                      SizedBox(width: 4),
                      checkers('Lowercase', hasLowercase),
                      SizedBox(width: 4),
                      checkers('Number', hasNumber),
                    ],
                  ),
                  SizedBox(width: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      checkers('Special character', hasSpecialCharacter),
                      SizedBox(width: 4),
                      checkers('6 characters', hasMinLength),
                    ],
                  ),
                ],
              )
            : const SizedBox(),
      ],
    );
  }

  Container checkers(String checkName, bool isValid) {
    return Container(
      decoration: BoxDecoration(
        color: isValid ? AppColors().primaryColor : Colors.white,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 4.0),
        child: Row(
          children: [
            Text(
              checkName,
              style: TextStyle(
                color: isValid ? Colors.white : Colors.grey.shade300,
              ),
            ),
            SizedBox(width: 8),
            Icon(
              isValid ? Icons.check : Icons.close, // Show check or close icon
              size: 16,
              color: isValid ? Colors.white : Colors.grey.shade300,
            ),
          ],
        ),
      ),
    );
  }
}
