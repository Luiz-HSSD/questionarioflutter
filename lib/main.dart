import 'package:flutter/material.dart';
import 'package:questionarioflutter/questao.dart';
import 'package:questionarioflutter/resposta.dart';

void main() => runApp(perguntaApp());

class _perguntaAppState extends State<perguntaApp> {
  final List<Map<String, Object>> _perguntas = [
    {
      "texto": "Qual é o nome do filho mais novo de Jacó? ",
      "respostas": ["Israel", "Benjamin", "Judá", "Rubem"],
    },
    {
      "texto": "Qual o nome do sucessor do trono de Salomão?",
      "respostas": ["Roboão", "Jeroboão", "Jeú", "Acabe"],
    },
    {
      "texto": "Qual o nome da mulher de Isaque?",
      "respostas": ["Lia", "Sara", "Raquel", "Rebeca"],
    },
  ];

  var _perguntaSelecionada = 0;

  void _responder() {
    setState(() {
      _perguntaSelecionada++;
    });
  }

  bool get temPerguntaSelecionada {
    return _perguntaSelecionada < _perguntas.length;
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> respostas = temPerguntaSelecionada
        ? ((_perguntas[_perguntaSelecionada]["respostas"]) as List<String>)
            .map((e) => Resposta(e, _responder))
            .toList()
        : [];

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Questionário"),
          backgroundColor: Colors.blue,
        ),
        body: temPerguntaSelecionada
            ? Center(
                child: Column(
                  children: [
                    Questao(
                        _perguntas[_perguntaSelecionada]["texto"].toString()),
                    ...respostas,
                  ],
                ),
              )
            : const Center(
                child: Text(
                  "Obrigado pelas respostas",
                  style: TextStyle(fontSize: 28),
                ),
              ),
      ),
    );
  }
}

class perguntaApp extends StatefulWidget {
  _perguntaAppState createState() {
    return _perguntaAppState();
  }
}
