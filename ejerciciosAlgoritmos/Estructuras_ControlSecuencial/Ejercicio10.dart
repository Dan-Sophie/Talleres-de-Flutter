void main() {
  int chelinesAustriacos = 55;
  int dragmasGriegos = 200;
  int pesetasIniciales = 355;
  
  //Convertir de Chelines Austríacos a Pesetas.
  double chelinesEnPesetas = chelinesAustriacos * 9.56871; //9.56871 -> 956.871 pesetas/100 chelines
  
  //Convertir de Dragmas Griegos a Francos Franceses. Conversión: Dragmas -> Pesetas -> Francos.
  double dragmasEnPesetas = dragmasGriegos * (88.607 / 100);
  double resultadoEnFrancos = dragmasEnPesetas / 20.110;
  
  //Convertir de Pesetas a Dólares y a Liras Italianas.
  double pesetasEnDolares = pesetasIniciales / 122.499;
  double pesetasEnLiras = pesetasIniciales * (100 / 9.289);
  
  //Imprimir resultados.
  print("$chelinesAustriacos chelines austríacos = ${chelinesEnPesetas.round()} pesetas");
  print("$dragmasGriegos dracmas griegos = ${resultadoEnFrancos.round()} francos franceses");
  print("$pesetasIniciales pesetas = ${pesetasEnDolares.round()} dólares");
  print("$pesetasIniciales pesetas = ${pesetasEnLiras.round()} liras italianas");
}













