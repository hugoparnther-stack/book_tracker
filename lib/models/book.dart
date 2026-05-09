class Book {
  final int? id; // El ID es opcional porque la base de datos lo genera solo
  final String title;
  final String author;
  final int status; // 0 = To Read, 1 = Reading, 2 = Read

  Book({
    this.id,
    required this.title,
    required this.author,
    this.status = 0, // Por defecto, un libro nuevo empieza "Por leer"
  });

  // Convierte un objeto 'Book' en un Mapa (clave: valor)
  // Útil para insertar datos en bases de datos como SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'status': status,
    };
  }

  // Crea un objeto 'Book' a partir de un Mapa
  // Útil cuando recuperas datos de la base de datos
  factory Book.fromMap(Map<String, dynamic> map) {
    return Book(
      id: map['id'],
      title: map['title'],
      author: map['author'],
      status: map['status'],
    );
  }
}