void main() {
 int valorInicial= 450;
 int valorFinal= 950;
 int salto= 50;
 
 print("F   C   K   R");
 
 for (int i= valorInicial; i <= valorFinal; i= i + salto){
   double C= 5* (i - 32) / 9;
   double R= C + 273.15;
   double K = i + 459.67;
   
   print("$i ${C.round()} ${K.round()} ${R.round()}");
 }
}
















































