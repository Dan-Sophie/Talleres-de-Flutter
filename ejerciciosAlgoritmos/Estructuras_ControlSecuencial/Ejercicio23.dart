void main() {
  int kilogramosHarina = 452; //Variable M.
  int litrosAceite = 197; //Variable N.
  int precioBultoHarina = 132; //B1.
  int precioEnvaseAceite = 180; //B2.
  double precioAlDetalHarina = 7.50; //B3.
  double precioAlDetalAceite = 14.50; //B4.
  
  //Calcular los bultos completos de harina. Cada bulto tiene 24 kg.
  int bultosHarina = kilogramosHarina ~/ 24;
  int harinaRestante = kilogramosHarina % 24;
  
  //Calcular las cajas completas de aceite. Cada caja tiene 15L.
  int cajasAceite = litrosAceite ~/ 15;
  int aceiteRestante = litrosAceite % 15;
  
  //Calcular los ingresos obtenidos por la venta de la harina y el aceite.
  double ingresoHarina = (bultosHarina * precioBultoHarina) + (harinaRestante * precioAlDetalHarina);
  double ingresoAceite = (cajasAceite * precioEnvaseAceite) + (aceiteRestante * precioAlDetalAceite);
  
  //Calcular el ingreso total e imprimir.
  double total = ingresoHarina + ingresoAceite;
  print("El ingreso total es de \$${total.round()} pesos.");
}
























