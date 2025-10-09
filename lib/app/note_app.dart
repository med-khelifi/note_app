import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:note/core/resources/routes/routes_manager.dart';
import 'package:note/core/resources/routes/routes_names.dart';

class NoteApp extends StatelessWidget {
  const NoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375,759),

      child: MaterialApp(
        routes: RoutesManager.routes,
        initialRoute: RoutesNames.onboardingScreen,
      ),
    );
  }
}
