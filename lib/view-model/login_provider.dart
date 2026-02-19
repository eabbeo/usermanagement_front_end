import 'package:afrifanom_app/models/error_data_model.dart';
import 'package:afrifanom_app/models/user_data_model.dart';
import 'package:afrifanom_app/utils/app_colors/app_colors.dart';
import 'package:afrifanom_app/utils/custom_toast/error_toast.dart';
import 'package:afrifanom_app/utils/network/api_calls.dart';
import 'package:afrifanom_app/utils/network/network.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class LoginProvider extends ChangeNotifier {
  bool isLoading = false;

  String _email = '';
  String _password = '';

  String get email => _email;
  String get password => _password;

  set email(String newEmail) {
    _email = newEmail;
    notifyListeners();
  }

  set password(String newPassword) {
    _password = newPassword;
    notifyListeners();
  }

  UserDataModel? userDataModel;
  ErrorDataModel errorDataModel = ErrorDataModel(userMsg: '', devMsg: '');

  //making a user sign in or login request
  Future<void> authenticateUser(context) async {
    //signi map data
    Map<String, dynamic> signinData = {
      "UserEmail": _email,
      "UserPassword": _password,
    };

    isLoading = true;
    notifyListeners();

    try {
      final apiService = ApiService(baseUrl: baseUlr);
      final postRespose = await apiService.postRequest(
        signinLink,
        signinData,
        null,
      );

      if (postRespose != null && postRespose.statusCode == 200) {
        userDataModel = UserDataModel.fromRawJson(postRespose.body);
        isLoading = false;
        notifyListeners();
        Navigator.pushNamed(context, './profile');

        notifyListeners();
      } else {
        errorDataModel = ErrorDataModel.fromRawJson(postRespose!.body);
        errorToast(
          context,
          'Error',
          errorDataModel.userMsg,
          AppColors().redColor,
          FontAwesomeIcons.ban,
        );
        isLoading = false;
        notifyListeners();
      }
      isLoading = false;
      notifyListeners();
    } catch (e) {
      errorToast(
        context,
        'Critical Error',
        'Something went wrong',
        AppColors().redColor,
        FontAwesomeIcons.ban,
      );
      //
    }
    isLoading = false;
    notifyListeners();
    //  return userDataModel!;
  }
}
