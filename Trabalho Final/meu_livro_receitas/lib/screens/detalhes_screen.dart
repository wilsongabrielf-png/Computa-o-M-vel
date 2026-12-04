import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/receita.dart';
import '../models/receita_local.dart';
import 'minhas_receitas_screen.dart';

class DetalhesScreen extends StatelessWidget {
  final Receita receita;

  const DetalhesScreen({super.key, required this.receita});

  Future<void> _salvarNaColecao(BuildContext context) async {
    final receitaLocal = ReceitaLocal(
      id: '',
      nome: receita.nome,
      imagemUrl: receita.imagemUrl,
      categoria: receita.categoria,
      ingredientes: receita.ingredientes,
      preparo: receita.preparo,
    );

    await DatabaseHelper.instance.inserir(receitaLocal);

    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Receita adicionada à sua coleção!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes da receita')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (receita.imagemUrl.isNotEmpty)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    receita.imagemUrl,
                    height: 230,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const SizedBox(
                      height: 120,
                      child: Icon(Icons.restaurant, size: 64),
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              Text(
                receita.nome,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 6),
              Text('Categoria: ${receita.categoria}'),
              const SizedBox(height: 20),
              Text('Ingredientes', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              ...receita.ingredientes.map(
                (item) => ListTile(
                  dense: true,
                  leading: const Icon(Icons.circle, size: 8),
                  title: Text(item.nome),
                  trailing: Text(item.quantidade),
                ),
              ),
              const SizedBox(height: 16),
              Text('Modo de preparo',
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              SelectableText(receita.preparo),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () => _salvarNaColecao(context),
                icon: const Icon(Icons.bookmark_add),
                label: const Text('Salvar em minhas receitas'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
