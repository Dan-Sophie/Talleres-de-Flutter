class Libro {
  String codigo;
  String genero;
  int paginas;

  Libro(this.codigo, this.genero, this.paginas);
}

class Autor {
  String apellido;
  List<Libro> libros;

  Autor(this.apellido, this.libros);
}

void main() {
  // Datos directos
  final autores = [
    Autor('Gomez', [
      Libro('L1', 'ciencia ficción', 300),
      Libro('L2', 'romance', 200),
    ]),
    Autor('Perez', [
      Libro('L3', 'ciencia ficción', 400),
      Libro('L4', 'terror', 150),
      Libro('L5', 'romance', 180),
    ]),
    Autor('Lopez', [
      Libro('L6', 'accion', 250),
    ]),
  ];

  int totalLibros = 0;
  int totalCF = 0;
  int totalRomance = 0;

  String autorMasLibros = '';
  int maxLibros = -1;

  // Recorrer autores
  for (var autor in autores) {
    int paginasAutor = 0;
    Libro? mayor; // Libro con más páginas

    // Recorrer libros del autor
    for (var libro in autor.libros) {
      totalLibros++;
      paginasAutor += libro.paginas;

      // Conteos simples
      if (libro.genero == 'ciencia ficción') totalCF++;
      if (libro.genero == 'romance') totalRomance++;

      // Detectar mayor libro
      if (mayor == null || libro.paginas > mayor.paginas) {
        mayor = libro;
      }
    }

    // Autor con más libros
    if (autor.libros.length > maxLibros) {
      maxLibros = autor.libros.length;
      autorMasLibros = autor.apellido;
    }

    // Mostrar resumen del autor
    print('Autor: ${autor.apellido} - Total páginas: $paginasAutor '
          '- Libro mayor: ${mayor!.codigo} (${mayor.paginas} pag)');
  }

  // Porcentaje redondeado con round()
  double porcentajeCF = totalLibros == 0
      ? 0
      : ((totalCF / totalLibros) * 100).roundToDouble();

  print('\nPorcentaje de libros de ciencia ficción: $porcentajeCF%');
  print('Cantidad de libros de ciencia ficción: $totalCF');
  print('Cantidad de libros de romance: $totalRomance');
  print('Autor con mayor cantidad de libros: $autorMasLibros - $maxLibros libros');
}
























































































