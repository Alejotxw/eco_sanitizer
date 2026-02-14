import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

enum MissionStatus { checkingPermissions, unauthorized, searching, readyForScanner, intervention }

class MissionState {
  final MissionStatus status;
  final double distance;
  final double accuracy;

  MissionState({required this.status, this.distance = 999, this.accuracy = 999});
}

class MissionCubit extends Cubit<MissionState> {
  MissionCubit() : super(MissionState(status: MissionStatus.checkingPermissions));

  // Coordenadas Lab UIDE Loja (Ejemplo)
  final double targetLat = -3.9875; 
  final double targetLng = -79.2015;

  void startTracking() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.always || permission == LocationPermission.whileInUse) {
      Geolocator.getPositionStream(locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 1,
      )).listen((position) {
        double dist = Geolocator.distanceBetween(position.latitude, position.longitude, targetLat, targetLng);
        
        // REQUERIMIENTO: Solo habilitar si accuracy < 5m y distancia < 5m
        if (dist < 5 && position.accuracy < 5) {
          emit(MissionState(status: MissionStatus.readyForScanner, distance: dist, accuracy: position.accuracy));
        } else {
          emit(MissionState(status: MissionStatus.searching, distance: dist, accuracy: position.accuracy));
        }
      });
    } else {
      emit(MissionState(status: MissionStatus.unauthorized));
    }
  }
}