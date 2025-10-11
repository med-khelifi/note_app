import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:note/app/note_app.dart';
import 'package:note/core/models/note.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(NoteAdapter());
  runApp(const NoteApp());
}
