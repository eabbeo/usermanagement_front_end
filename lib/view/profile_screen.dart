import 'package:afrifanom_app/utils/app_colors/app_colors.dart';
import 'package:afrifanom_app/view-model/login_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors().whiteColor,
        appBar: AppBar(
          backgroundColor: AppColors().whiteColor,
          leading: SizedBox(),
          title: Text('Profile screen'),
          actions: [
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/login');
              },
              child: Icon(Icons.logout),
            ),
          ],
        ),
        body: Consumer<LoginProvider>(
          builder: (BuildContext context, userData, Widget? child) {
            return Center(
              child: Column(
                //mainAxisAlignment: .center,
                crossAxisAlignment: .center,
                children: [
                  Center(
                    child: CircleAvatar(
                      backgroundColor: Colors.grey.shade300,
                      radius: 30,
                      child: Icon(Icons.male),
                    ),
                  ),
                  SizedBox(height: 24),
                  BioData(
                    value: userData.userDataModel?.data.userFullname ?? '',
                    title: 'Fullname:',
                  ),
                  SizedBox(height: 6),
                  BioData(
                    value: userData.userDataModel?.data.userEmail ?? '',
                    title: 'Email:',
                  ),

                  SizedBox(height: 6),
                  BioData(
                    value: userData.userDataModel?.data.userContact ?? '',
                    title: 'Contact:',
                  ),

                  SizedBox(height: 6),
                  BioData(
                    value:
                        userData.userDataModel?.data.userCreatedAt.toString() ??
                        '',
                    title: 'Created at:',
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class BioData extends StatelessWidget {
  const BioData({super.key, required this.value, required this.title});
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .center,
      children: [
        Text(title),
        SizedBox(width: 4),
        Text(
          value.toString(),
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
