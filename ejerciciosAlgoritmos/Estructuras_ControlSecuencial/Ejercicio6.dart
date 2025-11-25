void main() {
  int mujeres= 12;
  int hombres= 23;
  int totalEstudiantes= 35;
  
  //Calculamos el porcentaje de cada género.
  double porcentajeMujeres= (mujeres / totalEstudiantes) * 100;
  double porcentajeHombres= (hombres / totalEstudiantes) * 100;
  
  print("El porcentaje de mujeres en el grupo es: ${porcentajeMujeres.round()}%");
  print("El porcentaje de hombres en el grupo es: ${porcentajeHombres.round()}%");
}










