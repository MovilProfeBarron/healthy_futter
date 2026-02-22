import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Función para buscar productos por nombre
  static Future<List<Map<String, dynamic>>> buscarAlimentos(String query) async {
    if (query.isEmpty) return [];

    // URL de Open Food Facts para búsqueda por nombre
    final url = Uri.parse(
      'https://world.openfoodfacts.org/cgi/search.pl?search_terms=$query&search_simple=1&action=process&json=1&page_size=10'
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List products = data['products'];

        return products.map((p) {
          // Extraemos nutrientes con valores por defecto si no existen
          final nutrients = p['nutriments'] ?? {};
          return {
            "nombre": p['product_name'] ?? "Producto desconocido",
            "azucar": (nutrients['sugars_100g'] ?? 0.0).toDouble(),
            "sodio": (nutrients['sodium_100g'] ?? 0.0).toDouble() * 1000, // Convertir g a mg
          };
        }).toList();
      }
    } catch (e) {
      print("Error en la petición: $e");
    }
    return [];
  }

  static Future<Map<String, dynamic>?> buscarPorCodigo(String codigo) async {
  final url = Uri.parse('https://world.openfoodfacts.org/api/v2/product/$codigo.json');

  try {
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['status'] == 1) {
        final p = data['product'];
        final nutrients = p['nutriments'] ?? {};
        return {
          "nombre": p['product_name'] ?? "Producto desconocido",
          "azucar": (nutrients['sugars_100g'] ?? 0.0).toDouble(),
          "sodio": (nutrients['sodium_100g'] ?? 0.0).toDouble() * 1000,
        };
      }
    }
  } catch (e) {
    print("Error escaneando: $e");
  }
  return null;
}
}