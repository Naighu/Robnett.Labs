import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:robnett_labs/core/themes/app_design_constants.dart';
import 'package:robnett_labs/core/themes/app_theme_extension.dart';

class DeviceLibrary extends StatelessWidget {
  const DeviceLibrary({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool showTitle = constraints.maxWidth > 130;
        debugPrint((constraints.maxWidth * 0.15).toString());
        return Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: math.max(constraints.maxWidth * 0.15, 200),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: AppDesignConstants.spacing,
                children: [
                  AppDesignConstants.sizedBox,
                  Text("DEVICE LIBRARY", style: context.textTheme.labelSmall),
                  _deviceCategory(context, "Router", showTitle: showTitle),
                  _deviceCategory(context, "Switches", showTitle: showTitle),
                  _deviceCategory(context, "End Devices", showTitle: showTitle),
                  _deviceCategory(context, "Firewalls", showTitle: showTitle),
                  _deviceCategory(context, "Servers", showTitle: showTitle),
                  _deviceCategory(context, "Cloud", showTitle: showTitle),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _deviceCategory(
    BuildContext context,
    String title, {
    bool showTitle = true,
  }) {
    return SizedBox(
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          side: BorderSide(color: context.colors.elevated),
        ),
        onTap: () {},
        leading: Icon(Icons.add),
        title: showTitle
            ? Text(
                title,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colors.deviceLabel,
                ),
              )
            : null,
      ),
    );
  }
}
