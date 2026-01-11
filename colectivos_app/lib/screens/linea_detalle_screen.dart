import 'package:flutter/material.dart';
import '../models/linea.dart';
import '../models/parada.dart';
import 'mapa_linea_screen.dart';

class LineaDetalleScreen extends StatelessWidget {
  final Linea linea;

  LineaDetalleScreen({required this.linea});

  final List<Parada> paradas = [
    Parada(id: '1', nombre: 'Plaza Central'),
    Parada(id: '2', nombre: 'Hospital'),
    Parada(id: '3', nombre: 'Terminal'),
    Parada(id: '4', nombre: 'Universidad'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(linea.nombre),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Paradas de la línea',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: paradas.length,
              itemBuilder: (context, index) {
                final parada = paradas[index];
                return ListTile(
                  leading: const Icon(Icons.location_on),
                  title: Text(parada.nombre),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              icon: const Icon(Icons.map),
              label: const Text('Ver recorrido en el mapa'),
              onPressed: () {
                
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
