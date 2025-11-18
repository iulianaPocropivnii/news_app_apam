import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App',
      home: HomePage(),
      // Optional: poți defini rute numite aici
      // getPages: [
      //   GetPage(name: '/publisher', page: () => PublisherPage()),
      // ],
    );
  }
}
