import 'package:afrifanom_app/utils/app_colors/app_colors.dart';
import 'package:afrifanom_app/utils/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

import 'package:fl_country_code_picker/fl_country_code_picker.dart';

// ignore: must_be_immutable
class CustomPhoneNumberTextformField extends StatefulWidget {
  CustomPhoneNumberTextformField({
    super.key,
    required this.contact,
    required this.countryCode,
  });
  CountryCode? countryCode;
  final TextEditingController contact;

  @override
  State<CustomPhoneNumberTextformField> createState() =>
      _CustomPhoneNumberTextformFieldState();
}

class _CustomPhoneNumberTextformFieldState
    extends State<CustomPhoneNumberTextformField> {
  var countryPicker = const FlCountryCodePicker();
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      maxLines: 1,
      cursorColor: AppColors().primaryColor,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.allow(RegExp("[0-9]")),
      ],
      controller: widget.contact,
      decoration: InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.always,
        hintText: 'Enter phone number',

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
        labelStyle: TextStyle(color: Colors.grey.shade300),
        prefixIcon: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
          margin: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: (() async {
                  final code = await countryPicker.showPicker(context: context);

                  setState(() {
                    widget.countryCode = code;
                  });
                }),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    children: [
                      widget.countryCode != null
                          ? Image.asset(
                              widget.countryCode!.flagUri,
                              package: widget.countryCode!.flagImagePackage,
                              width: 30,
                            )
                          : SvgPicture.asset(
                              AppImages.ghanaFlagImage,
                              width: 30,
                            ),
                      const SizedBox(width: 5),
                      Text(widget.countryCode?.dialCode ?? "+233"),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Enter a valid phone number';
        }

        if (!RegExp(r"^[1-9]+").hasMatch(value)) {
          return 'Enter a valid number, number must not start with 0';
        }
        if (value.length > 15) {
          return 'Phone number length is not acceptable';
        }
        if (value.contains(RegExp("[a-zA-Z- .]"))) {
          return 'Contact can not contain aplhabets';
        }
        return null;
      },
    );
  }
}
