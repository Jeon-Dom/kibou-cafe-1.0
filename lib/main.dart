import 'package:flutter/material.dart';
import 'src/login_page.dart';
import 'src/dashboard_page.dart';
import 'src/orders_page.dart';
import 'src/inventory_page.dart';
import 'src/reports_page.dart';
import 'src/customers_page.dart';

void main() {
  runApp(const KibouApp());
}

class KibouApp extends StatelessWidget {
  const KibouApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kibou Coffee',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6B4226),
          primary: const Color(0xFF6B4226),
          secondary: const Color(0xFFBFAE98),
          tertiary: const Color(0xFF4F7942),
          background: const Color(0xFFF7F2E7),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F2E7),
        fontFamily: 'PlaywriteUSModern',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF6B4226),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 4,
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/dashboard': (context) => const DashboardPage(),
        '/orders': (context) => const OrdersPage(),
        '/inventory': (context) => const InventoryPage(),
        '/reports': (context) => const ReportsPage(),
        '/customers': (context) => const CustomersPage(),
      },
    );
  }
}