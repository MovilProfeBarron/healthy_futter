import 'package:flutter/material.dart';
import 'pantallas/plato_saludable_screen.dart';
import 'pantallas/educacion_ods_screen.dart';
import 'pantallas/mercados_locales_screen.dart';
import 'pantallas/semaforo_screen.dart';

void main() => runApp(const NutryHealthy());

class NutryHealthy extends StatelessWidget {
  const NutryHealthy({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nutri-Healthy',
      theme: ThemeData(
        colorSchemeSeed: const Color.fromARGB(255, 96, 160, 98),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  final List<Widget> _pantallas = [
    const PlatoSaludableScreen(),
    const EducacionODSScreen(),
    const SemaforoScreen(),
    const MercadosLocalesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nutri-Healthy"),
        centerTitle: true,
      ),
      body: _pantallas[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (val) => setState(() => _index = val),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.restaurant), label: "Mi Plato"),
          NavigationDestination(icon: Icon(Icons.traffic), label: "Semáforo"),
          NavigationDestination(icon: Icon(Icons.school), label: "Aprender"),
          NavigationDestination(icon: Icon(Icons.location_on), label: "Mercados"),
        ],
      ),
    );
  }
}