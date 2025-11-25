void main() {
  int a= 2;
  int b= 5;
  int c= 1;
  int d= 3;
  int e= 7;
  int f= 2;
  
  //Condicional por si los denominadores son iguales a 0.
  if (a * e == 0 || b * d == 0) {
    print("Indefinida. No se puede resolver");
  } else {
    
  }
  
  //Despejar X.
  double despejarX= ((c * e) - (b * f)) / ((a * e) - (b * d));

  //Despejar Y.
  double despejarY= ((a * f) - (c * d)) / ((a * e) - (b * d));
  
  //Imprimir resultados.
  print("El valor de X despejado es: $despejarX");
  print("El valor de Y despejado es: $despejarY");
}

















