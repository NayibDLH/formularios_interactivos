import 'package:flutter/material.dart';
import 'encuesta_view.dart';
import 'cilindro_view.dart';
import 'propina_view.dart';

void main() {
    runApp(const MyApp());
}

class MyApp extends StatelessWidget {
    const MyApp({super.key});

    @override
    Widget build(BuildContext context) {
        return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
                useMaterial3: true,
                colorSchemeSeed: Colors.blueGrey,
                brightness: Brightness.light,
            ),
            home: const MenuPrincipal(),
        );
    }
}

class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Formularios interactivos')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildMenuCard(context, 'Encuesta de Satisfacción', const EncuestaView(),),
          _buildMenuCard(context, 'Cálculo del Cilindro', const CilindroView(),),
          _buildMenuCard(context, 'Cálculo de Propina', const PropinaView()),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, Widget screen) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen),
        ),
      ),
    );
  }
}
