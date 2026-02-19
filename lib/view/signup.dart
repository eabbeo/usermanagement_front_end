import 'package:afrifanom_app/utils/app_colors/app_colors.dart';
import 'package:afrifanom_app/utils/components/custom_buttons/custom_active_button.dart';
import 'package:afrifanom_app/utils/components/custom_textformfields/custom_email_textformfield.dart';
import 'package:afrifanom_app/utils/components/custom_textformfields/custom_password_text_form_field.dart';
import 'package:afrifanom_app/utils/components/custom_textformfields/custom_phone_number_textform_field.dart';
import 'package:afrifanom_app/utils/components/custom_textformfields/custom_text_form_field.dart';
import 'package:afrifanom_app/utils/components/loading_indicator/loading_indicator.dart';
import 'package:afrifanom_app/utils/custom_container/custom_container.dart';
import 'package:afrifanom_app/utils/custom_toast/error_toast.dart';
import 'package:afrifanom_app/utils/responsive/responsive.dart';
import 'package:afrifanom_app/utils/widgets/side_image.dart';
import 'package:afrifanom_app/view-model/signup_provider.dart';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  TextEditingController fullname = TextEditingController();
  final signinKey = GlobalKey<FormState>();
  TextEditingController contact = TextEditingController();
  CountryCode? countryCode;

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    confirmPassword.dispose();
    fullname.dispose();
    contact.dispose();
    countryCode = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return Scaffold(
      body: SizedBox.expand(
        child: Form(
          key: signinKey,
          child: isDesktop
              ? Row(children: [SideImage(), signinWidget()])
              : signinWidget(),
        ),
      ),
    );
  }

  //sign in widget
  Widget signinWidget() {
    final screenSize = MediaQuery.of(context).size;
    final isDesktop = Responsive.isDesktop(context);
    final signupData = Provider.of<SignupProvider>(context);

    return CustomContainer(
      containerColor: AppColors().whiteColor,
      containerWidth: isDesktop ? screenSize.width * 0.5 : screenSize.width,
      containerHeight: screenSize.height,
      conntainerborderColor: AppColors().whiteColor,
      containerBorderRadius: 0,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: SizedBox(
              width: 400,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 100),
                  Text(
                    'Create a new account',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.left,
                  ),
                  SizedBox(height: 32),
                  Text('Fullname'),
                  SizedBox(height: 6),
                  CustomTextFormField(
                    controller: fullname,
                    hintText: 'Enter full name',
                    validatorMsg: 'Enter full name',
                  ),
                  SizedBox(height: 16),

                  Text('Contact'),

                  SizedBox(height: 6),
                  CustomPhoneNumberTextformField(
                    contact: contact,
                    countryCode: countryCode,
                  ),
                  SizedBox(height: 16),

                  Text('Email'),
                  SizedBox(height: 6),

                  CustomEmailTextFormField(
                    controller: email,
                    hintText: 'Enter email',
                    validatorMsg: 'Enter email',
                  ),
                  SizedBox(height: 16),

                  Text('Password'),
                  SizedBox(height: 6),

                  CustomPasswordTextFormField(
                    hintText: 'Enter password',
                    controller: password,
                    validatorMsg: 'Enter password',
                  ),
                  SizedBox(height: 16),
                  Text('Confirm Password'),
                  SizedBox(height: 6),
                  CustomPasswordTextFormField(
                    hintText: 'Retype password',
                    controller: confirmPassword,
                    validatorMsg: 'Retype password',
                  ),
                  SizedBox(height: 24),
                  signupData.isLoading
                      ? LoadingIndicator()
                      : ActiveButton(
                          buttonText: 'Create account',
                          keyText: signinKey,

                          onPressed: () {
                            if (signinKey.currentState!.validate()) {
                              if (password.text != confirmPassword.text) {
                                errorToast(
                                  context,
                                  'Error',
                                  'Passwords do not match',
                                  AppColors().redColor,
                                  FontAwesomeIcons.ban,
                                );

                                return;
                              }
                              //passing data to the signup provider

                              signupData.userContact =
                                  "${countryCode?.dialCode ?? "+233"}${contact.text}";
                              signupData.userEmail = email.text;
                              signupData.userFullname = fullname.text;
                              signupData.userPassword = password.text;

                              //calling the signup function
                              signupData.signupUser(context);
                            }
                            return;
                          },
                        ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
