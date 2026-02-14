import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionErrorView extends StatelessWidget {
  final String message;

  const PermissionErrorView({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.location_off, size: 100, color: Colors.redAccent),
              SizedBox(height: 20),
              Text(
                "¡Alerta de Operación!",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () => openAppSettings(),
                icon: Icon(Icons.settings),
                label: Text("Abrir Configuración"),
              )
            ],
          ),
        ),
      ),
    );
  }
}