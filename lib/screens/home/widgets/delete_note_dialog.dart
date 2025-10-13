import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:note/core/assets/fonts_names_manager.dart';
import 'package:note/core/resources/colors/colors_manager.dart';
import 'package:note/core/resources/strings/strings_manager.dart';

class DeleteNoteDialog {
  static void show(
    BuildContext context, {
    required void Function(BuildContext context) onClosePressed,
    required void Function(BuildContext context) onDeletePressed,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 10.w),
          decoration: BoxDecoration(
            color: ColorsManager.whiteColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              topRight: Radius.circular(16.r),
            ),
            boxShadow: [
              BoxShadow(
                color: ColorsManager.blackColor,
                blurRadius: 10.r,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.only(bottom: 10.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(10.w, 10.h, 10.w, 0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Spacer(),
                      Text(
                        "Delete note ?",
                        style: TextStyle(
                          color: ColorsManager.blackColor,
                          fontFamily: FontsNamesManager.roboto,
                          fontSize: 22.sp,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorsManager.moreLightGreyColor,
                          iconSize: 16.r,
                        ),
                        onPressed: () => onClosePressed(context),
                        icon: Icon(
                          Icons.close,
                          color: ColorsManager.lightGreyColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () => onDeletePressed(context),
                      icon: Icon(
                        CupertinoIcons.delete,
                        color: ColorsManager.redColor,
                        size: 32.sp,
                      ),
                    ),
                    Text(
                      StringsManager.delete,
                      style: TextStyle(
                        color: ColorsManager.lightGreyColor,
                        fontFamily: FontsNamesManager.roboto,
                        fontSize: 15.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
