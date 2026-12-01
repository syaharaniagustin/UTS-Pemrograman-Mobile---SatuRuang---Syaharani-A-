import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'package:saturuang/saturuang_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const SatuRuangApp());
}
