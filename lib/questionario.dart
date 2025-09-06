import 'package:flutter/material.dart';
import 'package:questionarioflutter/questao.dart';
import 'package:questionarioflutter/resposta.dart';

class Questionario extends StatelessWidget {
  final List<Map<String, Object>> perguntas;
  final int perguntaSelecionada;
  final void Function(int pontuacao) quandoResponder;
  const Questionario(
      {required this.perguntas,
      required this.perguntaSelecionada,
      required this.quandoResponder,
      super.key});

  bool get temPerguntaSelecionada {
    return perguntaSelecionada < perguntas.length;
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> respostas = temPerguntaSelecionada
        ? ((perguntas[perguntaSelecionada]["respostas"]) as List<Map>)
            .map((e) => Resposta(e["texto"],
                () => quandoResponder(int.parse(e["pontuacao"].toString()))))
            .toList()
        : [];
    return Center(
      child: Column(
        children: [
          Questao(perguntas[perguntaSelecionada]["texto"].toString()),
          ...respostas,
        ],
      ),
    );
  }
}
