import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/publisher_page.dart';

void main() {
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.white,
        scaffoldBackgroundColor: Colors.white,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),

        '/publisher': (context) {
          final name = ModalRoute.of(context)!.settings.arguments as String;
          return PublisherPage(publisherName: name);
        },
      },
    );
  }
}
