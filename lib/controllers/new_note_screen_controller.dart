import 'package:flutter/widgets.dart';

class NewNoteScreenController {
  late BuildContext _context;
  NewNoteScreenController(BuildContext context) {
    _context = context;
  }
  void pop() {
    Navigator.pop(_context);
  }
}
