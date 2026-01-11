import 'package:flutter/material.dart';
import '../models/linea.dart';
import 'linea_detalle_screen.dart';

class LineasScreen extends StatelessWidget {
  LineasScreen({super.key});

  final List<Linea> lineas = [
    Linea(id: '1', nombre: 'Línea 10', color: 'Rojo'),
    Linea(id: '2', nombre: 'Línea 20', color: 'Azul'),
    Linea(id: '3', nombre: 'Línea 30', color: 'Verde'),
    Linea(id: '4', nombre: 'Línea 40', color: 'Amarillo'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Líneas de Colectivo'),
      ),
      body: ListView.builder(
        itemCount: lineas.length,
        itemBuilder: (context, index) {
          final linea = lineas[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(
                  linea.nombre.replaceAll('Línea ', ''),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(linea.nombre),
              subtitle: Text('Color: ${linea.color}'),
              trailing: const Icon(Icons.arrow_forward_ios),

              // 🔥 ESTE ES EL PASO 3
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        LineaDetalleScreen(linea: linea),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
