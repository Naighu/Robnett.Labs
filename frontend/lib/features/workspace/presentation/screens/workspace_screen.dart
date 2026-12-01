import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:robnett_labs/core/themes/app_design_constants.dart';
import 'package:robnett_labs/core/themes/app_theme_extension.dart';

class WorkspaceScreen extends StatelessWidget {
  const WorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.panel,
      appBar: AppBar(
        centerTitle: false,
        title: Row(
          children: [
            SvgPicture.asset("assets/svg/logo.svg", width: 62, height: 62),
            Text("RobNett"),
          ],
        ),
        actionsPadding: EdgeInsets.only(right: AppDesignConstants.spacing * 2),
        actions: [
          Row(
            spacing: AppDesignConstants.spacing,
            children: [
              Container(
                width: 11,
                height: 11,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.colors.online,
                ),
              ),

              Text(
                "Connected",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: context.colors.connectedText,
                ),
              ),
            ],
          ),
          AppDesignConstants.sizedBox,
          AppDesignConstants.sizedBox,
          AppDesignConstants.sizedBox,

          SizedBox(
            height: AppDesignConstants.buttonHeight,
            child: FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.play_arrow_rounded, size: 20),
              label: const Text('Run lab'),
            ),
          ),
        ],
      ),
      body: Center(child: Text('Workspace Screen')),
    );
  }
}
