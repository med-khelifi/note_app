import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:note/controllers/new_note_screen_controller.dart';
import 'package:note/core/assets/fonts_names_manager.dart';
import 'package:note/core/resources/colors/colors_manager.dart';
import 'package:note/core/resources/strings/strings_manager.dart';

class NewNoteScreen extends StatefulWidget {
  const NewNoteScreen({super.key});

  @override
  State<NewNoteScreen> createState() => _NewNoteScreenState();
}

class _NewNoteScreenState extends State<NewNoteScreen> {
  late NewNoteScreenController _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    OpenMode mode = ModalRoute.of(context)?.settings.arguments as OpenMode;
    _controller = NewNoteScreenController(context, mode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 100.w,
        leading: Padding(
          padding: EdgeInsets.only(left: 25.w),
          child: InkWell(
            onTap: _controller.pop,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.arrow_back_ios, color: ColorsManager.mainGreenColor),
                Text(
                  StringsManager.back,
                  style: TextStyle(
                    color: ColorsManager.mainGreenColor,
                    fontFamily: FontsNamesManager.otama_ep,
                    fontSize: 20.sp,
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: MaterialButton(
              padding: EdgeInsets.all(10),
              onPressed: _controller.onCheckIconPressed,
              color: ColorsManager.mainGreenColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(12),
              ),
              minWidth: 36.w,
              height: 36.h,
              child: Icon(
                CupertinoIcons.check_mark_circled,
                color: ColorsManager.whiteColor,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Form(
          child: Column(
            children: [
              TextFormField(
                controller: _controller.titleTextEditingController,
                maxLines: 1,
                style: TextStyle(
                  color: ColorsManager.blackColor,
                  fontSize: 48.sp,
                  fontFamily: FontsNamesManager.otama_ep,
                ),
                decoration: InputDecoration(
                  hintText: StringsManager.kTitle,
                  border: InputBorder.none,
                  hintStyle: TextStyle(
                    color: ColorsManager.lightGreyColor,
                    fontSize: 48.sp,
                    fontFamily: FontsNamesManager.otama_ep,
                  ),
                ),
              ),
              Expanded(
                child: TextFormField(
                  controller: _controller.contentTextEditingController,
                  maxLines: null,
                  style: TextStyle(
                    color: ColorsManager.blackColor,
                    fontSize: 20.sp,
                    fontFamily: FontsNamesManager.otama_ep,
                  ),
                  decoration: InputDecoration(
                    hintText: StringsManager.kTypeSomething,
                    border: InputBorder.none,
                    hintStyle: TextStyle(
                      color: ColorsManager.lightGreyColor,
                      fontSize: 20.sp,
                      fontFamily: FontsNamesManager.otama_ep,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
