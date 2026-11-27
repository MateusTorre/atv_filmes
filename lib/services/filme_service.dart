import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/filme.dart';

/// Responsável por todo o acesso ao SQLite.
class FilmeService {
  static const String _nomeBanco = 'filmes.db';
  static const String _tabela = 'filmes';

  Database? _db;

  /// Abre (ou cria) o banco de dados.
  Future<Database> abrirBanco() async {
    if (_db != null) return _db!;

    final caminho = join(await getDatabasesPath(), _nomeBanco);
    _db = await openDatabase(
      caminho,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tabela (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            titulo TEXT NOT NULL,
            assistido INTEGER NOT NULL
          )
        ''');
      },
    );
    return _db!;
  }

  /// INSERT -> cadastrar filme. Retorna o id gerado pelo SQLite.
  Future<int> inserir(Filme filme) async {
    final db = await abrirBanco();
    return db.insert(_tabela, filme.toMap());
  }

  /// SELECT -> buscar filmes.
  Future<List<Filme>> listar() async {
    final db = await abrirBanco();
    final linhas = await db.query(_tabela, orderBy: 'id ASC');
    return linhas.map(Filme.fromMap).toList();
  }

  /// UPDATE -> marcar/desmarcar como assistido.
  Future<int> atualizarAssistido(int id, bool assistido) async {
    final db = await abrirBanco();
    return db.update(
      _tabela,
      {'assistido': assistido ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
