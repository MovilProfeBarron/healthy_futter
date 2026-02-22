import 'package:flutter/material.dart';
import '../widgets/semaforo_card.dart';
import '../servicios/api_service.dart'; // Importamos el servicio

class PlatoSaludableScreen extends StatefulWidget {
  const PlatoSaludableScreen({super.key});

  @override
  State<PlatoSaludableScreen> createState() => _PlatoSaludableScreenState();
}

class _PlatoSaludableScreenState extends State<PlatoSaludableScreen> {
  List<Map<String, dynamic>> _resultados = [];
  bool _cargando = false;

  void _ejecutarBusqueda(String query) async {
    if (query.length < 3) return; // Evitar peticiones cortas

    setState(() => _cargando = true);
    
    final datos = await ApiService.buscarAlimentos(query);
    
    setState(() {
      _resultados = datos;
      _cargando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Sección de Guía Visual (Mantenemos la tarjeta informativa anterior)
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Card(
              color: Color(0xFFE8F5E9),
              child: ListTile(
                title: Text("Buscador Nutricional Real", style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text("Datos obtenidos de Open Food Facts"),
                trailing: Icon(Icons.cloud_sync, color: Colors.green),
              ),
            ),
          ),

          // Buscador
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SearchBar(
              hintText: "Ej: Galletas, Cereales, Leche...",
              onSubmitted: _ejecutarBusqueda, // Busca al presionar 'Enter'
              leading: const Icon(Icons.search),
            ),
          ),

          if (_cargando)
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: CircularProgressIndicator(),
            ),

          const SizedBox(height: 10),

          // Lista de resultados de la API
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _resultados.length,
            itemBuilder: (context, index) {
              final item = _resultados[index];
              return SemaforoCard(
                nombre: item['nombre'],
                azucar: item['azucar'],
                sodio: item['sodio'],
              );
            },
          ),
        ],
      ),
    );
  }
}