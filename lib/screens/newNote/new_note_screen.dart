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
  void initState() {
    super.initState();
    _controller = NewNoteScreenController(context);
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
      ),
      body: Column(
        children: [
          TextField(
            decoration: InputDecoration(hintText: "Title", border: null),
          ),
        ],
      ),
    );
  }
}
