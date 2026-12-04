
import 'package:flutter/material.dart';

class Exercicio5 extends StatelessWidget {
  const Exercicio5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil Responsivo'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final telaLarga =
              constraints.maxWidth >= 600;

          const foto = Icon(
            Icons.account_circle,
            size: 110,
            color: Colors.blue,
          );

          const informacoes = Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                'Carlos Silva',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Estudante de Sistemas de Informação',
              ),
              SizedBox(height: 10),
              Text('Curso: Computação Móvel'),
            ],
          );

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: telaLarga
                  ? Row(
                      children: [
                        foto,
                        const SizedBox(width: 30),
                        const Expanded(
                          child: informacoes,
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.center,
                      children: [
                        foto,
                        const SizedBox(height: 20),
                        informacoes,
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }
}
