import 'package:material_ui/material_ui.dart';

import 'app.dart';

void main() {
  final binding = WidgetsFlutterBinding.ensureInitialized();
  binding.ensureSemantics();
  runApp(const CampusLoopApp());
}
