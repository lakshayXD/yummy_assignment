import 'package:flutter/material.dart';
import 'package:yummy_assignment/theme/app_theme.dart';
import 'package:yummy_assignment/utils/globals.dart';
import 'package:yummy_assignment/utils/route_generator.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Foodie Pref App',
      theme: AppTheme.darkTheme,
      onGenerateRoute: RouteGenerator.generateRoute,
      navigatorKey: Globals.navigatorKey,
      initialRoute: RouteGenerator.initialRoute,
      debugShowCheckedModeBanner: false,
    );
  }
}
