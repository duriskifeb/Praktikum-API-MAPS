import 'package:flutter/material.dart';
import 'package:flutter_test_men/map_page.dart';
import 'package:flutter_test_men/marker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MapPicker(),
    );
  } 
}
//apalah tests comit