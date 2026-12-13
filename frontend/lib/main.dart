import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:robnett_labs/core/themes/app_theme.dart';
import 'package:robnett_labs/features/workspace/presentation/screens/workspace_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        title: 'Robnett',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        home: WorkspaceScreen(),
      ),
    );
  }
}
