void main() {
  double pesoNinos= 0;
  double pesoJovenes= 0;
  double pesoAdultos= 0;
  double pesoViejos= 0;
  
  int contNinos= 0;
  int contJovenes= 0;
  int contAdultos= 0;
  int contViejos= 0;
  
  List<int> edades= [5, 10, 15, 20, 35, 42, 60, 75];
  List<double> pesos= [20, 30, 55, 60, 70, 80, 65, 68];
  
  for (int i =0; i<edades.length; i++) {
    int edad = edades[i];
    double peso= pesos [i];
    
    if (edad>=0 && edad<=12) {
      pesoNinos+= peso;
      contNinos ++;
    } else if (edad>=13 && edad<=29) {
      pesoJovenes+= peso;
      contJovenes ++;
    } else if (edad>=30 && edad<=59) {
      pesoAdultos+= peso;
      contAdultos ++;
    } else if (edad>= 60) {
      pesoViejos+= peso;
      contViejos ++;
    }
  }
  
  double promNinos= contNinos > 0 ? pesoNinos / contNinos: 0;
  double promJovenes= contJovenes > 0 ? pesoJovenes / contJovenes: 0;
  double promAdultos= contAdultos > 0 ? pesoAdultos / contAdultos: 0;
  double promViejos= contViejos > 0 ? pesoViejos / contViejos: 0;
  
  print("Promedio de peso de los niños: $promNinos kg.");
  print("Promedio de peso de los jóvenes: $promJovenes kg.");
  print("Promedio de peso de los adultos: $promAdultos kg");
  print("Promedio de peso de los viejos: $promViejos kg");
}




















































