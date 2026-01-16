// lib/screens/auth/auth_screen.dart
import 'package:flutter/material.dart';
import 'login_screen.dart'; // Импортируем экран входа
import 'signup_screen.dart'; // Импортируем экран регистрации

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  _AuthScreenState createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isLogin ? 'Вход' : 'Регистрация'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Условное отображение формы
              if (isLogin)
                LoginScreen(
                  toggleView: () {
                    setState(() {
                      isLogin = false;
                    });
                  },
                )
              else
                SignupScreen(
                  toggleView: () {
                    setState(() {
                      isLogin = true;
                    });
                  },
                ),
              TextButton(
                onPressed: () {
                  setState(() {
                    isLogin = !isLogin;
                  });
                },
                child: Text(
                  isLogin ? 'Регистрация' : 'Войти',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
