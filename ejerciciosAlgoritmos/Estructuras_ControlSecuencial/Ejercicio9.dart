void main() {
  int sueldoBase= 400;
  int horasTrabajadas= 30;
  int precioHora= 3200;
  double impuesto= 0.20;
  
  //Calculamos el dinero por las horas trabajadas.
  int dineroHT= precioHora * horasTrabajadas;
  
  //Sumar el dinero obtenido por las horas trabajadas al sueldo sueldoBase
  // y descontar los impuestos.
  double sueldoNeto= dineroHT + sueldoBase - impuesto;
  print("El sueldo neto del trabajador es de: \$${sueldoNeto.round()} pesos.");
}












