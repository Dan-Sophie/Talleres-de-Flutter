void main() {
  List<int> departamento1 = [25300, 32450, 15200];
  List<int> departamento2 = [15340, 20000, 15600];
  List<int> departamento3 = [20300, 19900, 9000];
  int sumaVentas1 = 0;
  int sumaVentas2 = 0;
  int sumaVentas3 = 0;
  int salario = 350000;

  // Sumar las ventas de cada departamento.
  for (int i = 0; i < departamento1.length; i++) {
    sumaVentas1 += departamento1[i];
  }
  for (int i = 0; i < departamento2.length; i++) {
    sumaVentas2 += departamento2[i];
  }
  for (int i = 0; i < departamento3.length; i++) {
    sumaVentas3 += departamento3[i];
  }

  // Calcular el porcentaje de las ventas de cada departamento.
  int totalVentas = sumaVentas1 + sumaVentas2 + sumaVentas3;
  double porcentaje = totalVentas * 0.33; // 33% del total de ventas (umbral de incentivo)
  double porcentajeDep1 = (sumaVentas1 / totalVentas) * 100;
  double porcentajeDep2 = (sumaVentas2 / totalVentas) * 100;
  double porcentajeDep3 = (sumaVentas3 / totalVentas) * 100;

  // Condicional para determinar qué departamento va a tener un aumento del 20%.
  // Nota: el aumento se calcula sobre el salario.
  if (porcentajeDep1 > 33) {
    double aumentoSalario1 = salario + (salario * 0.20);
    print("El salario aumentado para los vendedores del departamento 1 es de \$${aumentoSalario1.round()} pesos.");
  }
  if (porcentajeDep2 > 33) {
    double aumentoSalario2 = salario + (salario * 0.20);
    print("El salario aumentado para los vendedores del departamento 2 es de \$${aumentoSalario2.round()} pesos.");
  }
  if (porcentajeDep3 > 33) {
    double aumentoSalario3 = salario + (salario * 0.20);
    print("El salario aumentado para los vendedores del departamento 3 es de \$${aumentoSalario3.round()} pesos.");
  }
}































