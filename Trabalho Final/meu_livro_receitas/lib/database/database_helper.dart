import 'package:sembast/sembast.dart';
import 'package:sembast_web/sembast_web.dart';

import '../models/receita_local.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instance = DatabaseHelper._();

  static const String _databaseName = 'meu_livro_receitas.db';
  final StoreRef<int, Map<String, Object?>> _store =
      intMapStoreFactory.store('receitas');

  Database? _database;

  Future<void> init() async {
    _database ??= await databaseFactoryWeb.openDatabase(_databaseName);
  }

  Database get _db {
    final database = _database;
    if (database == null) {
      throw StateError('O banco de dados ainda não foi inicializado.');
    }
    return database;
  }

  Future<int> inserir(ReceitaLocal receita) {
    return _store.add(_db, receita.toMap());
  }

  Future<List<ReceitaLocal>> listarTodas() async {
    final registros = await _store.find(_db);
    return registros
        .map((registro) =>
            ReceitaLocal.fromMap(registro.key.toString(), registro.value))
        .toList()
      ..sort((a, b) => a.nome.toLowerCase().compareTo(b.nome.toLowerCase()));
  }

  Future<void> atualizar(int id, ReceitaLocal receita) async {
    await _store.record(id).update(_db, receita.toMap());
  }

  Future<void> excluir(int id) async {
    await _store.record(id).delete(_db);
  }
}
