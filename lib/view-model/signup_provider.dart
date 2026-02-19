import 'dart:convert';

import 'package:afrifanom_app/models/error_data_model.dart';
import 'package:afrifanom_app/utils/app_colors/app_colors.dart';
import 'package:afrifanom_app/utils/custom_toast/error_toast.dart';
import 'package:afrifanom_app/utils/custom_toast/success_toast.dart';
import 'package:afrifanom_app/utils/network/api_calls.dart';
import 'package:afrifanom_app/utils/network/network.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SignupProvider extends ChangeNotifier {
  bool isLoading = false;

  String _userContact = '';
  String _userEmail = '';
  String _userFullname = '';
  String _userPassword = '';

  String get userContact => _userContact;
  String get userEmail => _userEmail;
  String get userFullname => _userFullname;
  String get userPassword => _userPassword;

  set userContact(String newUserContact) {
    _userContact = newUserContact;
    notifyListeners();
  }

  set userEmail(String newUserEmail) {
    _userEmail = newUserEmail;
    notifyListeners();
  }

  set userFullname(String newUserFullname) {
    _userFullname = newUserFullname;
    notifyListeners();
  }

  set userPassword(String newUserPassword) {
    _userPassword = newUserPassword;
    notifyListeners();
  }

  // Error data model instance
  // This will hold error messages for user and developer
  ErrorDataModel errorDataModel = ErrorDataModel(userMsg: '', devMsg: '');

  //sign up request
  Future<void> signupUser(context) async {
    // Sign up data map
    Map<String, dynamic> signupData = {
      "UserContact": _userContact,
      "UserEmail": _userEmail,
      "UserFullname": _userFullname,
      "UserPassword": _userPassword,
    };

    isLoading = true;
    notifyListeners();

    try {
      final apiService = ApiService(baseUrl: baseUlr);
      final postResponse = await apiService.postRequest(
        signUpLink,
        signupData,
        null,
      );

      if (postResponse != null && postResponse.statusCode == 200) {
        // Handle successful sign up
        isLoading = false;
        notifyListeners();
        var data = json.decode(postResponse.body);
        // Assuming the response contains a success message or similar
        successToast(
          context,
          'Success',
          data['Success'],
          AppColors().greenColor,
          FontAwesomeIcons.circleCheck,
        );

        Navigator.pop(context);
      } else {
        // Handle error response
        errorDataModel = ErrorDataModel.fromRawJson(postResponse!.body);
        errorToast(
          context,
          'Error',
          errorDataModel.userMsg,
          AppColors().redColor,
          FontAwesomeIcons.ban,
        );
        isLoading = false;
        notifyListeners();
        // Show error message
      }
    } catch (e) {
      isLoading = false;
      notifyListeners();
      errorToast(
        context,
        e.toString(),
        'Something went wrong',
        AppColors().redColor,

        FontAwesomeIcons.ban,
      );
    }
  }

  // Method to clear all fields
  void clearFields() {
    _userContact = '';
    _userEmail = '';
    _userFullname = '';
    _userPassword = '';
    notifyListeners();
  }
}
