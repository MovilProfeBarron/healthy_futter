import 'package:flutter/material.dart';

void main() => runApp(NutryHealthy());

/// NutryHealthy es una aplicación móvil que promueve la alimentación saludable
/// y sostenible, alineada con el Objetivo de Desarrollo Sostenible 2 (ODS 2)
/// de la ONU. La app ofrece tres secciones principales:
/// "Mi Plato Saludable (OMS)", que proporciona una guía visual para una
/// dieta equilibrada; "Educación Nutricional ODS 2", que ofrece recursos
/// educativos sobre nutrición y sostenibilidad; y "Mercados Locales Cercanos"
/// que ayuda a los usuarios a encontrar mercados locales para comprar alimentos
/// frescos y apoyar a los productores locales. Con un diseño intuitivo
/// y fácil de usar, NutryHealthy busca fomentar hábitos alimenticios saludables
/// y conscientes en la comunidad.
class NutryHealthy extends StatelessWidget {
  const NutryHealthy({super.key});

  /// Constructor de la clase NutryHealthy, que es un widget sin estado (StatelessWidget). El constructor es constante (const) y acepta una clave opcional (key) para identificar el widget en el árbol de widgets de Flutter.

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nutri HGealthy',
      theme: ThemeData(
        colorSchemeSeed: const Color.fromARGB(255, 96, 160, 98),
        useMaterial3: true,
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  final List<Widget> _pantallas = [
    Center(
      child: Text("Mi Plato Saludable (OMS)", style: TextStyle(fontSize: 20)),
    ),
    Center(
      child: Text(
        "Educación Nutricional ODS 2",
        style: TextStyle(fontSize: 20),
      ),
    ),
    Center(
      child: Text("Mercados Locales Cercanos", style: TextStyle(fontSize: 20)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Nutri-Healthy")),
      body: _pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (val) => setState(() => _index = val),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: "Mi Plato",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Aprender"),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on),
            label: "Mercados",
          ),
        ],
      ),
    );
  }
}
