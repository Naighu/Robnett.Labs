import 'package:material_ui/material_ui.dart';
import 'package:robnett_labs/core/themes/app_theme.dart';
import 'package:robnett_labs/features/workspace/presentation/screens/workspace.screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Robnett',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: WorkspaceScreen(),
    );
  }
}
