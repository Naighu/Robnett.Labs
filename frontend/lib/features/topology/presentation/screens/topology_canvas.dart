import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:robnett_labs/features/topology/presentation/widgets/devices/network_device_widget.dart';

import '../providers/topology_provider.dart';

class TopologyCanvas extends ConsumerStatefulWidget {
  const TopologyCanvas({super.key});

  @override
  ConsumerState<TopologyCanvas> createState() => _TopologyCanvasState();
}

class _TopologyCanvasState extends ConsumerState<TopologyCanvas> {
  final Set<String> expandedDevices = {};

  void toggleExpanded(String deviceId) {
    setState(() {
      if (expandedDevices.contains(deviceId)) {
        expandedDevices.remove(deviceId);
      } else {
        expandedDevices.add(deviceId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final devices = ref.watch(topologyProvider);

    return Stack(
      fit: StackFit.expand,
      children: [
        for (final device in devices)
          Positioned(
            key: ValueKey(device.id),
            left: device.x,
            top: device.y,
            child: MouseRegion(
              cursor: SystemMouseCursors.grab,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,

                onTap: () => toggleExpanded(device.id),

                onPanUpdate: (details) {
                  ref
                      .read(topologyProvider.notifier)
                      .moveDevice(
                        device.id,
                        details.delta.dx,
                        details.delta.dy,
                      );
                },

                child: NetworkDeviceWidget(
                  device: device,
                  isExpanded: expandedDevices.contains(device.id),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
