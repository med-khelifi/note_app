import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:note/core/models/note.dart';
import 'package:note/screens/home/widgets/note_details.dart';

class NotesInfoGridView extends StatelessWidget {
  const NotesInfoGridView({
    super.key,
    required this.list,
    required this.onTap,
    required this.onDoneButtonTapped,
    required this.onLongPress,
  });
  final List<Note?> list;
  final void Function(BuildContext context, int noteKey) onTap;
  final void Function(BuildContext context, int noteKey) onLongPress;
  final void Function(int noteKey, bool status) onDoneButtonTapped;
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 9.h,
        crossAxisSpacing: 11.h,
      ),
      itemCount: list.length,
      itemBuilder: (BuildContext context, int index) => NoteDetails(
        noteModel: list[index],
        index: index + 1,
        onDoneButtonPressed: () =>
            onDoneButtonTapped(list[index]!.id, list[index]!.isDone),
        onTap: onTap,
        onLongPress: onLongPress,
      ),
    );
  }
}
