import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:robnett_labs/core/themes/app_design_constants.dart';
import 'package:robnett_labs/core/themes/app_theme_extension.dart';
import 'package:robnett_labs/features/workspace/presentation/widgets/workspace_area.dart';
import 'package:robnett_labs/features/workspace/presentation/widgets/workspace_appbar.dart';

import '../widgets/device_library.dart';

class WorkspaceScreen extends StatelessWidget {
  const WorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.panel,
      appBar: WorkspaceAppbar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDesignConstants.spacing * 2,
        ),
        child: Row(
          spacing: AppDesignConstants.spacing,
          children: [
            //Device Library
            Expanded(child: DeviceLibrary()),

            //workspace
            Expanded(flex: 5, child: WorkspaceArea()),
            //Device Inspector
          ],
        ),
      ),
    );
  }
}
