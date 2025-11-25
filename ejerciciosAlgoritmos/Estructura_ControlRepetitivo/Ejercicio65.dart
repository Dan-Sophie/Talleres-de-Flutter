void main() {
  String nombre = "Carlos Pérez";
  String cedula = "12345678";
  int tipo = 1;        // 1=obrero, 2=administrativo, 3=ejecutivo
  int hijos = 3;       // máximo 5
  int asistencia = 29; // días asistidos

  // Sueldo básico
  int sueldoBasico = 0;
  if (tipo == 1) sueldoBasico = 100000;
  if (tipo == 2) sueldoBasico = 165500;
  if (tipo == 3) sueldoBasico = 250000;

  // Aportes
  double aporteHijos = (hijos > 5 ? 5 : hijos) * (sueldoBasico * 0.10);
  double aporteAsistencia = asistencia > 28 ? sueldoBasico * 0.05 : 0;

  // Deducciones
  double cajaAhorros = sueldoBasico * 0.10;
  double seguroSocial = sueldoBasico * 0.02;

  // Sueldo neto
  double sueldoNeto = sueldoBasico + aporteHijos + aporteAsistencia
                      - cajaAhorros - seguroSocial;

  print("Empleado: $nombre");
  print("Cédula: $cedula");
  print("Sueldo básico: $sueldoBasico");
  print("Caja de ahorros: $cajaAhorros");
  print("Seguro social: $seguroSocial");
  print("Sueldo neto: $sueldoNeto");
}


































































