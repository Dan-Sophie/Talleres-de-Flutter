void main() {
  int categoria= 3;
  int sueldo= 350000;
  
  double aumentoSueldo=0;
  double sueldoFinal=0;
  
  if(categoria == 1) {
    aumentoSueldo= sueldo * 0.15;
    sueldoFinal= sueldo + aumentoSueldo;
  } else if (categoria == 2) {
    aumentoSueldo= sueldo * 0.1;
    sueldoFinal= sueldo + aumentoSueldo;
  } else if (categoria == 3) {
    aumentoSueldo= sueldo * 0.08;
    sueldoFinal= sueldo + aumentoSueldo; 
  } else if (categoria == 4) {
    aumentoSueldo= sueldo * 0.07;
    sueldoFinal= sueldo + aumentoSueldo; 
  } else {
    print("Categoría no válida. Por favor ingrese un número entre 1 y 4.");
  }
  print("La categoría es: $categoria.");
  print("El sueldo final del trabajador es de: \$${sueldoFinal.round()} pesos.");
}



































