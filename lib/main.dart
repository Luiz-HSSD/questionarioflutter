import 'package:flutter/material.dart';
import 'package:questionarioflutter/questionario.dart';
import 'package:questionarioflutter/resultado.dart';

void main() => runApp(perguntaApp());

class _perguntaAppState extends State<perguntaApp> {
  final List<Map<String, Object>> _perguntas = [
    {
      "texto": "Qual é o nome do filho mais novo de Jacó? ",
      "respostas": [
        {"texto": "Israel", "pontuacao": 0},
        {"texto": "Benjamin", "pontuacao": 1},
        {"texto": "Judá", "pontuacao": 0},
        {"texto": "Rubem", "pontuacao": 0},
      ],
    },
    {
      "texto": "Qual o nome do sucessor do trono de Salomão?",
      "respostas": [
        {"texto": "Roboão", "pontuacao": 1},
        {"texto": "Jeroboão", "pontuacao": 0},
        {"texto": "Jeú", "pontuacao": 0},
        {"texto": "Acabe", "pontuacao": 0},
      ],
    },
    {
      "texto": "Qual o nome da mulher de Isaque?",
      "respostas": [
        {"texto": "Lia", "pontuacao": 0},
        {"texto": "Sara", "pontuacao": 0},
        {"texto": "Raquel", "pontuacao": 0},
        {"texto": "Rebeca", "pontuacao": 1},
      ],
    },
  ];

  var _perguntaSelecionada = 0;
  var _pontuacaoTotal = 0;

  void _responder(int pontuacao) {
    setState(() {
      _perguntaSelecionada++;
      _pontuacaoTotal += pontuacao;
    });
  }

  void reiniciarQuestionario() {
    setState(() {
      _perguntaSelecionada = 0;
      _pontuacaoTotal = 0;
    });
  }

  bool get temPerguntaSelecionada {
    return _perguntaSelecionada < _perguntas.length;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Questionário"),
          backgroundColor: Colors.blue,
        ),
        body: temPerguntaSelecionada
            ? Questionario(
                perguntaSelecionada: _perguntaSelecionada,
                perguntas: _perguntas,
                quandoResponder: _responder,
              )
            : Resultado(_pontuacaoTotal, reiniciarQuestionario),
      ),
    );
  }
}

class perguntaApp extends StatefulWidget {
  _perguntaAppState createState() {
    return _perguntaAppState();
  }
}
