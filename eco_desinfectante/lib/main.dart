import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'features/map/map_screen.dart';
import 'features/mission/mission_cubit.dart';

void main() {
  runApp(const UIDEApp());
}

class UIDEApp extends StatelessWidget {
  const UIDEApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Operación Campus UIDE',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (context) => MissionCubit()..startTracking(),
        child: MapScreen(),
      ),
    );
  }
}