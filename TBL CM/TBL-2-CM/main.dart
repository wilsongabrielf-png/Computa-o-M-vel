import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Exercícios Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MenuPrincipal(),
    );
  }
}


class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercícios Flutter"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Exercicio1(),
                  ),
                );
              },
              child: const Text("Exercício 1"),
            ),

            const SizedBox(height: 15),


            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Tela1Exercicio2(),
                  ),
                );
              },
              child: const Text("Exercício 2"),
            ),

            const SizedBox(height: 15),


            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Tela1Exercicio3(),
                  ),
                );
              },
              child: const Text("Exercício 3"),
            ),

            const SizedBox(height: 15),


            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Tela1Exercicio4(),
                  ),
                );
              },
              child: const Text("Exercício 4"),
            ),
          ],
        ),
      ),
    );
  }
}


class Exercicio1 extends StatelessWidget {
  const Exercicio1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercício 1"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "Você está na Tela Inicial",
              style: TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TelaDetalheExercicio1(),
                  ),
                );
              },
              child: const Text("Ir para Detalhe"),
            ),
          ],
        ),
      ),
    );
  }
}

class TelaDetalheExercicio1 extends StatelessWidget {
  const TelaDetalheExercicio1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tela Detalhe"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "Você está na Tela de Detalhe",
              style: TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Voltar"),
            ),
          ],
        ),
      ),
    );
  }
}


class Tela1Exercicio2 extends StatelessWidget {
  const Tela1Exercicio2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercício 2 - Tela 1"),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Tela2Exercicio2(
                  nome: "Maria",
                ),
              ),
            );

          },
          child: const Text("Enviar Nome"),
        ),
      ),
    );
  }
}


class Tela2Exercicio2 extends StatelessWidget {

  final String nome;

  const Tela2Exercicio2({
    super.key,
    required this.nome,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercício 2 - Tela 2"),
      ),
      body: Center(
        child: Text(
          "Olá, $nome",
          style: const TextStyle(
            fontSize: 24,
          ),
        ),
      ),
    );
  }
}



class Tela1Exercicio3 extends StatefulWidget {
  const Tela1Exercicio3({super.key});

  @override
  State<Tela1Exercicio3> createState() => _Tela1Exercicio3State();
}

class _Tela1Exercicio3State extends State<Tela1Exercicio3> {

  int valor = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercício 3 - Tela 1"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "Valor atual: $valor",
              style: const TextStyle(
                fontSize: 24,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {

                final resultado = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Tela2Exercicio3(),
                  ),
                );

                if (resultado != null) {

                  setState(() {
                    valor = resultado;
                  });

                }
              },
              child: const Text("Escolher Número"),
            ),
          ],
        ),
      ),
    );
  }
}


class Tela2Exercicio3 extends StatelessWidget {
  const Tela2Exercicio3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercício 3 - Tela 2"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, 10);
              },
              child: const Text("Enviar 10"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, 20);
              },
              child: const Text("Enviar 20"),
            ),
          ],
        ),
      ),
    );
  }
}


class Tela1Exercicio4 extends StatefulWidget {
  const Tela1Exercicio4({super.key});

  @override
  State<Tela1Exercicio4> createState() => _Tela1Exercicio4State();
}

class _Tela1Exercicio4State extends State<Tela1Exercicio4> {

  int valor = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercício 4 - Tela 1"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "Valor atual: $valor",
              style: const TextStyle(
                fontSize: 24,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {

                final resultado = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Tela2Exercicio4(),
                  ),
                );

                if (resultado != null) {

                  setState(() {
                    valor = resultado;
                  });

                }
              },
              child: const Text("Escolher Número"),
            ),
          ],
        ),
      ),
    );
  }
}


class Tela2Exercicio4 extends StatelessWidget {
  const Tela2Exercicio4({super.key});

  @override
  Widget build(BuildContext context) {

    final TextEditingController controller =
        TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercício 4 - Tela 2"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            TextField(
              controller: controller,

              keyboardType: TextInputType.number,

              decoration: const InputDecoration(
                labelText: "Digite um número",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                final numero =
                    int.tryParse(controller.text);

                if (numero != null) {

                  Navigator.pop(
                    context,
                    numero,
                  );

                }
              },
              child: const Text("Enviar"),
            ),
          ],
        ),
      ),
    );
  }
}