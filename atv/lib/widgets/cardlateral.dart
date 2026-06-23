import 'package:flutter/material.dart';

class CardLateral extends StatefulWidget {
  const CardLateral({super.key});

  @override
  State<CardLateral> createState() => _CardLateralState();
}

class _CardLateralState extends State<CardLateral> {
  bool aberto = false;
  

  @override
  Widget build(BuildContext context) {
    final larguraTela = MediaQuery.of(context).size.width;
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: aberto ? larguraTela - 60 : 0,
            height: 100,
            color: Colors.blue.shade100,
            child: aberto
                ? Container(
                    child: Card(
                      child: ListTile(
                        leading: Icon(Icons.wb_sunny, size: 40),
                        title: Text('Informações Extras'),
                        subtitle: Text('Vento: 12m/h'),
                        trailing: Text("Umidade: 65%"),
                        
                      ),
                    ),
                  )
                : null,
          ),

          ElevatedButton(
            onPressed: () {
              setState(() {
                aberto = !aberto;
              });
            },
            child: Icon(
              aberto ? Icons.keyboard_arrow_left : Icons.keyboard_arrow_right,
            ),
          ),
        ],
      ),
    );
  }
}
