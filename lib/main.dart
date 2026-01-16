// lib/main.dart
import 'package:flutter/material.dart';
import 'package:topslay_app/config/environment.dart';

void main() {
  Environment.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Topslay App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Главная страница')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Добро пожаловать в Topslay App!'),
            Text('Конфигурация приложения: ${AppConfig.current.name}'),
            Text('Версия: ${AppConfig.current.version}'),
          ],
        ),
      ),
    );
  }
}
