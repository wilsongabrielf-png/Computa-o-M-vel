
import 'package:flutter/material.dart';

import 'exercicios/exercicio1.dart';
import 'exercicios/exercicio2.dart';
import 'exercicios/exercicio3.dart';
import 'exercicios/exercicio4.dart';
import 'exercicios/exercicio5.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Exercícios de Flutter',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Computação Móvel'),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ListTile(
              title: const Text('Exercício 1'),
              subtitle: const Text('Tela de Perfil'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const Exercicio1(),
                  ),
                );
              },
            ),
            ListTile(
              title: const Text('Exercício 2'),
              subtitle: const Text('Row de Ações'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const Exercicio2(),
                  ),
                );
              },
            ),
            ListTile(
              title: const Text('Exercício 3'),
              subtitle: const Text('Cartão de Produto'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const Exercicio3(),
                  ),
                );
              },
            ),
            ListTile(
              title: const Text('Exercício 4'),
              subtitle: const Text('Colunas Proporcionais'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const Exercicio4(),
                  ),
                );
              },
            ),
            ListTile(
              title: const Text('Exercício 5'),
              subtitle: const Text('Perfil Responsivo'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const Exercicio5(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
