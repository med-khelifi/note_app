import 'dart:async';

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
  late HiveHelper<Note> noteHive;
  late HiveHelper<int> idHive;
  late OpenMode _mode;
  get isAddNewMode => _mode == OpenMode.eAddNew;
  get isEditMode => _mode == OpenMode.eEdit;

  late Note _currentNote;

  late Stream<bool> noteStatusStream;
  late StreamController<bool> noteStatusStreamController;
  late Sink<bool> noteStatusSink;

  NewNoteScreenController(OpenMode mode, int? noteKey) {
    _mode = mode;

    noteHive = HiveHelper<Note>(boxName: HiveSettings.noteHiveBoxName);
    idHive = HiveHelper<int>(boxName: HiveSettings.idHiveBoxName);
    titleTextEditingController = TextEditingController();
    contentTextEditingController = TextEditingController();
    formKey = GlobalKey();

    noteStatusStreamController = StreamController();
    noteStatusStream = noteStatusStreamController.stream.asBroadcastStream();
    noteStatusSink = noteStatusStreamController.sink;

    getNodeFromHiveByKey(noteKey);
  }
  void pop(BuildContext context) {
    Navigator.pop(context);
  }

  Future<void> getNodeFromHiveByKey(int? key) async {
    if (_mode == OpenMode.eEdit && key != null) {
      Note? note = await noteHive.getByKey(key);
      _currentNote = note!;
      loadNoteData(note);
    }
    noteStatusSink.add(isAddNewMode);
  }

  void loadNoteData(Note note) {
    titleTextEditingController.text = note.title;
    contentTextEditingController.text = note.content;
  }

  void onCheckIconPressed(BuildContext context) async {
    FocusScope.of(context).unfocus();
    if (titleTextEditingController.text.isEmpty ||
        contentTextEditingController.text.isEmpty) {
      AlertBottomSheet.show(
        context,
        onClosePressed: onClosePressed,
        onDeletePressed: onDeletePressed,
        onOkPressed: onOkPressed,
      );
      return;
    }

    if (isAddNewMode) {
      await addNewNoteToHive();
    } else if (isEditMode) {
      await updateNote();
    }

    // ignore: use_build_context_synchronously
    Navigator.of(context).pop(true);
  }

  Future<int> getHiveId() async {
    int? id = await idHive.getByKey(HiveSettings.idKey);
    if (id == null) {
      await initializeHiveId();
    }
    return id ?? 1;
  }

  Future<bool> increaseHiveId(int newId) async {
    return await idHive.update(key: HiveSettings.idKey, value: newId);
  }

  Future<void> initializeHiveId() async {
    await idHive.add(key: HiveSettings.idKey, value: 1);
  }

  Future<void> addNewNoteToHive() async {
    int id = await getHiveId();
    _currentNote = Note(
      id: id,
      title: titleTextEditingController.text,
      content: contentTextEditingController.text,
      isDone: false,
      creationTime: DateTime.now(),
    );
    await noteHive.add(key: id, value: _currentNote);

    await increaseHiveId(id + 1);
  }

  void onClosePressed(BuildContext context) {
    Navigator.pop(context);
  }

  void onDeletePressed(BuildContext context) {
    Navigator.pop(context);
    Navigator.pop(context);
  }

  void onOkPressed(BuildContext context) {
    Navigator.pop(context);
  }

  Future<void> updateNote() async {
    await noteHive.update(
      key: _currentNote.id,
      value: Note(
        id: _currentNote.id,
        title: titleTextEditingController.text,
        content: contentTextEditingController.text,
        isDone: _currentNote.isDone,
        creationTime: _currentNote.creationTime,
      ),
    );
  }
}
