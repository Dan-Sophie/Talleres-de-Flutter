void main() {
  int precio= 320000; //Variable P.
  int valorCuotas= 30000; //Variable T.
  
  //Calcular el precio total al comprar a crédito.
  int precioaCredito= 12 * valorCuotas;
  
  //Calcular el recargo total que se está cobrando.
  int recargo= precioaCredito - precio;
  
  //Calcular el porcentaje de recargo e imprimir.
  double porcentajeRecargo= (recargo * 100) / precio;
  print("El porcentaje de recargo es ${porcentajeRecargo.round()}%.");
}























