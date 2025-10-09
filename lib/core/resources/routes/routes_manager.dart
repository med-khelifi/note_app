import 'package:flutter/material.dart';
import 'package:note/core/resources/routes/routes_names.dart';
import 'package:note/screens/home/home_screen.dart';
import 'package:note/screens/newNote/new_note_screen.dart';
import 'package:note/screens/onboarding/onboarding_screen.dart';

class RoutesManager {
  static final Map<String, Widget Function(BuildContext)> routes = {
    RoutesNames.onboardingScreen : (ctx) => const OnboardingScreen(),
    RoutesNames.homeScreen : (ctx) => const HomeScreen(),
    RoutesNames.newNoteScreen : (ctx) => const NewNoteScreen(),
  };
}
