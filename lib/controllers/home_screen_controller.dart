import 'dart:async';
import 'package:flutter/material.dart';
import 'package:note/controllers/new_note_screen_controller.dart';
import 'package:note/core/models/note.dart';
import 'package:note/core/resources/routes/routes_names.dart';
import 'package:note/hive/hive_helper.dart';
import 'package:note/hive/hive_settings.dart';
import 'package:note/screens/home/widgets/delete_note_dialog.dart';

class HomeScreenController {
  late final HiveHelper<Note> noteHive;

  late final StreamController<List<Note?>> _notesListStreamController;
  Stream<List<Note?>> get notesListStream =>
      _notesListStreamController.stream.asBroadcastStream();
  Sink<List<Note?>> get _notesListSink => _notesListStreamController.sink;

  late final StreamController<(bool status, int index)>
  _noteStatusStreamController;
  Stream<(bool status, int index)> get noteStatusStream =>
      _noteStatusStreamController.stream.asBroadcastStream();
  Sink<(bool status, int index)> get _noteStatusSink =>
      _noteStatusStreamController.sink;

  HomeScreenController() {
    noteHive = HiveHelper<Note>(boxName: HiveSettings.noteHiveBoxName);
    _initStreams();
    _loadInitialNotes();
  }

  void _initStreams() {
    _notesListStreamController = StreamController<List<Note?>>();
    _noteStatusStreamController = StreamController<(bool status, int index)>();
  }

  Future<void> _loadInitialNotes() async {
    _notesListSink.add(await getAllData());
  }

  Future<void> onDoneButtonClicked(int key, bool status) async {
    final note = await noteHive.getByKey(key);
    if (note == null) return;

    await noteHive.update(
      key: note.id,
      value: Note(
        id: note.id,
        title: note.title,
        content: note.content,
        isDone: !status,
        creationTime: note.creationTime,
      ),
    );
    _notesListSink.add(await getAllData());
  }

  Future<void> onFloatingButtonClicked(BuildContext context) async {
    final res = await Navigator.pushNamed(
      context,
      RoutesNames.newNoteScreen,
      arguments: {"mode": OpenMode.eAddNew, "noteKey": null},
    );
    if (res == true) {
      _notesListSink.add(await getAllData());
    }
  }

  Future<void> onNoteTapped(BuildContext context, int noteKey) async {
    final res = await Navigator.pushNamed(
      context,
      RoutesNames.newNoteScreen,
      arguments: {"mode": OpenMode.eEdit, "noteKey": noteKey},
    );
    if (res == true) {
      _notesListSink.add(await getAllData());
    }
  }

  Future<List<Note?>> getAllData() => noteHive.getAll();

  void onNoteLongPressed(BuildContext context, int noteKey) {
    DeleteNoteDialog.show(
      context,
      onClosePressed: (context) => Navigator.pop(context),
      onDeletePressed: (context) async {
        bool isDel = await noteHive.delete(noteKey);
        // ignore: use_build_context_synchronously
        Navigator.pop(context);
      await Future.delayed(Duration(milliseconds: 1)); 
        if (isDel) {
          _loadInitialNotes();
        }
      },
    );
  }

  void dispose() {
    _notesListStreamController.close();
    _noteStatusStreamController.close();
  }
}
