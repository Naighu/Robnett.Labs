import 'package:material_ui/material_ui.dart';
import 'package:robnett_labs/core/themes/app_theme_extension.dart';
import 'package:robnett_labs/features/topology/domain/models/devices/switch.dart';
import 'package:robnett_labs/features/topology/domain/models/network_port.dart';
import 'package:robnett_labs/features/topology/presentation/widgets/devices/network_switch.dart';

class TopologyCanvas extends StatefulWidget {
  const TopologyCanvas({super.key});

  @override
  State<TopologyCanvas> createState() => _TopologyCanvasState();
}

class _TopologyCanvasState extends State<TopologyCanvas> {
  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    final networkSwitch = NetworkSwitch(
      id: 'switch-1',
      name: 'Switch-01',
      x: 160,
      y: 90,
      ports: List.generate(
        8,
        (index) => NetworkPort(
          name: 'Ethernet$index',
          shortName: 'e$index',
          adapterNumber: 0,
          portNumber: index,
        ),
      ),
    );

    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned(
          left: networkSwitch.x,
          top: networkSwitch.y,
          child: InkWell(
            onTap: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            child: isExpanded
                ? NetworkSwitchWidget.expanded(networkSwitch: networkSwitch)
                : NetworkSwitchWidget.normal(networkSwitch: networkSwitch),
          ),
        ),
      ],
    );
  }
}
