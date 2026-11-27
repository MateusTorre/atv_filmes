class Filme {
  final int? id; // criado pelo SQLite (AUTOINCREMENT)
  final String titulo;
  final bool assistido;

  Filme({this.id, required this.titulo, this.assistido = false});

  /// Converte o objeto para Map (false -> 0, true -> 1).
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'titulo': titulo,
      'assistido': assistido ? 1 : 0,
    };
  }

  /// Cria o objeto a partir de uma linha do banco (0 -> false, 1 -> true).
  factory Filme.fromMap(Map<String, dynamic> map) {
    return Filme(
      id: map['id'] as int?,
      titulo: map['titulo'] as String,
      assistido: (map['assistido'] as int) == 1,
    );
  }

  Filme copyWith({int? id, String? titulo, bool? assistido}) {
    return Filme(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      assistido: assistido ?? this.assistido,
    );
  }
}
