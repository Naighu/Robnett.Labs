import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:robnett_labs/core/themes/app_theme_extension.dart';

class WorkspaceScreen extends StatelessWidget {
  const WorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.panel,
      appBar: AppBar(
        title: Row(
          children: [
            SvgPicture.asset(
              "assets/icons/robnett_logo.svg",
              width: 32,
              height: 32,
            ),
          ],
        ),
      ),
      body: Center(child: Text('Workspace Screen')),
    );
  }
}
