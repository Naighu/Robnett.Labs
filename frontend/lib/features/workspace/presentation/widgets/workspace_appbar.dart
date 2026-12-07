import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:robnett_labs/core/themes/app_theme_extension.dart';

import 'package:robnett_labs/core/themes/app_design_constants.dart';

class WorkspaceAppbar extends StatelessWidget implements PreferredSizeWidget {
  const WorkspaceAppbar({super.key});

  static const double _height = AppDesignConstants.toolbarHeight;

  @override
  Size get preferredSize => const Size.fromHeight(_height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: _height,
      centerTitle: false,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppDesignConstants.spacing,
        children: [
          SvgPicture.asset('assets/svg/logo.svg', width: 62, height: 62),
          const Text('RobNett'),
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
              'Connected',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: context.colors.connectedText,
              ),
            ),
          ],
        ),
        SizedBox(width: AppDesignConstants.spacing * 3),
        SizedBox(
          height: AppDesignConstants.buttonHeight,
          child: FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.play_arrow_rounded, size: 20),
            label: const Text('Run lab'),
          ),
        ),
      ],
    );
  }
}
