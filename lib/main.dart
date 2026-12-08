
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_common_ffi.dart';

import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/forgot_password.dart';
import 'pages/profile_page.dart';
import 'helpers/database_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  final prefs = await SharedPreferences.getInstance();

  final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
  final userId = prefs.getInt('user_id');

  Map<String, dynamic>? currentUser;

  if (isLoggedIn && userId != null) {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      'users',
      where: 'id = ?',
      whereArgs: [userId],
    );

    if (result.isNotEmpty) {
      currentUser = result.first;
    } else {
      await prefs.clear();
    }
  }

  runApp(MyApp(currentUser: currentUser));
}

class MyApp extends StatelessWidget {
  final Map<String, dynamic>? currentUser;

  const MyApp({
    super.key,
    this.currentUser,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Authentication App',

      initialRoute: currentUser != null ? '/profile' : '/',

      routes: {
        '/': (context) => const LoginPage(),

        '/register': (context) => const RegisterPage(),

        '/forgot-password': (context) =>
        const ForgotPasswordPage(),

        '/profile': (context) =>
            ProfilePage(user: currentUser!),
      },
    );
  }
}
