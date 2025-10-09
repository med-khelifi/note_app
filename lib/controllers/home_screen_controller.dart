import 'package:flutter/material.dart';
import 'package:note/core/resources/routes/routes_names.dart';

class HomeScreenController {
  late BuildContext _context;
  HomeScreenController(BuildContext context) {
    _context = context;
  }

  void onFloatingButtonClicked() =>
      Navigator.pushNamed(_context, RoutesNames.newNoteScreen);
}
