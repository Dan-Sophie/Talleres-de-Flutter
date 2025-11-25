void main() {
  int a= 25;
  int b= 7;
  
  int resultado= multiplicacionRusa(a, b);
  print("$a x $b= $resultado");
}


  int multiplicacionRusa(int a, int b) {
    int A= a;
    int B= b;
    int suma= 0;
    
    while (A > 1) {
      
      if (A % 2 != 0) {
        suma += B;
      }
      
      A = A ~/ 2;
      B= B * 2;
    }
    suma += B;
    
    return suma;
}




























































