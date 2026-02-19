import 'package:afrifanom_app/utils/app_colors/app_colors.dart';
import 'package:afrifanom_app/utils/app_images/app_images.dart';
import 'package:afrifanom_app/utils/components/custom_buttons/custom_active_button.dart';
import 'package:afrifanom_app/utils/components/custom_textformfields/custom_email_textformfield.dart';
import 'package:afrifanom_app/utils/components/custom_textformfields/custom_password_text_form_field.dart';
import 'package:afrifanom_app/utils/components/loading_indicator/loading_indicator.dart';
import 'package:afrifanom_app/utils/custom_container/custom_container.dart';
import 'package:afrifanom_app/utils/responsive/responsive.dart';
import 'package:afrifanom_app/utils/widgets/side_image.dart';
import 'package:afrifanom_app/view-model/login_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  final signinKey = GlobalKey<FormState>();
  @override
  @override
  void dispose() {
    email.dispose();
    password.dispose();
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
    final loginData = Provider.of<LoginProvider>(context);

    return CustomContainer(
      containerColor: AppColors().whiteColor,
      containerWidth: isDesktop ? screenSize.width * 0.5 : screenSize.width,
      containerHeight: screenSize.height,
      conntainerborderColor: AppColors().whiteColor,
      containerBorderRadius: 0,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Center(
          child: SizedBox(
            width: 400,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(
                    AppImages.afrifanomLogo,
                    width: 174.3,
                    height: 57.75,
                  ),
                ),
                SizedBox(height: 32),
                Center(
                  child: Text(
                    'Welcome to Afrifanom Users Portal',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),

                    textAlign: TextAlign.center,
                  ),
                ),

                SizedBox(height: 32),
                Text('Email'),
                SizedBox(height: 6),
                CustomEmailTextFormField(
                  controller: email,
                  hintText: 'Enter email',
                  validatorMsg: 'Enter email',
                ),
                SizedBox(height: 24),
                Text('Password'),
                SizedBox(height: 6),
                CustomPasswordTextFormField(
                  hintText: 'Enter password',
                  controller: password,
                  validatorMsg: 'Enter password',
                ),
                SizedBox(height: 16),
                GestureDetector(
                  onTap: () {},

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [Text('Forgotten Password?')],
                  ),
                ),
                SizedBox(height: 24),
                loginData.isLoading
                    ? LoadingIndicator()
                    : ActiveButton(
                        buttonText: 'Sign in',
                        keyText: signinKey,
                        onPressed: () {
                          // sign in post request
                          loginData.email = email.text.trim();
                          loginData.password = password.text.trim();
                          loginData.authenticateUser(context);
                          //
                          email.text = '';
                          password.text = '';
                        },
                      ),
                SizedBox(height: 24),

                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, './signUp'),
                  child: Center(
                    child: Text(
                      'Create an account',
                      //  style: plusJakartaSans(Colors.grey),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
