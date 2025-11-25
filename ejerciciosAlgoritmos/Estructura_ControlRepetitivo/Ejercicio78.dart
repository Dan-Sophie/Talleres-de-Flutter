void main() {
  // Precios
  const double p1 = 10, p2 = 15, p3 = 20;

  // Datos de sucursales (fijos)
  var sucursales = [
    {
      "codigo": 10,
      "desc": "Sucursal Central",
      "esperado": 200000.0,
      "puntos": [
        {"codigo": 1001, "ventas": [50, 40, 60]},
        {"codigo": 1002, "ventas": [30, 20, 15]}
      ]
    },
    {
      "codigo": 20,
      "desc": "Sucursal Norte",
      "esperado": 150000.0,
      "puntos": [
        {"codigo": 2001, "ventas": [40, 35, 20]},
        {"codigo": 2002, "ventas": [25, 30, 45]},
        {"codigo": 2003, "ventas": [10, 15, 12]}
      ]
    }
  ];

  int cumplen = 0;

  // Procesar cada sucursal
  for (var s in sucursales) {
    // casteos para evitar Object?
    int codSuc = s["codigo"] as int;
    String desc = s["desc"] as String;
    double esperado = (s["esperado"] as num).toDouble();

    // 'puntos' es una lista dinámica, la casteamos
    final List<dynamic> puntos = s["puntos"] as List<dynamic>;

    double totalSucursal = 0;
    double mayorCom = -1;
    int mejorPV = 0;

    print("\nSUCURSAL $codSuc - $desc");

    // Procesar puntos de venta
    for (var pv in puntos) {
      int codPV = pv["codigo"] as int;
      // ventas son enteros (unidades), casteamos la lista y sus elementos
      final List<int> u = (pv["ventas"] as List).cast<int>();

      // monto = unidades * precio por producto
      double monto = u[0] * p1 + u[1] * p2 + u[2] * p3;
      double com = monto * 0.10; // comisión 10%

      // producto con menos unidades (solo 3 productos)
      int menor = 0;
      if (u[1] < u[menor]) menor = 1;
      if (u[2] < u[menor]) menor = 2;

      // Mostrar usando round() cuando corresponda
      print("\nPunto $codPV");
      print("Unidades: P1=${u[0]}, P2=${u[1]}, P3=${u[2]}");
      print("Monto vendido: \$${monto.round()}");
      print("Comisión: \$${com.round()}");
      print("Producto menos vendido: ${menor + 1}");

      totalSucursal += monto;

      if (com > mayorCom) {
        mayorCom = com;
        mejorPV = codPV;
      }
    }

    double porc = (totalSucursal / esperado) * 100;

    print("\n>>> Resumen Sucursal $codSuc <<<");
    print("Total vendido: \$${totalSucursal.round()}");
    print("Porcentaje alcanzado: ${porc.round()}%");
    print("PV con mayor comisión: $mejorPV (\$${mayorCom.round()})");

    if (totalSucursal >= esperado) cumplen++;
  }

  double porcentajeFinal = (cumplen / sucursales.length) * 100;
  print("\nRESULTADO FINAL");
  print("Sucursales que cumplieron: ${porcentajeFinal.round()}%");
}























































































