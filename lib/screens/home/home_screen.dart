import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:note/controllers/home_screen_controller.dart';
import 'package:note/core/assets/assets_manager.dart';
import 'package:note/core/assets/fonts_names_manager.dart';
import 'package:note/core/resources/colors/colors_manager.dart';
import 'package:note/core/resources/strings/strings_manager.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeScreenController _controller;
  @override
  void initState() {
    super.initState();
    _controller = HomeScreenController(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 100.w,
        leading: Padding(
          padding: EdgeInsets.only(left: 25.w),
          child: Text(
            StringsManager.notes,
            style: TextStyle(
              color: ColorsManager.mainGreenColor,
              fontFamily: FontsNamesManager.otama_ep,
              fontSize: 30.sp,
            ),
          ),
        ),
      ),
      floatingActionButton: MaterialButton(
        height: 70.h,
        minWidth: 70.w,
        onPressed: _controller.onFloatingButtonClicked,
        color: ColorsManager.mainGreenColor,
        shape: CircleBorder(),
        child: Icon(Icons.add, color: ColorsManager.whiteColor, size: 40.r),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Spacer(flex: 2),
            Image(image: AssetImage(AssetsManager.rafikiJPG)),
            Text(
              StringsManager.createUFstNote,
              style: TextStyle(
                color: ColorsManager.blackColor,
                fontFamily: FontsNamesManager.otama_ep,
                fontSize: 20.sp,
              ),
            ),
            Spacer(flex: 3),
          ],
        ),
      ),
    );
  }
}
