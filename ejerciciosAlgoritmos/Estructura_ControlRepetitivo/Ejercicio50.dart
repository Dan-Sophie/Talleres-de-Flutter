void main() {
  int inicio = 97;   // Límite inferior del rango
  int fin = 1003;    // Límite superior del rango

  // Si inicio es par lo usamos; si es impar le sumamos 1 para llegar al siguiente par
  int primerPar = (inicio % 2 == 0) ? inicio : inicio + 1;

  // Si fin es par lo usamos; si es impar le restamos 1 para llegar al par anterior
  int ultimoPar = (fin % 2 == 0) ? fin : fin - 1;

  // Mostramos los pares que realmente se van a usar
  print("Primer par: $primerPar");
  print("Último par: $ultimoPar");

  // Calculamos cuántos pares hay entre primerPar y ultimoPar avanzando de 2 en 2
  int cantidad = ((ultimoPar - primerPar) ~/ 2) + 1;
  print("Cantidad de números pares: $cantidad");

  int suma = 0; // Aquí guardaremos la suma de todos los pares

  // Recorremos desde el primer par hasta el último, saltando de 2 en 2
  for (int i = primerPar; i <= ultimoPar; i += 2) {
    suma += i; // Vamos sumando cada número par
  }

  // Mostramos la suma total de todos los pares del rango
  print("La suma total de los números pares es: $suma");
}


















































