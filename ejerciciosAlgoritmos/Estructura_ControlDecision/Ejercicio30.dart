void main() {
  int A= 3;
  int B= 5;
  int C= 7;
  int D= 9;
  
  //Juntar los números, formando un entero positivo.
  int N= A * 1000 + B * 100 + C * 10 + D;
  
  //Calcular el residuo.
  int residuo= N % 100;
  
  int numeroRedondeado;
  
  if(residuo>=50) {
    numeroRedondeado= ((N ~/ 100) + 1) * 100; // ~/ -> división entera.
    print("La cifra redondeada es $numeroRedondeado");
  } else {
    numeroRedondeado= (N ~/ 100) * 100;
    print("La cifra redondeada es $numeroRedondeado");
  }
}
































