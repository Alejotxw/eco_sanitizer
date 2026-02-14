import 'package:google_maps_flutter/google_maps_flutter.dart';

class AppConstants {
  // Coordenadas del Campus UIDE Loja
  static const CameraPosition initialCameraPosition = CameraPosition(
    target: LatLng(-3.9875, -79.2015), 
    zoom: 17.0,
  );

  // Coordenadas exactas del foco de contaminación
  static const LatLng crisisLocation = LatLng(-3.9875, -79.2015);

  // Paths de assets
  static const String modelWaste = 'assets/models/waste_classifier.tflite';
  static const String modelARCleaner = 'assets/models/clean_bot.gltf';
}