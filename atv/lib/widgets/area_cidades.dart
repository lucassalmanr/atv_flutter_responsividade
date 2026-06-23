import 'package:atv/widgets/cidade_card.dart';
import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';

class AreaCidades extends StatelessWidget {
  final List<Cidade> cidades;
  final int colunas;
  final double alturaCard;

  const AreaCidades({
    super.key,
    required this.cidades,
    required this.colunas,
    required this.alturaCard,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Cidades"),
        const SizedBox(height: 5),
        GridView.builder(
          itemCount: cidades.length,
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: colunas,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            mainAxisExtent: alturaCard,
          ),
          itemBuilder: (context, index) {
            final cidade = cidades[index];
            return CidadeCard(
              icone: cidade.icone,
              nome: cidade.nome,
              temp: cidade.temp,
              condclima: cidade.condclima,
            );
          },
        ),
      ],
    );
  }
}
