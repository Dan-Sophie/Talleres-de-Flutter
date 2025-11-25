void main() {
  double capital= 1000;
  double tasa= 0.06;
  int semanas= 2;
  
  int dias= semanas * 7;
  double capitalTotal= capital;
  
  for (int i=1; i <= dias; i++){
    double interes = capitalTotal * tasa / 365;
    capitalTotal += interes;
  }
  
  print("Capital total acumulado después de $semanas semanas: ${capitalTotal.round()}");
}

























































