class Ingrediente {
  final String nome;
  final String quantidade;

  const Ingrediente({
    required this.nome,
    required this.quantidade,
  });
}

abstract class Receita {
  final String id;
  final String nome;
  final String imagemUrl;
  final String categoria;
  final List<Ingrediente> ingredientes;
  final String preparo;

  const Receita({
    required this.id,
    required this.nome,
    required this.imagemUrl,
    required this.categoria,
    required this.ingredientes,
    required this.preparo,
  });

  // Cada tipo concreto informa de onde veio a receita.
  String get origem;
}
