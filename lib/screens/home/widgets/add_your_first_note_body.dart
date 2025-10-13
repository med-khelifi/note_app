import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:note/core/assets/assets_manager.dart';
import 'package:note/core/assets/fonts_names_manager.dart';
import 'package:note/core/resources/colors/colors_manager.dart';
import 'package:note/core/resources/strings/strings_manager.dart';

class AddYourFirstNoteBody extends StatelessWidget {
  const AddYourFirstNoteBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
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
      );
  }
}