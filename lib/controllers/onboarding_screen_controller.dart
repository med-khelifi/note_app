import 'package:flutter/material.dart';
import 'package:note/core/resources/routes/routes_names.dart';

class OnboardingScreenController {
  late BuildContext _context;
  OnboardingScreenController(BuildContext context) {
    _context = context;
  }

  void onButtonPressed() => Navigator.pushNamedAndRemoveUntil(
    _context,
    RoutesNames.homeScreen,
    (route) => false,
  );
}
