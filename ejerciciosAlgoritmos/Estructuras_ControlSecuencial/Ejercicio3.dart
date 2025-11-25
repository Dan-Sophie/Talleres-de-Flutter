void main() {
  int sueldoBase= 250700;
  int venta1= 3000;
  int venta2= 4000;
  int venta3= 1550;
  double tasaComision= 0.10;
  
  //Sumamos las 3 ventas realizadas.
  int totalVentas= venta1 + venta2 + venta3;
  
  //Aplicar el 10% (0.10) sobre el total de las ventas.
  double comision= totalVentas * tasaComision;
  
  //Calcular el sueldo final con comisiones incluídas.
  double sueldoTotal= sueldoBase + comision;
  print("Las comisiones obtenidas son de: \$${comision.round()} pesos");
  print("El sueldo final del empleado es de: \$${sueldoTotal.round()} pesos");
}











