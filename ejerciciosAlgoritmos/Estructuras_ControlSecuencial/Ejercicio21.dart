void main() {
  int loteNaranjas= 48000; //Variable X.
  int precioxDocena= 6; //Variable Y.
  int totalVenta= 42000; //Variable K.
  
  //Calcular cuántas naranjas vienen por docena.
  double cantidadxDocena=  loteNaranjas / 12;
  
  //Calcular el costo de las naranjas.
  double costoTotal= cantidadxDocena * precioxDocena;
  
  //Calcular la ganancia obtenida.
  double ganancia= totalVenta - costoTotal;
  
  //Calcular el porcentaje de ganancia.
  double porcentajeGanancia= (ganancia * 100) / costoTotal;
  print("El porcentaje de ganancia obtenido es de: ${porcentajeGanancia.round()}%");
}






















