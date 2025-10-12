import 'package:flutter/widgets.dart';
import 'package:note/hive/hive_helper.dart';
import 'package:note/core/models/note.dart';
import 'package:note/hive/hive_settings.dart';
import 'package:note/screens/newNote/widgets/alert_bottom_sheet.dart';

enum OpenMode { eAddNew, eEdit }

class NewNoteScreenController {
  late TextEditingController titleTextEditingController;
  late TextEditingController contentTextEditingController;
  late GlobalKey<FormState> formKey;
  late BuildContext _context;
  late HiveHelper<Note> noteHive;
  late HiveHelper<int> idHive;
  late OpenMode _mode;
  NewNoteScreenController(BuildContext context, OpenMode mode) {
    _context = context;
    _mode = mode;
    noteHive = HiveHelper<Note>(boxName: HiveSettings.noteHiveBoxName);
    idHive = HiveHelper<int>(boxName: HiveSettings.idHiveBoxName);
    titleTextEditingController = TextEditingController();
    contentTextEditingController = TextEditingController();
    formKey = GlobalKey();
  }
  void pop() {
    Navigator.pop(_context);
  }

  void onCheckIconPressed() {
    FocusScope.of(_context).unfocus();
    if (titleTextEditingController.text.isEmpty ||
        contentTextEditingController.text.isEmpty) {
      AlertBottomSheet.show(
        _context,
        onClosePressed: onClosePressed,
        onDeletePressed: onDeletePressed,
        onOkPressed: onOkPressed,
      );
    } else {
      addNewNote();
      onClosePressed();
    }
  }

  void addNewNote() async {
    await addNewNoteToHive();
  }

  Future<int> getHiveId() async {
    int? id = await idHive.getByKey(HiveSettings.idKey);
    return id ?? 1;
  }

  Future<bool> increaseHiveId(int newId) async {
    return idHive.update(key: HiveSettings.idKey, value: newId);
  }

  Future<void> addNewNoteToHive() async {
    int id = await getHiveId();
    noteHive.add(
      key: id,
      value: Note(
        id: id,
        title: titleTextEditingController.text,
        content: contentTextEditingController.text,
        isDone: false,
        creationTime: DateTime.now(),
      ),
    );

    increaseHiveId(++id);
  }

  void onClosePressed() {
    Navigator.pop(_context);
  }

  void onDeletePressed() {
    Navigator.pop(_context);
    Navigator.pop(_context);
  }

  void onOkPressed() {
    Navigator.pop(_context);
  }
}
