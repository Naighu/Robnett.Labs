import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:robnett_labs/core/themes/app_design_constants.dart';
import 'package:robnett_labs/core/themes/app_theme_extension.dart';
import 'package:robnett_labs/features/topology/domain/models/devices/switch.dart';
import 'package:robnett_labs/features/topology/presentation/widgets/device_port.dart';

class NetworkSwitchWidget extends StatelessWidget {
  final NetworkSwitch networkSwitch;
  final bool isExpanded;

  const NetworkSwitchWidget.normal({super.key, required this.networkSwitch})
    : isExpanded = false;

  const NetworkSwitchWidget.expanded({super.key, required this.networkSwitch})
    : isExpanded = true;

  @override
  Widget build(BuildContext context) {
    return isExpanded
        ? _NetworkSwitchWidgetExpanded(networkSwitch: networkSwitch)
        : _NetworkSwitchWidgetNormal(networkSwitch: networkSwitch);
  }
}

class _NetworkSwitchWidgetNormal extends StatelessWidget {
  final NetworkSwitch networkSwitch;

  const _NetworkSwitchWidgetNormal({required this.networkSwitch});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 80,
          height: 36,
          decoration: BoxDecoration(
            color: colors.switchBackground,
            borderRadius: BorderRadius.all(AppDesignConstants.radius),
            border: Border.all(color: colors.networkSwitch, width: 1.5),
          ),
          child: Icon(Icons.lan_outlined, color: colors.switchIcon, size: 20),
        ),
        AppDesignConstants.sizedBox,
        Text(networkSwitch.name, style: context.textTheme.bodySmall),
      ],
    );
  }
}

class _NetworkSwitchWidgetExpanded extends StatelessWidget {
  final NetworkSwitch networkSwitch;

  const _NetworkSwitchWidgetExpanded({required this.networkSwitch});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          constraints: const BoxConstraints(minWidth: 120, maxWidth: 320),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: colors.switchBackground,
            borderRadius: BorderRadius.all(Radius.circular(15)),
            border: Border.all(color: colors.networkSwitch, width: 1.5),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.lan_outlined, color: colors.switchIcon, size: 30),
                  AppDesignConstants.sizedBox,
                  Text(
                    'Ethernet switch',
                    style: context.textTheme.labelMedium?.copyWith(
                      color: colors.switchText,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Network ports
              Wrap(
                spacing: 20,
                runSpacing: 30,
                children: [
                  for (final port in networkSwitch.ports)
                    DevicePortWidget(
                      key: ValueKey(port.id),
                      port: port,
                      accentColor: colors.networkSwitch,
                    ),
                ],
              ),
            ],
          ),
        ),

        AppDesignConstants.sizedBox,

        Text(networkSwitch.name, style: context.textTheme.bodySmall),
      ],
    );
  }
}
