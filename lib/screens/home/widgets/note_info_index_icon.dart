import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:note/core/assets/assets_manager.dart';
import 'package:note/core/assets/fonts_names_manager.dart';
import 'package:note/core/resources/colors/colors_manager.dart';

class NoteInfoIndexIcon extends StatelessWidget {
  const NoteInfoIndexIcon({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SvgPicture.asset(
          AssetsManager.noteInfoNumBack,
          width: 50.w,
          height: 50.h,
        ),
        Text(
          text,
          style: TextStyle(
            fontFamily: FontsNamesManager.otama_ep,
            fontSize: 18.sp,
            color: ColorsManager.whiteColor,
          ),
        ),
      ],
    );
  }
}
