// lib/screens/home/feed_screen.dart
import 'package:flutter/material.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Пример использования цветов с opacity
    final backgroundColor = Colors.grey.withOpacity(0.5); // устаревший метод
    final accentColor = Colors.blue.withOpacity(0.8);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Лента новостей'),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: backgroundColor, // использование устаревшего метода
          border: Border.all(
            color: Colors.black.withOpacity(0.3),
            width: 1.0,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Пример использования в TextStyle
              Text(
                'Заголовок',
                style: TextStyle(
                  color: accentColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              // Пример использования в ElevatedButton
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.withOpacity(0.9),
                ),
                onPressed: () {},
                child: const Text('Кнопка'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
