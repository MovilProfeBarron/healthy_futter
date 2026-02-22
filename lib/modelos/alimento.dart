/**
 * Modelo de datos para representar un alimento con sus propiedades nutricionales.
 * Incluye lógica para determinar el nivel de alerta basado en los estándares de la OMS.
 */
class Alimento {
  final String nombre;
  final double azucarGramos;
  final double sodioMiligramos;
  final bool esProcesado;

  // Constructor para inicializar un alimento con sus propiedades.
  Alimento({
    required this.nombre, 
    required this.azucarGramos, 
    required this.sodioMiligramos,
    this.esProcesado = false,
  });

  /// Método para determinar el nivel de alerta del alimento basado en sus niveles de azúcar y sodio.
  String get nivelAlerta {
    if (azucarGramos > 10 || sodioMiligramos > 400) {
      return "ALTO";
    }
    return "SALUDABLE";
  }
}
