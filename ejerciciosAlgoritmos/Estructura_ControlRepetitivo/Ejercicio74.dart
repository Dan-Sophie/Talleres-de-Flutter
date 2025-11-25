void main() {
  int n = 3;
  int limite = 120;

  int obrerosQueCumplen = 0;
  double totalGeneral = 0;

  String nombreMax = "";
  double maxProd = -1;

  String nombre1 = "Carlos";
  int l1 = 20, m1 = 22, mi1 = 18, j1 = 25, v1 = 21, s1 = 20;

  double total1 = (l1 + m1 + mi1 + j1 + v1 + s1).toDouble();
  double porc1 = (total1 / limite) * 100;

  print("\nObrero: $nombre1");
  print("Total semanal: $total1");
  print("Porcentaje respecto al límite: ${porc1.round()}%");

  if (total1 >= limite) obrerosQueCumplen++;
  if (total1 > maxProd) {
    maxProd = total1;
    nombreMax = nombre1;
  }

  totalGeneral += total1;

  String nombre2 = "María";
  int l2 = 25, m2 = 26, mi2 = 28, j2 = 24, v2 = 27, s2 = 29;

  double total2 = (l2 + m2 + mi2 + j2 + v2 + s2).toDouble();
  double porc2 = (total2 / limite) * 100;

  print("\nObrero: $nombre2");
  print("Total semanal: $total2");
  print("Porcentaje respecto al límite: ${porc2.round()}%");

  if (total2 >= limite) obrerosQueCumplen++;
  if (total2 > maxProd) {
    maxProd = total2;
    nombreMax = nombre2;
  }

  totalGeneral += total2;

  String nombre3 = "Luis";
  int l3 = 15, m3 = 18, mi3 = 17, j3 = 16, v3 = 19, s3 = 20;

  double total3 = (l3 + m3 + mi3 + j3 + v3 + s3).toDouble();
  double porc3 = (total3 / limite) * 100;

  print("\nObrero: $nombre3");
  print("Total semanal: $total3");
  print("Porcentaje respecto al límite: ${porc3.round()}%");

  if (total3 >= limite) obrerosQueCumplen++;
  if (total3 > maxProd) {
    maxProd = total3;
    nombreMax = nombre3;
  }

  totalGeneral += total3;

  double porcentajeCumplen = (obrerosQueCumplen / n) * 100;
  double promedio = totalGeneral / n;

  print("\nResultados:");
  print("Porcentaje que cumplió: ${porcentajeCumplen.round()}%");
  print("Mayor productor: $nombreMax con $maxProd bloques");
  print("Promedio semanal: ${promedio.round()}");
}
















































































