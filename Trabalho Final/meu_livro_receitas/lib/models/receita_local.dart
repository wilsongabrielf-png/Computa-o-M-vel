import 'receita.dart';

class ReceitaLocal extends Receita {
  const ReceitaLocal({
    required super.id,
    required super.nome,
    required super.imagemUrl,
    required super.categoria,
    required super.ingredientes,
    required super.preparo,
  });

  @override
  String get origem => 'Local';

  factory ReceitaLocal.fromMap(String id, Map<String, Object?> map) {
    final lista = (map['ingredientes'] as List? ?? []);
    final ingredientes = lista.map((item) {
      final dado = Map<String, Object?>.from(item as Map);
      return Ingrediente(
        nome: (dado['nome'] ?? '').toString(),
        quantidade: (dado['quantidade'] ?? '').toString(),
      );
    }).toList();

    return ReceitaLocal(
      id: id,
      nome: (map['nome'] ?? '').toString(),
      imagemUrl: (map['imagemUrl'] ?? '').toString(),
      categoria: (map['categoria'] ?? '').toString(),
      ingredientes: ingredientes,
      preparo: (map['preparo'] ?? '').toString(),
    );
  }

  Map<String, Object?> toMap() {
    return {
      'nome': nome,
      'imagemUrl': imagemUrl,
      'categoria': categoria,
      'ingredientes': ingredientes
          .map((item) => {
                'nome': item.nome,
                'quantidade': item.quantidade,
              })
          .toList(),
      'preparo': preparo,
    };
  }
}
