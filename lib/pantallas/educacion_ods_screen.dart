import 'package:flutter/material.dart';

class EducacionODSScreen extends StatelessWidget {
  const EducacionODSScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            "Objetivo de Desarrollo Sostenible 2",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          const Text(
            "Poner fin al hambre, lograr la seguridad alimentaria y la mejora de la nutrición.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 20),
          
          // Tarjeta 1: Seguridad Alimentaria
          _crearTarjetaEducativa(
            titulo: "Seguridad Alimentaria",
            descripcion: "Garantizar el acceso físico y económico a alimentos suficientes y nutritivos para todos.",
            icono: Icons.security,
            colorIcono: Colors.orange,
          ),

          // Tarjeta 2: Agricultura Sostenible
          _crearTarjetaEducativa(
            titulo: "Sostenibilidad Agrícola",
            descripcion: "Apoyar a pequeños agricultores y proteger la biodiversidad de nuestras semillas.",
            icono: Icons.agriculture,
            colorIcono: Colors.green,
          ),

          // Tarjeta 3: Malnutrición
          _crearTarjetaEducativa(
            titulo: "Cero Desnutrición",
            descripcion: "Combatir el retraso del crecimiento en niños y asegurar dietas equilibradas.",
            icono: Icons.child_care,
            colorIcono: Colors.blue,
          ),

          // Tarjeta 4: Desperdicio de Alimentos
          _crearTarjetaEducativa(
            titulo: "Consumo Responsable",
            descripcion: "Reducir el desperdicio de alimentos ayuda a que más personas tengan qué comer.",
            icono: Icons.delete_sweep,
            colorIcono: Colors.redAccent,
          ),
        ],
      ),
    );
  }

  // Widget auxiliar para no repetir código
  Widget _crearTarjetaEducativa({
    required String titulo, 
    required String descripcion, 
    required IconData icono, 
    required Color colorIcono
  }) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: colorIcono.withOpacity(0.2),
            child: Icon(icono, color: colorIcono),
          ),
          title: Text(
            titulo, 
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(descripcion),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {
            // Aquí podrías abrir un artículo detallado en el futuro
          },
        ),
      ),
    );
  }
}