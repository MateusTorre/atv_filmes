import 'package:flutter/foundation.dart';

import '../models/filme.dart';
import '../services/filme_service.dart';

class FilmeViewModel extends ChangeNotifier {
  final FilmeService _service;

  FilmeViewModel({FilmeService? service}) : _service = service ?? FilmeService();

  // Apenas espelho dos dados para a tela; a persistência é feita pelo SQLite.
  List<Filme> _filmes = [];
  List<Filme> get filmes => List.unmodifiable(_filmes);

  bool _carregando = false;
  bool get carregando => _carregando;

  /// Busca os filmes salvos no SQLite (via Service).
  Future<void> carregarFilmes() async {
    _carregando = true;
    notifyListeners();

    _filmes = await _service.listar();

    _carregando = false;
    notifyListeners();
  }

  /// Salva um novo filme no SQLite e recarrega a lista.
  Future<void> adicionarFilme(String titulo) async {
    final texto = titulo.trim();
    if (texto.isEmpty) return;

    await _service.inserir(Filme(titulo: texto));
    _filmes = await _service.listar();
    notifyListeners();
  }

  /// Altera o status de assistido no SQLite e atualiza a lista.
  Future<void> alterarAssistido(Filme filme, bool assistido) async {
    if (filme.id == null) return;

    await _service.atualizarAssistido(filme.id!, assistido);
    _filmes = await _service.listar();
    notifyListeners();
  }
}
