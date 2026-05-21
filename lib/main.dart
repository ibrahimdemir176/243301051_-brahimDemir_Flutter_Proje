import 'package:flutter/material.dart';
import 'constants/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/customer/customer_home.dart';
import 'screens/admin/admin_home.dart';

// TODO: Supabase'e gecildiginde main fonksiyonu async olacak ve
// Supabase.initialize(...) cagrisi burada yapilacak.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Arac Ekspertiz Randevu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/customer': (context) => const CustomerHome(),
        '/admin': (context) => const AdminHome(),
      },
    );
  }
}