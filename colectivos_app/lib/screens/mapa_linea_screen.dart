import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/linea.dart';
import '../models/parada.dart';

class MapaLineaScreen extends StatelessWidget {
  final Linea linea;

  MapaLineaScreen({required this.linea});

  // 🔹 Paradas simuladas (después vienen de Firebase)
  final List<Parada> paradas = [
    Parada(
      id: '1',
      nombre: 'Plaza Central',
      lat: -31.417,
      lng: -64.183,
    ),
    Parada(
      id: '2',
      nombre: 'Hospital',
      lat: -31.420,
      lng: -64.190,
    ),
    Parada(
      id: '3',
      nombre: 'Terminal',
      lat: -31.425,
      lng: -64.195,
    ),
    Parada(
      id: '4',
      nombre: 'Universidad',
      lat: -31.430,
      lng: -64.200,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final Set<Marker> markers = paradas.map((parada) {
      return Marker(
        markerId: MarkerId(parada.id),
        position: LatLng(parada.lat, parada.lng),
        infoWindow: InfoWindow(title: parada.nombre),
      );
    }).toSet();

    final Polyline recorrido = Polyline(
      polylineId: PolylineId(linea.id),
      color: Colors.blue,
      width: 5,
      points: paradas
          .map((p) => LatLng(p.lat, p.lng))
          .toList(),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('Recorrido ${linea.nombre}'),
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(paradas.first.lat, paradas.first.lng),
          zoom: 13,
        ),
        markers: markers,
        polylines: {recorrido},
      ),
    );
  }
}
