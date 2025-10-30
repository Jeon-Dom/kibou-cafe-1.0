import 'package:flutter/material.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reportes y Estadísticas'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '📊 REPORTES Y ESTADÍSTICAS',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text('Esta es la pantalla de reportes y estadísticas'),
            const SizedBox(height: 30),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _buildNavigationButton('🏠 Volver al Inicio', '/dashboard', context),
                _buildNavigationButton('📋 Ir a Pedidos', '/orders', context),
                _buildNavigationButton('📦 Ir a Inventario', '/inventory', context),
                _buildNavigationButton('👥 Ir a Clientes', '/customers', context),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationButton(String text, String route, BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF6B4226),
        foregroundColor: Colors.white,
      ),
      onPressed: () {
        Navigator.pushReplacementNamed(context, route);
      },
      child: Text(text),
    );
  }
}