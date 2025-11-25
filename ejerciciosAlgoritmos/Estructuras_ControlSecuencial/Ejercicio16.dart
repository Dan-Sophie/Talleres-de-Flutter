void main() {
  int largoLamina= 4;
  double anchoLamina= 1.5;
  double areaxPieza= 0.5;
  
  //Calculamos el área de la pieza.
  double areaTotal= largoLamina * anchoLamina;
  
  //Calcular la cantidad de piezas que se pueden fabricar.
  double piezasFabricadas= areaTotal / areaxPieza;
  
  //Calcular el desperdicio.
  double desperdicio= areaTotal - (piezasFabricadas * areaxPieza);
  print("La cantidad de piezas que se fabrican son: ${piezasFabricadas.round()}");
  print("El desperdicio de piezas es de: ${desperdicio.round()}");
}


















