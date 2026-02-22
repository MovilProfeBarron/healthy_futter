import 'package:flutter/material.dart';
import '../widgets/semaforo_card.dart';

class SemaforoScreen extends StatelessWidget {
  const SemaforoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Guía de Semáforo (OMS)",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              "Compara tus alimentos para saber si el contenido de azúcar o sodio es saludable.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ),
          const Divider(height: 30),
          Expanded(
            child: ListView(
              children: const [
                SemaforoCard(nombre: "Fruta Fresca", azucar: 10.0, sodio: 2.0),
                SemaforoCard(nombre: "Yogur Natural", azucar: 4.5, sodio: 50.0),
                SemaforoCard(nombre: "Galletas Dulces", azucar: 25.0, sodio: 150.0),
                SemaforoCard(nombre: "Snacks Salados", azucar: 1.0, sodio: 600.0),
                SemaforoCard(nombre: "Bebida Energética", azucar: 40.0, sodio: 100.0),
              ],
            ),
          ),
        ],
      ),
    );
  }
}