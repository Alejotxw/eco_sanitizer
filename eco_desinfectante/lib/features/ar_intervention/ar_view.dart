import 'package:ar_flutter_plugin/ar_flutter_plugin.dart';
import 'package:ar_flutter_plugin/datatypes/node_types.dart';
import 'package:ar_flutter_plugin/models/ar_node.dart';
import 'package:vector_math/vector_math_64.dart';

class ARInterventionView extends StatelessWidget {
  void onARViewCreated(ARSessionManager arSessionManager, ARObjectManager arObjectManager, ...) {
    var newNode = ARNode(
      type: NodeType.localGLTF2,
      uri: "assets/models/clean_bot.gltf",
      position: Vector3(0, 0, -1), // 1 metro frente al usuario
    );
    arObjectManager.addNode(newNode);
  }

  @override
  Widget build(BuildContext context) {
    return ARView(onARViewCreated: onARViewCreated);
  }
}