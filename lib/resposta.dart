import 'package:flutter/material.dart';

class Resposta extends StatelessWidget {
  final String texto;
  final void Function() acao;
  const Resposta(this.texto, this.acao, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
      child: MaterialButton(
        onPressed: acao,
        color: Colors.blue,
        textColor: Colors.white,
        child: Text(texto),
      ),
    );
  }
}
