import 'package:atv/models/cidade_clima.dart';
import 'package:atv/widgets/area_cidades.dart';
import 'package:atv/widgets/cidade_card.dart';
import 'package:flutter/material.dart';
import 'package:atv/widgets/cardlateral.dart';

class TelaClima extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final larguraTela = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: const Text("Responsividade"), centerTitle: true),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final largura = constraints.maxWidth;

          final celular = largura < 600;
          final tablet = largura >= 600 && largura < 900;
          final desktop = largura >= 900;

          final colunas = celular
              ? 1
              : tablet
              ? 2
              : 3;

          final alturaCard = celular
              ? 230.0
              : tablet
              ? 220.0
              : 210.0;

          final cidades = [
            Cidade(Icons.location_city, "BH", "32 C°", "Calor"),
            Cidade(Icons.location_city, "SP", "400 C°", "Insuportavel"),
            Cidade(Icons.location_city, "Bahia", "10000 C°", "Bahia"),
            Cidade(Icons.location_city, "Tóquio ", "-10000 C°", "Frio"),
            Cidade(Icons.location_city, "Arame", "10 C°", "Friozinho"),
            Cidade(Icons.location_city, "sla", "8932 C°", "sla"),
          ];

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Stack(
              children: [
                Column(
                  children: [
                    AspectRatio(
                      aspectRatio: celular ? 16 / 9 : 16 / 5,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Center(
                          child: Text(
                            celular
                                ? 'Modo celular,  Largura:$largura'
                                : tablet
                                ? 'Modo tablet, Largura:$largura'
                                : 'Modo desktop, Largura:$largura',
                          ),
                        ),
                      ),
                    ),
                    Padding(padding: const EdgeInsets.all(15)),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        const Chip(label: Text('Ensolarado')),
                        const Chip(label: Text('Chuvoso')),
                        const Chip(label: Text('Frio')),
                        const Chip(label: Text('Quente')),
                        const Chip(label: Text('Nublado')),
                        const Chip(label: Text('Vento Forte')),
                      ],
                    ),

                    const SizedBox(height: 25),
                    if (desktop)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 3,
                            child: AreaCidades(
                              cidades: cidades,
                              colunas: colunas,
                              alturaCard: alturaCard,
                            ),
                          ),
                        ],
                      )
                    else
                      Column(
                        children: [
                          AreaCidades(
                            cidades: cidades,
                            colunas: colunas,
                            alturaCard: alturaCard,
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                      const SizedBox(height: 25),
                      if(desktop)
                        Text(" Dados climáticos atualizados em tempo real.")
                      else if(tablet)
                        ElevatedButton(onPressed: (){}, child: Text("Ver previsão para 7 dias"))
                    
                  ],
                  
                ),
                Positioned(right: -30, top: 1, child: CardLateral()),
              ],
            ),
          );
        },
      ),
    );
  }
}
