import 'package:hive/hive.dart';
part 'note.g.dart';
@HiveType(typeId: 1)
class Note {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final String content;
  @HiveField(3)
  final bool isDone;
  @HiveField(4)
  final DateTime creationTime;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.isDone,
    required this.creationTime,
  });
}
