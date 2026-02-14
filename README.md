# EcoSanitizer: App Flutter para Detección y Sanación Virtual de Contaminación

## Descripción
EcoSanitizer es una aplicación móvil desarrollada en Flutter como parte del reto técnico "Operación Campus UIDE" en el campus Loja de la Universidad Internacional del Ecuador (UIDE). Esta herramienta transforma el campus en un laboratorio de experimentación, permitiendo a los usuarios localizar focos de contaminación virtuales mediante geolocalización de alta precisión, diagnosticarlos con visión artificial basada en Machine Learning, y "sanarlos" a través de intervenciones inmersivas en Realidad Aumentada (AR). El objetivo es promover la conciencia ecológica de manera interactiva y tecnológica, integrando elementos como un indicador de proximidad dinámico y datos simulados de radiación UV inspirados en proyectos como el Solmáforo.

La app simula escenarios de contaminación (ej. residuos como botellas o papeles) en coordenadas específicas del campus, guiando al usuario hacia ellos, verificando con ML, y aplicando AR para una experiencia "cyber-ecológica".

## Funcionalidades Principales
- **Geolocalización y Mapa Base**: Integración con Google Maps para mostrar puntos de crisis. Manejo personalizado de permisos (ubicación y cámara) con vistas de error explicativas.
- **Geofencing y Proximidad Dinámica**: Escucha cambios de posición con Geolocator. Incluye un radar pulsante que varía en color y velocidad según la distancia al objetivo. La cámara se activa solo cuando la precisión GPS es <5m.
- **Visión Artificial (ML)**: Uso de TensorFlow Lite para procesar el flujo de cámara en tiempo real. Clasifica objetos (residuos) con umbral de confianza >80% antes de permitir intervenciones.
- **Realidad Aumentada (AR)**: Con AR Flutter Plugin, ancla objetos 3D interactivos para "limpiar" el sitio. Al tocar, muestra animaciones de éxito y paneles con datos UV simulados.
- **Optimizaciones**: Gestión de estados con Riverpod para eficiencia. Contador de peticiones GPS que ajusta frecuencia según distancia (menor muestreo a distancias mayores). Interfaz en Dark Mode con paleta cyber-ecológica (verdes neón, azules oscuros) y tipografías legibles bajo sol.
- **Testing**: Diseñada para pruebas de campo, incluyendo manejo de luz solar y validación de flujo completo.

## Tecnologías Utilizadas
- **Framework**: Flutter (Dart)
- **Paquetes Clave**:
  - `permission_handler`: Manejo de permisos.
  - `google_maps_flutter`: Mapas interactivos.
  - `geolocator`: Geolocalización y geofencing.
  - `camera`: Acceso a cámara.
  - `tflite_flutter`: Machine Learning con TensorFlow Lite.
  - `ar_flutter_plugin`: Realidad Aumentada.
  - `flutter_riverpod`: Gestión de estados.
  - `lottie`: Animaciones (para radar).
- **Tema**: Dark Mode con estética "Cyber-Ecología" para visibilidad en exteriores.
- **Modelos**: Modelo TFLite preentrenado (ej. MobileNet) para clasificación de objetos. Archivos en `assets/models/`.

## Instalación y Ejecución
1. Clona el repositorio: `git clone https://github.com/tu-usuario/ecosanitizer.git`
2. Instala dependencias: `flutter pub get`
3. Configura claves API (Google Maps, etc.) en el código.
4. Ejecuta: `flutter run` (requiere dispositivo con GPS y cámara; prueba en Android/iOS real para AR).
5. Para ML: Descarga y coloca modelo TFLite en `assets/models/`.
6. Para AR: Asegura compatibilidad con ARCore (Android) o ARKit (iOS).

## Contribuciones
¡Bienvenidas! Abre issues para bugs o mejoras. Pull requests para optimizaciones en eficiencia energética o expansión de modelos ML.

## Licencia
MIT License. Desarrollado por Sebastián para el reto UIDE Loja, 2026.

Este proyecto es un prototipo educativo; no para uso comercial sin adaptaciones. ¡Explora, sana y protege el campus virtualmente! 🌿🚀
