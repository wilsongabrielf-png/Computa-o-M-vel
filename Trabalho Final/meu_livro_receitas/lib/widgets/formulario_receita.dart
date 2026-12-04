import 'package:flutter/material.dart';

import '../models/receita.dart';
import '../models/receita_local.dart';

class FormularioReceita extends StatefulWidget {
  final ReceitaLocal? receita;

  const FormularioReceita({super.key, this.receita});

  @override
  State<FormularioReceita> createState() => _FormularioReceitaState();
}

class _FormularioReceitaState extends State<FormularioReceita> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nomeController;
  late final TextEditingController _categoriaController;
  late final TextEditingController _ingredientesController;
  late final TextEditingController _preparoController;

  @override
  void initState() {
    super.initState();
    final receita = widget.receita;
    _nomeController = TextEditingController(text: receita?.nome ?? '');
    _categoriaController =
        TextEditingController(text: receita?.categoria ?? '');
    _ingredientesController = TextEditingController(
      text: receita == null
          ? ''
          : receita.ingredientes
              .map((item) => item.quantidade.isEmpty
                  ? item.nome
                  : '${item.nome} - ${item.quantidade}')
              .join('\n'),
    );
    _preparoController = TextEditingController(text: receita?.preparo ?? '');
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _categoriaController.dispose();
    _ingredientesController.dispose();
    _preparoController.dispose();
    super.dispose();
  }

  void _salvar() {
    if (!_formKey.currentState!.validate()) return;

    final ingredientes = _ingredientesController.text
        .split('\n')
        .map((linha) => linha.trim())
        .where((linha) => linha.isNotEmpty)
        .map((linha) {
      final partes = linha.split(' - ');
      return Ingrediente(
        nome: partes.first.trim(),
        quantidade: partes.length > 1 ? partes.sublist(1).join(' - ').trim() : '',
      );
    }).toList();

    final receita = ReceitaLocal(
      id: widget.receita?.id ?? '',
      nome: _nomeController.text.trim(),
      imagemUrl: widget.receita?.imagemUrl ?? '',
      categoria: _categoriaController.text.trim().isEmpty
          ? 'Geral'
          : _categoriaController.text.trim(),
      ingredientes: ingredientes,
      preparo: _preparoController.text.trim(),
    );

    Navigator.pop(context, receita);
  }

  @override
  Widget build(BuildContext context) {
    final editando = widget.receita != null;

    return Scaffold(
      appBar: AppBar(title: Text(editando ? 'Editar receita' : 'Nova receita')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nomeController,
              decoration: const InputDecoration(
                labelText: 'Nome da receita *',
                border: OutlineInputBorder(),
              ),
              validator: (valor) =>
                  valor == null || valor.trim().isEmpty
                      ? 'Informe o nome da receita.'
                      : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _categoriaController,
              decoration: const InputDecoration(
                labelText: 'Categoria',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _ingredientesController,
              minLines: 3,
              maxLines: 6,
              decoration: const InputDecoration(
                labelText: 'Ingredientes *',
                hintText: 'Ex.: 2 xícaras - farinha\n3 unidades - ovos',
                helperText: 'Digite um ingrediente por linha.',
                border: OutlineInputBorder(),
              ),
              validator: (valor) =>
                  valor == null || valor.trim().isEmpty
                      ? 'Informe os ingredientes.'
                      : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _preparoController,
              minLines: 5,
              maxLines: 9,
              decoration: const InputDecoration(
                labelText: 'Modo de preparo *',
                border: OutlineInputBorder(),
              ),
              validator: (valor) =>
                  valor == null || valor.trim().isEmpty
                      ? 'Informe o modo de preparo.'
                      : null,
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _salvar,
              icon: const Icon(Icons.save),
              label: Text(editando ? 'Salvar alterações' : 'Cadastrar receita'),
            ),
          ],
        ),
      ),
    );
  }
}
