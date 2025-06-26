import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/for_nevigation_home.dart';

import 'Screens/test.dart';

void main() {
  runApp(const MyApp());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: ForNevigationHome(),
    );
  }
}
