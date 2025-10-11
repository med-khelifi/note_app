import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:note/controllers/onboarding_screen_controller.dart';
import 'package:note/core/assets/assets_manager.dart';
import 'package:note/core/assets/fonts_names_manager.dart';
import 'package:note/core/resources/colors/colors_manager.dart';
import 'package:note/core/resources/strings/strings_manager.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late OnboardingScreenController _controller;
  @override
  void initState() {
    super.initState();
    _controller = OnboardingScreenController(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ColoredBox(
          color: ColorsManager.whiteColor,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 50.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SizedBox(height: 60.h),
                Image.asset(
                  AssetsManager.rafikiJPG,
                  height: 231.h,
                  width: 282.w,
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      StringsManager.onboardingScreenTitle,
                      style: TextStyle(
                        color: ColorsManager.blackColor,
                        fontFamily: FontsNamesManager.otama_ep,
                        fontSize: 48.sp,
                      ),
                    ),
                    Text(
                      StringsManager.onboardingScreenSubtitle,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: ColorsManager.lightGreyColor,
                        fontFamily: FontsNamesManager.roboto,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 40.h),
                    MaterialButton(
                      height: 75.h,
                      minWidth: 75.w,
                      onPressed: _controller.onButtonPressed,
                      color: ColorsManager.mainGreenColor,
                      shape: CircleBorder(),
                      child: Icon(
                        Icons.arrow_forward_ios,
                        color: ColorsManager.whiteColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
