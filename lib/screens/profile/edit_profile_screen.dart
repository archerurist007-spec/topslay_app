// lib/screens/profile/edit_profile_screen.dart
import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  // Контроллеры для полей ввода
  final _nameController = TextEditingController();
  final _bioController = TextEditingController();
  final _websiteController = TextEditingController();

  // Флаг валидации формы
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    _websiteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Редактировать профиль'),
        actions: [
          IconButton(
            icon: Icon(Icons.done),
            onPressed: () {
              _saveProfileChanges();
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Поле имени
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Имя',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Пожалуйста, введите имя';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),

              // Поле био
              TextFormField(
                controller: _bioController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Био',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),

              // Поле веб-сайта
              TextFormField(
                controller: _websiteController,
                decoration: InputDecoration(
                  labelText: 'Веб-сайт',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.url,
              ),
              SizedBox(height: 16),

              // Кнопка сохранения
              ElevatedButton(
                onPressed: () {
                  _saveProfileChanges();
                },
                child: Text('Сохранить изменения'),
              )
            ],
          ),
        ),
      ),
    );
  }

  // Метод сохранения изменений
  void _saveProfileChanges() {
    if (_formKey.currentState!.validate()) {
      // Здесь будет логика сохранения данных
      // Например:
      // _saveToDatabase();
      // _showSuccessMessage();

      // Для примера просто очистим поля
      _nameController.clear();
      _bioController.clear();
      _websiteController.clear();
    }
  }
}
