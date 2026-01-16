// lib/screens/home/navigation_bar.dart
import 'package:flutter/material.dart';

/// Навигационная панель для приложения
class NavigationBar extends StatelessWidget {
  /// Текущий выбранный индекс
  final int currentIndex;

  /// Callback при нажатии на элемент
  final ValueChanged<int> onTap;

  /// Конструктор навигационной панели
  const NavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed, // Добавляем тип панели
      showSelectedLabels: true, // Показывать метки для выбранного элемента
      showUnselectedLabels: false, // Не показывать метки для невыбранного
      selectedItemColor: Colors.blue, // Цвет выбранного элемента
      unselectedItemColor: Colors.grey, // Цвет невыбранного элемента
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Лента',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: 'Поиск',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.add_circle),
          label: 'Добавить',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bookmark),
          label: 'Сохраненное',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Профиль',
        ),
      ],
    );
  }
}
