import 'receita.dart';

class ReceitaAPI extends Receita {
  const ReceitaAPI({
    required super.id,
    required super.nome,
    required super.imagemUrl,
    required super.categoria,
    required super.ingredientes,
    required super.preparo,
  });

  @override
  String get origem => 'API';

  factory ReceitaAPI.fromJson(Map<String, dynamic> json) {
    final ingredientes = <Ingrediente>[];

    for (var i = 1; i <= 20; i++) {
      final nome = (json['strIngredient$i'] ?? '').toString().trim();
      final quantidade = (json['strMeasure$i'] ?? '').toString().trim();

      if (nome.isNotEmpty) {
        ingredientes.add(
          Ingrediente(
            nome: nome,
            quantidade: quantidade,
          ),
        );
      }
    }

    return ReceitaAPI(
      id: (json['idMeal'] ?? '').toString(),
      nome: (json['strMeal'] ?? 'Receita sem nome').toString(),
      imagemUrl: (json['strMealThumb'] ?? '').toString(),
      categoria: (json['strCategory'] ?? 'Não informada').toString(),
      ingredientes: ingredientes,
      preparo: (json['strInstructions'] ?? 'Modo de preparo não informado')
          .toString(),
    );
  }
}
