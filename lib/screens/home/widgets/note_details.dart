import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:note/core/assets/fonts_names_manager.dart';
import 'package:note/core/models/note.dart';
import 'package:note/core/resources/colors/colors_manager.dart';
import 'package:note/screens/home/widgets/note_info_index_icon.dart';
import 'package:note/screens/home/widgets/note_status_button.dart';
import 'package:intl/intl.dart';

class NoteDetails extends StatelessWidget {
  const NoteDetails({
    super.key,
    required this.noteModel,
    required this.index,
    required this.onDoneButtonPressed,
    required this.onTap,
    required this.onLongPress,
  });

  final Note? noteModel;
  final int index;
  final VoidCallback onDoneButtonPressed;
  final void Function(BuildContext context, int noteKey) onTap;
  final void Function(BuildContext context, int noteKey) onLongPress;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onLongPress: () => onLongPress(context, noteModel!.id),
      onTap: () => onTap(context, noteModel!.id),
      child: Container(
        padding: EdgeInsets.fromLTRB(10.w, 10.h, 10.w, 10.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14.r),
          color: ColorsManager.mainGreenColor,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // === Header row ===
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NoteInfoIndexIcon(text: index.toString()),
                SizedBox(width: 8.w),
                Expanded(
                  child: Column(
                    //mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      NoteStatusButton(
                        onPressed: onDoneButtonPressed,
                        isDone: noteModel!.isDone,
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        noteModel?.creationTime != null
                            ? DateFormat(
                                'd, MMMM, yyyy\nHH:mm',
                              ).format(noteModel!.creationTime)
                            : "00:00",
                        textAlign: TextAlign.right,
                        maxLines: 2,
                        softWrap: true,
                        style: TextStyle(
                          fontFamily: FontsNamesManager.roboto,
                          fontSize: 10.sp,
                          color: ColorsManager.whiteColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 8.h),

            // === Note Title ===
            Text(
              noteModel?.title ?? "....",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: FontsNamesManager.otama_ep,
                fontSize: 22.sp,
                color: ColorsManager.whiteColor,
              ),
            ),
            SizedBox(height: 4.h),
            // === Note Content ===
            Expanded(
              child: Text(
                noteModel?.content ?? "....",
                maxLines: 2,
                //softWrap: true,
                overflow: TextOverflow.ellipsis,

                style: TextStyle(
                  height: 1.2.h,
                  fontFamily: FontsNamesManager.otama_ep,
                  fontSize: 10.sp,
                  color: ColorsManager.whiteColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
