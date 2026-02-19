import 'package:afrifanom_app/utils/app_images/app_images.dart';
import 'package:flutter/material.dart';

class SideImage extends StatelessWidget {
  const SideImage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return SizedBox(
      width: screenSize.width * 0.5,
      height: screenSize.height,
      child: Image.asset(AppImages.blackUser, fit: BoxFit.fill),
    );
  }
}
