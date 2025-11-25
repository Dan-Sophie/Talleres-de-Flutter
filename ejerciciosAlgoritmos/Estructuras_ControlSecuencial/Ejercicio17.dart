void main() {
  int pvp= 3000;
  int precioFinal= 2550;
  
  //Calcular cuánto dinero se descontó.
  int descuento= pvp - precioFinal;
  
  //Calcular el descuento e imprimir.
  double descuentoPorcentaje= (descuento / pvp) * 100;
  print("El descuento aplicado fue del ${descuentoPorcentaje.round()}%");
  
}



















