void main() {
  List<int> denominacion=[
    50000, 20000, 10000, 5000, 2000, 1000, 500, 100
  ];
  List<int> cantidad= [
    120, 130, 100, 90, 50, 100, 55, 32
  ];
  
  int total= 0;
  
  for (var i = 0; i < denominacion.length; i++) {
  total += denominacion[i] * cantidad[i];
  }
  
  print("El total de billetes que hay en el banco es: \$$total");
}
















