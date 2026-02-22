import 'package:flutter/material.dart';

/// Widget "Semáforo Nutricional" que muestra el nombre del alimento, su contenido de azúcar y sodio,
class SemaforoCard extends StatelessWidget {
  final String nombre;
  final double azucar; // en gramos
  final double sodio;  // en miligramos

  const SemaforoCard({
    super.key, 
    required this.nombre, 
    required this.azucar, 
    required this.sodio,
  });

  @override
  Widget build(BuildContext context) {
    // Lógica inspirada en perfiles de la OMS
    // Rojo: Alto | Naranja: Medio | Verde: Bajo
    bool esRojo = azucar > 10.0 || sodio > 400.0;
    bool esNaranja = (azucar > 5.0 && azucar <= 10.0) || (sodio > 200.0 && sodio <= 400.0);

    Color colorSemaforo = Colors.green;
    IconData iconoAlerta = Icons.check_circle_outline;

    if (esRojo) {
      colorSemaforo = Colors.red;
      iconoAlerta = Icons.error_outline;
    } else if (esNaranja) {
      colorSemaforo = Colors.orange;
      iconoAlerta = Icons.warning_amber_rounded;
    }

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colorSemaforo,
          child: const Icon(Icons.restaurant, color: Colors.white),
        ),
        title: Text(
          nombre, 
          style: const TextStyle(fontWeight: FontWeight.bold)
        ),
        subtitle: Text(
          "Azúcar: ${azucar}g | Sodio: ${sodio}mg",
          style: TextStyle(color: Colors.grey[700]),
        ),
        trailing: Icon(iconoAlerta, color: colorSemaforo),
      ),
    );
  }
}