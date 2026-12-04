import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/receita_api.dart';

class ApiService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<ReceitaAPI>> pesquisarReceitas(String termo) async {
    final pesquisa = termo.trim();
    if (pesquisa.isEmpty) return [];

    final uri = Uri.parse('$_baseUrl/search.php')
        .replace(queryParameters: {'s': pesquisa});

    final resposta = await http.get(uri).timeout(const Duration(seconds: 15));

    if (resposta.statusCode != 200) {
      throw Exception('Não foi possível consultar as receitas.');
    }

    final json = jsonDecode(resposta.body) as Map<String, dynamic>;
    final dados = json['meals'];

    if (dados == null) return [];

    return (dados as List)
        .map((item) => ReceitaAPI.fromJson(
              Map<String, dynamic>.from(item as Map),
            ))
        .toList();
  }
}
