import 'package:material_ui/material_ui.dart';
import 'package:robnett_labs/features/topology/domain/models/devices/network_device.dart';
import 'package:robnett_labs/features/topology/domain/models/devices/switch.dart';
import 'package:robnett_labs/features/topology/presentation/widgets/devices/network_switch.dart';

class NetworkDeviceWidget extends StatelessWidget {
  final NetworkDevice device;
  final bool isExpanded;

  const NetworkDeviceWidget({
    super.key,
    required this.device,
    this.isExpanded = false,
  });

  @override
  Widget build(BuildContext context) {
    return switch (device) {
      NetworkSwitch networkSwitch =>
        isExpanded
            ? NetworkSwitchWidget.expanded(networkSwitch: networkSwitch)
            : NetworkSwitchWidget.normal(networkSwitch: networkSwitch),

      // Router router =>
      //   isExpanded
      //       ? RouterWidget.expanded(router: router)
      //       : RouterWidget.normal(router: router),

      // PC pc => isExpanded ? PCWidget.expanded(pc: pc) : PCWidget.normal(pc: pc),
      _ => Text('Unsupported device: ${device.name}'),
    };
  }
}
