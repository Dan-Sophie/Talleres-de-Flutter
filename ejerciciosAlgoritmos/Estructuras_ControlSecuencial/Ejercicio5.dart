void main() {
  List<double> notasParciales= [5.0, 3.5, 4.5];
  double notaExamFinal= 3.0;
  double notaTrabajoFinal= 4.2;
  double sumaNotas= 0.0;
  
  //Sumamos las califiaciones parciales.
  for (int i = 0; i<notasParciales.length; i ++) {
    sumaNotas+= notasParciales[i];
  }
  
  //Calculamos y obtenemos el porcentaje de cada uno.
  double promedioNP= (sumaNotas/notasParciales.length) * 0.55;
  double promedioEF= notaExamFinal * 0.30;
  double promedioTF= notaTrabajoFinal * 0.15; 
  
  //Calculamos el porcentaje final e imprimimos el resultado.
  double promedioFinal= promedioNP + promedioEF + promedioTF;
  print("Su promedio final para la asignatura es: $promedioFinal");
}









