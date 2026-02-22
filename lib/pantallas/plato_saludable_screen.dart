import 'package:flutter/material.dart';

/// Pantalla "Mi Plato Saludable (OMS)" que muestra una guía visual para una 
/// dieta equilibrada según la Organización Mundial de la Salud (OMS). 
/// Esta pantalla es un widget sin estado (StatelessWidget) que presenta 
/// un ícono representativo, un título y una descripción de cómo debería
/// ser un plato saludable, con una proporción recomendada de vegetales, 
/// proteínas y granos. El diseño es simple y centrado para facilitar 
/// la comprensión del mensaje.
class PlatoSaludableScreen extends StatelessWidget {
  const PlatoSaludableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.restaurant, size: 100, color: Colors.green),
          SizedBox(height: 20),
          Text("Mi Plato Saludable (OMS)", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Padding(
            padding: EdgeInsets.all(20.0),
            child: Text("50% Vegetales, 25% Proteínas, 25% Granos", textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}