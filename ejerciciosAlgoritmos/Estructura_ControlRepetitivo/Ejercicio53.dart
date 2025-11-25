void main() {
  // Datos de ejemplo de empleados
  List<String> nombres = ['Ana', 'Luis', 'Pedro', 'Maria', 'John'];
  List<String> nacionalidades = ['V', 'V', 'E', 'E', 'E']; // V=Venezolano, E=Extranjero
  List<int> edades = [25, 40, 33, 28, 45];
  List<int> tipos = [1, 2, 3, 1, 2]; // Tipo de empleado: 1,2,3
  List<int> horasTrabajadas = [25, 10, 12, 20, 15];

  // Acumuladores y contadores
  double totalSueldos = 0;      // Total general a pagar
  int sumaEdades = 0;           // Para calcular promedio
  int contV1 = 0;               // Venezolanos tipo 1
  int contV2 = 0;               // Venezolanos tipo 2
  int contV3 = 0;               // Venezolanos tipo 3
  int contExImpar = 0;          // Extranjeros con edad impar

  // Recorrer cada empleado
  for (int i = 0; i < nombres.length; i++) {
    String nombre = nombres[i];
    String nacionalidad = nacionalidades[i];
    int edad = edades[i];
    int tipo = tipos[i];
    int horas = horasTrabajadas[i];

    // Sueldo bruto según tipo
    double pagoPorHora;
    if (tipo == 1) pagoPorHora = 5000;
    else if (tipo == 2) pagoPorHora = 10000;
    else pagoPorHora = 15000;

    double sueldoBruto = pagoPorHora * horas;

    // Seguro social si aplica
    double seguroSocial = sueldoBruto > 100000 ? sueldoBruto * 0.03 : 0;

    // Actualizar total de sueldos
    totalSueldos += sueldoBruto;

    // Acumular edades
    sumaEdades += edad;

    // Contadores de venezolanos por tipo
    if (nacionalidad == 'V') {
      if (tipo == 1) contV1++;
      else if (tipo == 2) contV2++;
      else contV3++;
    }

    // Contador de extranjeros con edad impar
    if (nacionalidad == 'E' && edad % 2 != 0) {
      contExImpar++;
    }

    // Mostrar info individual
    print('$nombre - Sueldo bruto: $sueldoBruto Bs, Seguro social: $seguroSocial Bs');
  }

  // Promedio de edad
  double promedioEdad = nombres.isNotEmpty ? sumaEdades / nombres.length : 0;

  // Mostrar resultados finales
  print('\n Totales finales:');
  print('Venezolanos tipo 1: $contV1');
  print('Venezolanos tipo 2: $contV2');
  print('Venezolanos tipo 3: $contV3');
  print('Extranjeros con edad impar: $contExImpar');
  print('Promedio de edad de todos los empleados: ${promedioEdad.toStringAsFixed(2)}');
  print('Total general a pagar en sueldos: $totalSueldos Bs');
}





















































