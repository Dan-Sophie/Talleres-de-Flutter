// Según el peso total del equipaje del pasajero.
double tarifa(double peso) {
  if (peso >= 1 && peso <= 3) return 0;
  if (peso > 3 && peso <= 6) return 600;
  if (peso > 6 && peso <= 9) return 1200;
  if (peso > 9 && peso <= 12) return 1500;
  if (peso > 12 && peso <= 15) return 2000;
  return 2500; // Más de 15 kg
}

void main() {
  int totalVuelos = 2;

  int totalPasajeros = 0;
  int pasajerosSinPago = 0;

  // --- Procesar cada vuelo ---
  for (int v = 1; v <= totalVuelos; v++) {
    int numeroVuelo = v;

    // Cantidad de pasajeros del vuelo (ejemplo)
    int cantidadPasajeros = 2;

    double montoTotalVuelo = 0;

    // Acumuladores para mayor y menor peso del vuelo
    double mayorPesoVuelo = -1;
    double menorPesoVuelo = -1;

    String nombreMayor = "";
    String codigoMayor = "";
    String nombreMenor = "";
    String codigoMenor = "";

    // --- Procesar los pasajeros del vuelo ---
    for (int p = 1; p <= cantidadPasajeros; p++) {
      String nombre = "Pasajero$p";
      String codigoAbordo = "C$p";

      totalPasajeros++;

      // Cantidad de maletas del pasajero (ejemplo)
      int cantidadMaletas = 2;

      double pesoTotal = 0;

      // Variables para maleta más pesada
      double mayorMaletaPeso = 0;
      String mayorMaletaCodigo = "";

      // --- Leer las maletas ---
      for (int m = 1; m <= cantidadMaletas; m++) {
        String codigoMaleta = "M$p$m";
        double peso = 2.5 * m; // ejemplo: cada maleta pesa distinto

        pesoTotal += peso;

        if (peso > mayorMaletaPeso) {
          mayorMaletaPeso = peso;
          mayorMaletaCodigo = codigoMaleta;
        }
      }

      // --- Calcular el monto a pagar ---
      double monto = tarifa(pesoTotal) * pesoTotal;
      montoTotalVuelo += monto;

      if (monto == 0) {
        pasajerosSinPago++;
      }

      // --- i. Datos del pasajero ---
      print("Vuelo $numeroVuelo | $codigoAbordo | $nombre | Peso total: $pesoTotal kg | Monto: $monto");

      // --- ii. Maleta más pesada ---
      print("Vuelo $numeroVuelo | $nombre | Maleta más pesada: $mayorMaletaCodigo");

      // --- iii. Actualizar mayor y menor peso del vuelo ---
      if (menorPesoVuelo == -1 || pesoTotal < menorPesoVuelo) {
        menorPesoVuelo = pesoTotal;
        nombreMenor = nombre;
        codigoMenor = codigoAbordo;
      }

      if (pesoTotal > mayorPesoVuelo) {
        mayorPesoVuelo = pesoTotal;
        nombreMayor = nombre;
        codigoMayor = codigoAbordo;
      }
    }

    // --- iii. Imprimir resultados del vuelo ---
    print("\nResultados del vuelo $numeroVuelo:");
    print("Mayor peso: $mayorPesoVuelo kg | $codigoMayor | $nombreMayor");
    print("Menor peso: $menorPesoVuelo kg | $codigoMenor | $nombreMenor");

    // --- iv. Monto total del vuelo ---
    print("Monto total cancelado por equipaje: $montoTotalVuelo\n");
  }

  // --- v. Porcentaje de pasajeros sin pago ---
  double porcentaje = (pasajerosSinPago / totalPasajeros) * 100;
  print("Porcentaje de pasajeros sin pago: $porcentaje%");
}



































































