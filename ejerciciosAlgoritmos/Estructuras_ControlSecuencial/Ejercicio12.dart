void main() {
  List<double> mathNotes= [5.0, 5.0, 4.0];
  List<double> physicsNotes= [3.5, 4.0];
  List<double> chemistryNotes=[5.0, 4.0, 3.0];
  
  double mathExam= 4.5;
  double physicsExam= 4.0;
  double chemistryExam= 3.0;
  double sumMathNotes= 0.0;
  double sumPhysicsNotes= 0.0;
  double sumChemistryNotes= 0.0;
  
  //Calcular el promedio en matemáticas.
  for (int i=0; i<mathNotes.length; i++) {
    sumMathNotes += mathNotes[i];
  }
  double mathProm= (sumMathNotes / mathNotes.length) * 0.1;
  double totalMathExam= mathExam * 0.9;
  double totalMathProm= mathProm + totalMathExam;
  
  //Calcular el promedio en física.
  for (int i=0; i<physicsNotes.length; i++) {
    sumPhysicsNotes += physicsNotes[i];
  }
  double physicsProm= (sumPhysicsNotes / physicsNotes.length) * 0.2;
  double totalPhysicsExam= physicsExam * 0.8;
  double totalPhysicsProm= physicsProm + totalPhysicsExam;
  
  //Calcular el promedio en química.
  for (int i=0; i<chemistryNotes.length; i++) {
    sumChemistryNotes += chemistryNotes[i];
  }
  double chemistryProm= (sumChemistryNotes / chemistryNotes.length) * 0.15;
  double totalChemistryExam= chemistryExam * 0.85;
  double totalChemistryProm= chemistryProm + totalChemistryExam;
  
  //Imprimir resultados.
  print("Su promedio total en Matemáticas es: ${totalMathProm.round()}");
  print("Su promedio total en Física es: ${totalPhysicsProm.round()}");
  print("Su promedio total en Química es: ${totalChemistryProm.round()}");
}















