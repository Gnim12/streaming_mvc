import 'package:flutter/material.dart';

import 'controllers/emission_controller.dart';
import 'views/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final controller = EmissionController();

  runApp(
    MyApp(controller: controller),
  );
}

class MyApp extends StatelessWidget {
  final EmissionController controller;

  const MyApp({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Streaming MVC',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.amber,
      ),
      home: HomePage(
        controller: controller,
      ),
    );
  }
}