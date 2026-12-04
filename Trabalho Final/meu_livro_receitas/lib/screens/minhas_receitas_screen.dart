import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/receita_local.dart';
import '../widgets/formulario_receita.dart';
import '../widgets/receita_card.dart';
import 'detalhes_screen.dart';

class MinhasReceitasScreen extends StatefulWidget {
  const MinhasReceitasScreen({super.key});

  @override
  State<MinhasReceitasScreen> createState() => _MinhasReceitasScreenState();
}

class _MinhasReceitasScreenState extends State<MinhasReceitasScreen> {
  List<ReceitaLocal> _receitas = [];
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregarReceitas();
  }

  Future<void> _carregarReceitas() async {
    setState(() => _carregando = true);
    final dados = await DatabaseHelper.instance.listarTodas();
    if (!mounted) return;
    setState(() {
      _receitas = dados;
      _carregando = false;
    });
  }

  Future<void> _abrirFormulario({ReceitaLocal? receita}) async {
    final resultado = await Navigator.push<ReceitaLocal>(
      context,
      MaterialPageRoute(
        builder: (_) => FormularioReceita(receita: receita),
      ),
    );

    if (resultado == null) return;

    if (receita == null) {
      await DatabaseHelper.instance.inserir(resultado);
    } else {
      final id = int.tryParse(receita.id);
      if (id != null) {
        await DatabaseHelper.instance.atualizar(id, resultado);
      }
    }

    await _carregarReceitas();
  }

  Future<void> _excluir(ReceitaLocal receita) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir receita?'),
        content: Text('Deseja excluir "${receita.nome}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    final id = int.tryParse(receita.id);
    if (id != null) {
      await DatabaseHelper.instance.excluir(id);
      await _carregarReceitas();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Minhas receitas')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirFormulario(),
        icon: const Icon(Icons.add),
        label: const Text('Nova receita'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: _carregando
              ? const Center(child: CircularProgressIndicator())
              : _receitas.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text(
                          'Sua coleção está vazia. Cadastre uma receita ou salve uma receita encontrada na pesquisa.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: _receitas.length,
                      itemBuilder: (context, index) {
                        final receita = _receitas[index];
                        return Column(
                          children: [
                            ReceitaCard(
                              receita: receita,
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DetalhesScreen(
                                    receita: receita,
                                  ),
                                ),
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton.icon(
                                  onPressed: () =>
                                      _abrirFormulario(receita: receita),
                                  icon: const Icon(Icons.edit),
                                  label: const Text('Editar'),
                                ),
                                TextButton.icon(
                                  onPressed: () => _excluir(receita),
                                  icon: const Icon(Icons.delete_outline),
                                  label: const Text('Excluir'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                          ],
                        );
                      },
                    ),
        ),
      ),
    );
  }
}
