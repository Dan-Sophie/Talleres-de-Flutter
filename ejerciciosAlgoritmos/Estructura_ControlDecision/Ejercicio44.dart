void main() {
  double T = 2000000;   // inversión total
  double H = 800000;    // monto de la hipoteca
  double B = 300000;    // dinero en la cuenta

  double X; // aporte del interesado
  double S; // aporte del socio
  double M; // hipoteca usada
  double A; // dinero tomado de la cuenta

  if (H < 1000000) {
    // Hipoteca pequeña: cada uno pone 50%
    X = T * 0.5;
    S = T * 0.5;

    // El interesado usa la hipoteca primero
    M = (H < X) ? H : X;
    A = X - M; // lo que falte sale de su cuenta

  } else {
    // Hipoteca grande (>= 1.000.000)

    if (H >= T) {
      // La hipoteca alcanza para todo
      X = T;
      S = 0;
      M = T;
      A = 0;

    } else {
      // Hipoteca alta pero insuficiente
      double R = T - H; // resto por cubrir

      S = R / 2;
      X = H + (R / 2);

      M = H;       // se usa toda la hipoteca
      A = R / 2;   // falta que pone el interesado
    }
  }

  print("Aporte del interesado: \$${X}");
  print("Aporte del socio: \$${S}");
  print("Hipoteca usada: \$${M}");
  print("Dinero tomado de la cuenta: \$${A}");
}












































