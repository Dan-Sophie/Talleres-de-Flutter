void main() {
  String nombreEmpleado= "Mario Alejandro";
  int horasNormalesTrabajadas= 8;
  int pagoHoraNormal= 500; 
  int horasExtraTrabajadas= 3;
  int hijos=0;
  
  //Calculamos cuánto dinero le corresponde al trabajador por las horas extra.
  double sueldoBase= horasNormalesTrabajadas * pagoHoraNormal * (horasExtraTrabajadas * 0.25);
  
  //Calcular las deducciones
  double paroForzoso= sueldoBase - 0.5;
  double politicaHabitacional= sueldoBase - 0.2;
  double cajaAhorro= sueldoBase - 0.7;
  double totalDeducciones= paroForzoso + politicaHabitacional + cajaAhorro;
  
  //Calcular las asignaciones.
  int subsidioxHijos= hijos * 17300;
  int totalAsignaciones= 25000 + subsidioxHijos + 18000;
  
  //Calcular el sueldo neto del trabajador e imprimir resultados.
  double sueldoNeto= sueldoBase + totalDeducciones + totalAsignaciones;
  print("El sueldo neto del empleado $nombreEmpleado es de: \$$sueldoNeto pesos.");
}














