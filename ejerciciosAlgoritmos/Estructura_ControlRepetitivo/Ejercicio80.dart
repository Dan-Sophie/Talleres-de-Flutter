class Persona {
  String estadoCodigo;
  String ciudadCodigo;
  String municipioCodigo;
  int edad;
  String nivel;     // N, B, S, P
  String situacion; // D o E

  Persona(this.estadoCodigo, this.ciudadCodigo, this.municipioCodigo,
      this.edad, this.nivel, this.situacion);
}

void main() {
  // Datos de ejemplo
  final datos = [
    Persona('01', '1001', '010001', 30, 'N', 'D'),
    Persona('01', '1001', '010001', 28, 'B', 'D'),
    Persona('01', '1002', '010002', 40, 'N', 'D'),
    Persona('02', '2001', '020001', 26, 'P', 'D'),
    Persona('02', '2001', '020001', 50, 'P', 'D'),
    Persona('02', '2002', '020002', 45, 'P', 'E'),
  ];

  // ---------- a) Municipios: desempleados + sin educación + >25 ----------
  final Map<String, int> muniTotal = {};
  final Map<String, int> muniCriterio = {};

  for (var p in datos) {
    // total por municipio
    muniTotal[p.municipioCodigo] = (muniTotal[p.municipioCodigo] ?? 0) + 1;

    // cumple criterio
    if (p.situacion == 'D' && p.nivel == 'N' && p.edad > 25) {
      muniCriterio[p.municipioCodigo] =
          (muniCriterio[p.municipioCodigo] ?? 0) + 1;
    }
  }

  print('--- Municipios (desempleados + sin educación + >25) ---');
  if (muniCriterio.isEmpty) {
    print('Ninguno');
  } else {
    muniCriterio.forEach((m, c) => print('$m : $c'));
  }

  // ---------- b) Ciudades donde ese grupo > 50% del total ----------
  final Map<String, int> ciudadTotal = {};
  final Map<String, int> ciudadCriterio = {};

  for (var p in datos) {
    ciudadTotal[p.ciudadCodigo] = (ciudadTotal[p.ciudadCodigo] ?? 0) + 1;

    if (p.situacion == 'D' && p.nivel == 'N' && p.edad > 25) {
      ciudadCriterio[p.ciudadCodigo] =
          (ciudadCriterio[p.ciudadCodigo] ?? 0) + 1;
    }
  }

  print('\nCiudades con >50% de esas personas:');
  bool alguna = false;
  ciudadCriterio.forEach((ciu, cant) {
    int tot = ciudadTotal[ciu] ?? 0;
    if (tot > 0) {
      double porc = (cant / tot) * 100;
      int porcR = porc.round(); // usar round() para redondear
      if (porcR > 50) {
        print('$ciu (${porcR}%)');
        alguna = true;
      }
    }
  });
  if (!alguna) print('Ninguna');

  // ---------- c) Estado con mayor % de profesionales desempleados ----------
  final Map<String, int> estTotal = {};
  final Map<String, int> estProfDes = {};

  for (var p in datos) {
    estTotal[p.estadoCodigo] = (estTotal[p.estadoCodigo] ?? 0) + 1;

    if (p.nivel == 'P' && p.situacion == 'D') {
      estProfDes[p.estadoCodigo] = (estProfDes[p.estadoCodigo] ?? 0) + 1;
    }
  }

  String estMayor = '';
  int mayorPorc = -1; // guardamos porcentaje redondeado como int

  estTotal.forEach((estado, tot) {
    int prof = estProfDes[estado] ?? 0;
    if (tot > 0) {
      double porc = (prof / tot) * 100;
      int porcR = porc.round(); // redondeo con round()
      if (porcR > mayorPorc) {
        mayorPorc = porcR;
        estMayor = estado;
      }
    }
  });

  if (estMayor == '') {
    print('\nNo hay estados con profesionales desempleados registrados.');
  } else {
    print(
        '\nEstado con mayor % de profesionales desempleados: $estMayor - ${mayorPorc}%');
  }
}


























































































