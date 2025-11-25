void main() {
  int sueldoTrabajador = 50000;
  
  //Condicional para evaluar cuánto porcentaje se le sumará al sueldo.
  if (sueldoTrabajador < 40000) {
    double aumentoSueldo = sueldoTrabajador + (sueldoTrabajador * 0.15);
    print("Su sueldo es de \$${aumentoSueldo.round()} pesos con un 15%");
  } else {
    double aumentoSueldo2 = sueldoTrabajador + (sueldoTrabajador * 0.12);
    print("Su sueldo es de \$${aumentoSueldo2.round()} pesos con un 12%");
  }
}



























