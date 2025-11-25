void main() {
  int galonesGasolina= 300;
  double galon= 3.785;
  int precioLitro= 100;
  
  //Convertir los galones de gasolina a litros.
  double galonesALitros= galonesGasolina * galon;
  
  //Calcular el precio por litro que debe pagar el cliente e imprimir.
  double precioAPagar= galonesALitros * precioLitro;
  print("El total a pagar es \$${precioAPagar.round()} pesos.");
}



















