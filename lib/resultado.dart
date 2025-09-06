import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Resultado extends StatelessWidget {
  final int pontuacao;
  final void Function() quandoReiniciarQuestionario;
  const Resultado(this.pontuacao, this.quandoReiniciarQuestionario,
      {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            pontuacao == 3
                ? "Parabéns, Gabaritou!!!"
                : "$pontuacao de 3 acertos!",
            style: const TextStyle(fontSize: 28),
          ),
        ),
        MaterialButton(
          textColor: Colors.blue,
          onPressed: quandoReiniciarQuestionario,
          child: const Text(
            "Reiniciar",
            style: TextStyle(
              fontSize: 18,
            ),
          ),
        )
      ],
    );
  }
}
