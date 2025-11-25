void main() {
  int montoTotal = 640500;

  if (montoTotal > 500000) {
    double inversionEmpresa = montoTotal * 0.55;
    double creditoBanco = montoTotal * 0.30;
    double creditoFabricante = montoTotal - inversionEmpresa - creditoBanco;
    double interes = creditoFabricante * 0.20;
    double totalFabricante = creditoFabricante + interes;

    print("El monto superó los \$500000.");
    print("Inversión de la empresa: \$${inversionEmpresa.round()}");
    print("Crédito bancario: \$${creditoBanco.round()}");
    print("Pago al fabricante (con intereses): \$${totalFabricante.round()}");
  } 
  else {
    double inversionEmpresa = montoTotal * 0.70;
    double creditoFabricante = montoTotal - inversionEmpresa;
    double interes = creditoFabricante * 0.20;
    double totalFabricante = creditoFabricante + interes;

    print("El monto es \$$montoTotal");
    print("Inversión de la empresa: \$${inversionEmpresa.round()}");
    print("Pago al fabricante (con intereses): \$${totalFabricante.round()}");
  }
}






























