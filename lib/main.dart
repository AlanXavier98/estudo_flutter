import 'package:flutter/material.dart';

import 'app.dart';
import 'core/injection/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupInjection();
  runApp(const AppWithBlocs());
}
