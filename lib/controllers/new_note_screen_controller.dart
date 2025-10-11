import 'package:flutter/widgets.dart';
import 'package:note/core/models/note.dart';
import 'package:note/screens/newNote/widgets/alert_bottom_sheet.dart';

enum OpenMode { eAddNew, eEdit }

class NewNoteScreenController {
  late TextEditingController titleTextEditingController;
  late TextEditingController contentTextEditingController;
  late GlobalKey<FormState> formKey;
  late BuildContext _context;
  late OpenMode _mode;
  NewNoteScreenController(BuildContext context, OpenMode mode) {
    _context = context;
    _mode = mode;
    titleTextEditingController = TextEditingController();
    contentTextEditingController = TextEditingController();
    formKey = GlobalKey();
  }
  void pop() {
    Navigator.pop(_context);
  }

  void onCheckIconPressed() {
    if (titleTextEditingController.text.isEmpty ||
        contentTextEditingController.text.isEmpty) {
      AlertBottomSheet.show(
        _context,
        onClosePressed: () {},
        onDeletePressed: () {},
        onOkPressed: () {},
      );
    }
  }
}
