void main() {
  int capital= 450;
  double tasaInteres= 0.08;
  int tiempo= 1; 
  
  //Calcular el interés simple.
  double interes= capital * tasaInteres * tiempo;
  
  //Condicional para evaluar si reinvertirá o no.
  if(interes>= 7000) {
    double dineroFinal= capital + interes;
    print("Los intereses excedieron los \$7000 pesos. Su dinero es de \$${dineroFinal.round()} pesos.");
  } else {
    print("Los intereses no excedieron los \$7000 pesos. Su dinero es de \$${capital}");
  }
}


























