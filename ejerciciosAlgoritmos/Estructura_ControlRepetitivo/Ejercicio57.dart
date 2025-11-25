void main() {
  double N= 25;
  double X = 0.1;
  double RN;
  double anterior;
  
  do {
    anterior= X;
    RN= (X + N / X) / 2;
    X= RN;
  } while ((RN - anterior). abs()>=0.000001);
  
  print("La raíz cuadrada aproximada de $N es: $RN");
}
























































