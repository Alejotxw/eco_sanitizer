import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../mission/mission_cubit.dart';
import '../../core/errors/permission_error_view.dart';

class MapScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<MissionCubit, MissionState>(
        builder: (context, state) {
          // AQUÍ VA LA CORRECCIÓN:
          if (state.status == MissionStatus.unauthorized) {
            return PermissionErrorView(
              message: "Acceso denegado. La UIDE necesita tu ubicación para sanar el campus."
            );
          }

          return Stack(
            children: [
              // Aquí iría el widget de GoogleMaps()
              Center(child: Text("Mapa de Crisis UIDE")),
              
              // Radar Pulsante
              Positioned(
                bottom: 50, left: 0, right: 0,
                child: Column(
                  children: [
                    Text("Distancia al foco: ${state.distance.toStringAsFixed(1)}m"),
                    _DynamicRadar(distance: state.distance),
                    if (state.status == MissionStatus.readyForScanner)
                      ElevatedButton(
                        onPressed: () => /* Navegar a VisionScreen */ {},
                        child: Text("INICIAR ESCANEO ML"),
                      )
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _DynamicRadar extends StatelessWidget {
  final double distance;
  const _DynamicRadar({required this.distance});

  @override
  Widget build(BuildContext context) {
    // El color cambia de azul (lejos) a rojo (cerca)
    Color radarColor = distance < 10 ? Colors.red : Colors.blue;
    return TweenAnimationBuilder(
      tween: Tween(begin: 1.0, end: 2.0),
      duration: Duration(milliseconds: (distance * 100).toInt().clamp(300, 2000)),
      builder: (context, double value, child) {
        return Container(
          width: 50 * value, height: 50 * value,
          decoration: BoxDecoration(shape: BoxShape.circle, color: radarColor.withOpacity(0.3)),
        );
      },
    );
  }
}