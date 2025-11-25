void main() {
  // Superficie total en hectáreas
  int hectareas = 500;

  // Conversión de hectáreas a metros cuadrados (1 ha = 10 000 m²)
  int areaTotal = hectareas * 10000;

  // Variables para guardar el área que corresponde a cada tipo de árbol
  double areaPino = 0;
  double areaOyamel = 0;
  double areaCedro = 0;

  // Si el área total es mayor a 1 000 000 m², se aplican los primeros porcentajes
  if (areaTotal > 1000000) {
    areaPino = areaTotal * 0.70;
    areaOyamel = areaTotal * 0.20;
    areaCedro = areaTotal * 0.10;
  } 
  // Si es menor o igual a 1 000 000 m², se aplican los segundos porcentajes
  else {
    areaPino = areaTotal * 0.50;
    areaOyamel = areaTotal * 0.30;
    areaCedro = areaTotal * 0.20;
  }

  // Cálculo de árboles por especie
  // En 10 m² caben 8 pinos
  double cantidadPinos = (areaPino * 8) / 10;
  // En 15 m² caben 15 oyameles (1 por m²)
  double cantidadOyameles = (areaOyamel * 15) / 15;
  // En 18 m² caben 10 cedros
  double cantidadCedros = (areaCedro * 10) / 18;

  // Mostrar resultados redondeados al número entero más cercano
  print("La cantidad de Pinos a plantar es: ${cantidadPinos.round()}");
  print("La cantidad de Oyameles a plantar es: ${cantidadOyameles.round()}");
  print("La cantidad de Cedros a plantar es: ${cantidadCedros.round()}");
}









































