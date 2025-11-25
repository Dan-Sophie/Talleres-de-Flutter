class Vendedor {
  String codigo;
  int unidades;
  double monto;

  Vendedor(this.codigo, this.unidades, this.monto);
}

class Canal {
  String codigo;
  List<Vendedor> vendedores;

  Canal(this.codigo, this.vendedores);
}

class Ciudad {
  String codigo;
  String nombre;
  int esperadoUnidades;
  List<Canal> canales;

  Ciudad(this.codigo, this.nombre, this.esperadoUnidades, this.canales);
}

class Estado {
  String codigo;
  String nombre;
  List<Ciudad> ciudades;

  Estado(this.codigo, this.nombre, this.ciudades);
}

void main() {
  // Datos cargados manualmente
  final estados = [
    Estado('01', 'EstadoA', [
      Ciudad('0101', 'Ciudad1', 1000, [
        Canal('C1', [
          Vendedor('11001', 100, 1000.0),
          Vendedor('12002', 200, 3000.0)
        ]),
        Canal('C2', [
          Vendedor('11003', 50, 500.0)
        ])
      ]),
      Ciudad('0102', 'Ciudad2', 800, [
        Canal('C3', [
          Vendedor('12004', 300, 4500.0)
        ])
      ])
    ]),
    Estado('02', 'EstadoB', [
      Ciudad('0201', 'Ciudad3', 600, [
        Canal('C4', [
          Vendedor('11005', 80, 800.0),
          Vendedor('12006', 120, 1800.0)
        ])
      ])
    ])
  ];

  for (var est in estados) {
    print('--- Estado ${est.codigo} ${est.nombre} ---');

    int ciudadesNoCumplen = 0;
    int ciudades40a60 = 0;
    double netoEstado = 0;

    for (var ciu in est.ciudades) {
      int unidadesTotales = 0;
      double bruto = 0;
      double comTienda = 0;
      double comCalle = 0;

      String canalMayor = '';
      double mayorNeto = -1;

      String vendedorMin = '';
      int minUnidades = 999999;

      for (var canal in ciu.canales) {
        double netoCanal = 0;

        for (var v in canal.vendedores) {
          unidadesTotales += v.unidades;
          bruto += v.monto;
          netoCanal += v.monto;

          // vendedor con menos unidades
          if (v.unidades < minUnidades) {
            minUnidades = v.unidades;
            vendedorMin = v.codigo;
          }

          // comisiones según el tipo
          String tipo = v.codigo.substring(0, 2);
          if (tipo == '11') {
            comTienda += v.monto * 0.10;
          } else if (tipo == '12') {
            comCalle += v.monto * 0.15;
          }
        }

        // canal con mayor neto
        if (netoCanal > mayorNeto) {
          mayorNeto = netoCanal;
          canalMayor = canal.codigo;
        }
      }

      netoEstado += bruto;

      // porcentaje redondeado con round()
      int porc = ((unidadesTotales / ciu.esperadoUnidades) * 100).round();

      if (porc < 100) ciudadesNoCumplen++;
      if (porc >= 140 && porc <= 160) ciudades40a60++;

      print(
        'Ciudad ${ciu.codigo} - ${ciu.nombre} '
        '- Unidades: $unidadesTotales '
        '- Bruto: \$${bruto.round()} '
        '- Com. tienda: \$${comTienda.round()} '
        '- Com. calle: \$${comCalle.round()} '
        '- Canal mayor neto: $canalMayor '
        '- Vendedor con menos unidades: $vendedorMin'
      );
    }

    // porcentaje redondeado con round()
    int porcNoCumplen =
        (est.ciudades.isEmpty) ? 0 : ((ciudadesNoCumplen / est.ciudades.length) * 100).round();

    print(
      'Estado ${est.codigo} '
      '- Neto vendido: \$${netoEstado.round()} '
      '- % ciudades sin cumplir: ${porcNoCumplen}% '
      '- Ciudades 40%-60% sobre esperado: $ciudades40a60\n'
    );
  }
}


























































































