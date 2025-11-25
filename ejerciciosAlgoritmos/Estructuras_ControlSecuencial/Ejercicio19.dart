void main() {
  int presupuestoTotal= 1000000;
  
  
  //Calcular el presupuesto que le corresponde a cada área.
  double presupuestoGinecologia= presupuestoTotal * 0.4;
  double presupuestoTraumatologia= presupuestoTotal * 0.3;
  double presupuestoPediatria= presupuestoTotal * 0.3;
  
  //Imprimir los resuoltados.
  print("El presupuesto para el área de Ginecología es de \$${presupuestoGinecologia.round()} pesos.");
  print("El presupuesto para el área de Traumatología es de \$${presupuestoTraumatologia.round()} pesos.");
  print("El presupuesto para el área de Pediatría es de \$${presupuestoPediatria.round()} pesos.");
}




















