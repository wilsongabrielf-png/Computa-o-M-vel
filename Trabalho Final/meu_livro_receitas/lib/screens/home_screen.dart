import 'package:flutter/material.dart';

import '../models/receita_api.dart';
import '../services/api_service.dart';
import '../widgets/receita_card.dart';
import 'detalhes_screen.dart';
import 'minhas_receitas_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _pesquisaController = TextEditingController();
  final _apiService = ApiService();

  List<ReceitaAPI> _receitas = [];
  bool _carregando = false;
  String? _erro;
  bool _pesquisou = false;

  @override
  void dispose() {
    _pesquisaController.dispose();
    super.dispose();
  }

  Future<void> _pesquisar() async {
    final termo = _pesquisaController.text.trim();
    if (termo.isEmpty) {
      setState(() => _erro = 'Digite o nome de um prato ou ingrediente.');
      return;
    }

    setState(() {
      _carregando = true;
      _erro = null;
      _pesquisou = true;
      _receitas = [];
    });

    try {
      final resultado = await _apiService.pesquisarReceitas(termo);
      if (!mounted) return;
      setState(() => _receitas = resultado);
    } catch (erro) {
      if (!mounted) return;
      setState(() => _erro = 'Não foi possível buscar receitas. Verifique sua conexão e tente novamente.');
    } finally {
      if (mounted) setState(() => _carregando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu Livro de Receitas'),
        actions: [
          IconButton(
            tooltip: 'Minhas receitas',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const MinhasReceitasScreen(),
              ),
            ),
            icon: const Icon(Icons.menu_book),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Encontre sua próxima receita',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                const Text('Pesquise pelo nome de um prato, como chicken ou pasta.'),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _pesquisaController,
                        textInputAction: TextInputAction.search,
                        onSubmitted: (_) => _pesquisar(),
                        decoration: const InputDecoration(
                          hintText: 'Pesquisar receita...',
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: _carregando ? null : _pesquisar,
                      child: const Text('Buscar'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: _carregando
                      ? const Center(child: CircularProgressIndicator())
                      : _erro != null
                          ? Center(child: Text(_erro!))
                          : !_pesquisou
                              ? const Center(
                                  child: Text('Faça uma pesquisa para visualizar receitas.'),
                                )
                              : _receitas.isEmpty
                                  ? const Center(
                                      child: Text('Nenhuma receita encontrada. Tente outro termo.'),
                                    )
                                  : ListView.builder(
                                      itemCount: _receitas.length,
                                      itemBuilder: (context, index) {
                                        final receita = _receitas[index];
                                        return ReceitaCard(
                                          receita: receita,
                                          onTap: () => Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) => DetalhesScreen(
                                                receita: receita,
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
