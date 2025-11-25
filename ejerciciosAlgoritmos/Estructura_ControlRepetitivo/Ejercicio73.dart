void main() {
  // Fecha límite para validar pagarés
  String fechaCorte = "20/02/2025";

  double acumMaximosNacionales = 0; 
  int cantidadAgencias = 0;


  String codEstado1 = "01";
  double totalEstado1 = 0;

  double menorAg1 = double.infinity;
  double mayorAg1 = -1;
  String codAgMenor1 = "";
  String codAgMayor1 = "";

  String codAg101 = "101";
  double totalAg101 = 0;

  // Cliente único de esta agencia
  String cli1_cod = "C001";
  String cli1_nombre = "Juan Pérez";
  String cli1_dir = "Av. Central";

  // Pagarés del cliente (2 pagarés)
  String cli1_f1 = "15/02/2025";  
  double cli1_m1 = 500;

  String cli1_f2 = "25/02/2025";
  double cli1_m2 = 300;

  double cli1_total = 0;
  int cli1_pagPend = 0;

  print("RECIBO CLIENTE $cli1_cod");
  print("Nombre: $cli1_nombre");
  print("Dirección: $cli1_dir");
  print("Estado: $codEstado1");
  print("Agencia: $codAg101");
  print("Detalle:");

  // Pagaré 1
  if (cli1_f1.compareTo(fechaCorte) <= 0) {
    cli1_total += cli1_m1;
    cli1_pagPend++;
    print(" -> $cli1_f1 | \$${cli1_m1.round()}");
  }

  // Pagaré 2
  if (cli1_f2.compareTo(fechaCorte) <= 0) {
    cli1_total += cli1_m2;
    cli1_pagPend++;
    print(" -> $cli1_f2 | \$${cli1_m2.round()}");
  }

  print("Total pagarés: $cli1_pagPend");
  print("Total adeudado: ${cli1_total.round()}\n");

  // Acumular en agencia
  totalAg101 = cli1_total;


  print("AGENCIA $codAg101");
  print("Clientes con deuda: ${cli1_total > 0 ? 1 : 0}");
  print("Monto total adeudado: ${totalAg101.round()}");
  print("Cliente mayor deuda: $cli1_cod\n");

  // Actualización para estado
  totalEstado1 += totalAg101;
  menorAg1 = totalAg101;
  mayorAg1 = totalAg101;
  codAgMenor1 = codAg101;
  codAgMayor1 = codAg101;

  // Para promedio nacional (solo máximos de cada agencia)
  acumMaximosNacionales += mayorAg1;
  cantidadAgencias++;

  print("ESTADO $codEstado1");
  print("Total adeudado: ${totalEstado1.round()}");
  print("Agencia menor deuda: $codAgMenor1");
  print("Agencia mayor deuda: $codAgMayor1\n");


  String codEstado2 = "02";
  double totalEstado2 = 0;

  double menorAg2 = double.infinity;
  double mayorAg2 = -1;
  String codAgMenor2 = "";
  String codAgMayor2 = "";

  String codAg201 = "201";
  double totalAg201 = 0;

  // Cliente único
  String cli2_cod = "C010";
  String cli2_nombre = "María López";
  String cli2_dir = "Calle Norte";

  // Pagarés
  String cli2_f1 = "10/02/2025";
  double cli2_m1 = 900;

  String cli2_f2 = "22/02/2025";
  double cli2_m2 = 700;

  double cli2_total = 0;
  int cli2_pagPend = 0;

  print("RECIBO CLIENTE $cli2_cod");
  print("Nombre: $cli2_nombre");
  print("Dirección: $cli2_dir");
  print("Estado: $codEstado2");
  print("Agencia: $codAg201");
  print("Detalle:");

  if (cli2_f1.compareTo(fechaCorte) <= 0) {
    cli2_total += cli2_m1;
    cli2_pagPend++;
    print(" -> $cli2_f1 | \$${cli2_m1.round()}");
  }

  if (cli2_f2.compareTo(fechaCorte) <= 0) {
    cli2_total += cli2_m2;
    cli2_pagPend++;
    print(" -> $cli2_f2 | \$${cli2_m2.round()}");
  }

  print("Total pagarés: $cli2_pagPend");
  print("Total adeudado: ${cli2_total.round()}\n");

  totalAg201 = cli2_total;

  print("AGENCIA $codAg201");
  print("Clientes con deuda: ${cli2_total > 0 ? 1 : 0}");
  print("Monto total adeudado: ${totalAg201.round()}");
  print("Cliente mayor deuda: $cli2_cod\n");

  // Actualizar estado
  totalEstado2 += totalAg201;
  menorAg2 = totalAg201;
  mayorAg2 = totalAg201;
  codAgMenor2 = codAg201;
  codAgMayor2 = codAg201;

  acumMaximosNacionales += mayorAg2;
  cantidadAgencias++;

  print("ESTADO $codEstado2");
  print("Total adeudado: ${totalEstado2.round()}");
  print("Agencia menor deuda: $codAgMenor2");
  print("Agencia mayor deuda: $codAgMayor2\n");

  
  double promedioNacional =
      cantidadAgencias > 0 ? acumMaximosNacionales / cantidadAgencias : 0;

  print("PROMEDIO NACIONAL (máximos por agencia)");
  print("Promedio nacional: ${promedioNacional.round()}");
}













































































