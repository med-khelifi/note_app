import 'package:note/hive/hive_helper.dart';

class HiveSettings {
  HiveHelper<int> lastNoteIndex =HiveHelper(boxName: "settings");
}