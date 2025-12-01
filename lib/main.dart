import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'data/datasources/news_remote_datasource.dart';
import 'data/repositories/news_repository_impl.dart';
import 'presentation/controllers/news_controller.dart';
import 'presentation/pages/home_page.dart';

void main() {
  // 1. Creăm DataSource-ul (Web Service)
  final dataSource = NewsRemoteDataSource();

  // 2. Creăm Repository-ul (Data Layer)
  final repository = NewsRepositoryImpl(remoteDataSource: dataSource);

  // 3. Injectăm Controller-ul (Presentation Layer)
  // Get.put face ca acest controller să fie disponibil în toată aplicația
  Get.put(NewsController(repository: repository));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App Clean Arch',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: HomePage(),
    );
  }
}
