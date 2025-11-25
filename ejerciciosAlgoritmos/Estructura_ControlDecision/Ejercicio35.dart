void main() {
  int temperatura = 50;

  // Evaluar el deporte recomendado según la temperatura
  if (temperatura <= 10) {
    print("Usted debería practicar Esquí.");
  } else if (temperatura > 10 && temperatura <= 32) {
    print("Usted debería practicar Marcha.");
  } else if (temperatura > 32 && temperatura <= 70) {
    print("Usted debería practicar Golf.");
  } else if (temperatura > 70 && temperatura <= 85) {
    print("Usted debería practicar Tenis.");
  } else if (temperatura > 85) {
    print("Usted debería practicar Natación.");
  } else {
    print("No hay deporte clasificado con esa temperatura.");
  }
}




































