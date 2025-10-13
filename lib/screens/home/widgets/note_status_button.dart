import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:note/core/assets/fonts_names_manager.dart';
import 'package:note/core/resources/colors/colors_manager.dart';

class NoteStatusButton extends StatelessWidget {
  const NoteStatusButton({
    super.key,
    this.isDone = true,
    required this.onPressed,
    this.doneLabel,
    this.notDoneLabel,
  });
  final bool isDone;
  final String? doneLabel;
  final String? notDoneLabel;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      iconAlignment: IconAlignment.end,
      onPressed: onPressed,
      label: Text(
        isDone ? doneLabel ?? "done" : notDoneLabel ?? "not done",
        style: TextStyle(
          fontFamily: FontsNamesManager.otama_ep,
          fontSize: 12.sp,
          color: ColorsManager.whiteColor,
        ),
      ),
      icon: Icon(
        isDone ? CupertinoIcons.check_mark_circled_solid : 
        Icons.close_sharp,
      ),
      style: ElevatedButton.styleFrom(
        iconColor: isDone
            ? ColorsManager.doneIconColorColor
            : ColorsManager.notDoneIconColor,
        iconSize: 20.r,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10.r),
        ),
        elevation: 0,
        backgroundColor:isDone ? ColorsManager.doneColorColor : ColorsManager.notDoneColor,
        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 3.h),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
