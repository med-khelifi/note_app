import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:note/controllers/home_screen_controller.dart';
import 'package:note/core/assets/fonts_names_manager.dart';
import 'package:note/core/models/note.dart';
import 'package:note/core/resources/colors/colors_manager.dart';
import 'package:note/core/resources/strings/strings_manager.dart';
import 'package:note/screens/home/widgets/add_your_first_note_body.dart';
import 'package:note/screens/home/widgets/notes_info_grid_view.dart';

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
    _controller = HomeScreenController();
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
        onPressed: () => _controller.onFloatingButtonClicked(context),
        color: ColorsManager.mainGreenColor,
        shape: CircleBorder(),
        child: Icon(Icons.add, color: ColorsManager.whiteColor, size: 40.r),
      ),
      body: StreamBuilder<List<Note?>>(
        stream: _controller.notesListStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (!snapshot.hasData) {
            return Center(
              child: Text(
                "Error : No Data",
                style: TextStyle(
                  color: ColorsManager.mainGreenColor,
                  fontFamily: FontsNamesManager.otama_ep,
                  fontSize: 30.sp,
                ),
              ),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error : ${snapshot.error}",
                style: TextStyle(
                  color: ColorsManager.mainGreenColor,
                  fontFamily: FontsNamesManager.otama_ep,
                  fontSize: 30.sp,
                ),
              ),
            );
          } else if (snapshot.data!.isEmpty) {
            return AddYourFirstNoteBody();
          } else {
            return NotesInfoGridView(
              list: snapshot.data!,
              onTap: _controller.onNoteTapped,
              onDoneButtonTapped: _controller.onDoneButtonClicked, 
              onLongPress: _controller.onNoteLongPressed,
            );
          }
        },
      ),
    );
  }
}
