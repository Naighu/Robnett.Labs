import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:robnett_labs/core/themes/app_design_constants.dart';
import 'package:robnett_labs/core/themes/app_theme_extension.dart';
import 'package:robnett_labs/features/topology/domain/enums/device_type.dart';
import 'package:robnett_labs/features/topology/domain/factories/network_device_factory.dart';
import 'package:robnett_labs/features/topology/domain/models/devices/network_device.dart';
import 'package:robnett_labs/features/topology/presentation/providers/topology_provider.dart';
import 'package:uuid/uuid.dart';

class DeviceLibrary extends ConsumerWidget {
  const DeviceLibrary({super.key});

  @override
  Widget build(BuildContext context, ref) {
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
                  _deviceCategory(
                    context,
                    ref,
                    DeviceType.router,
                    showTitle: showTitle,
                  ),
                  _deviceCategory(
                    context,
                    ref,
                    DeviceType.networkSwitch,
                    showTitle: showTitle,
                  ),
                  _deviceCategory(
                    context,
                    ref,
                    DeviceType.router,
                    showTitle: showTitle,
                  ),
                  _deviceCategory(
                    context,
                    ref,
                    DeviceType.networkSwitch,
                    showTitle: showTitle,
                  ),
                  _deviceCategory(
                    context,
                    ref,
                    DeviceType.networkSwitch,
                    showTitle: showTitle,
                  ),
                  _deviceCategory(
                    context,
                    ref,
                    DeviceType.networkSwitch,
                    showTitle: showTitle,
                  ),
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
    WidgetRef ref,
    DeviceType device, {
    bool showTitle = true,
  }) {
    return SizedBox(
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          side: BorderSide(color: context.colors.elevated),
        ),
        onTap: () {
          addDevice(ref, device);
        },
        leading: Icon(Icons.add),
        title: showTitle
            ? Text(
                device.toString(),
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colors.deviceLabel,
                ),
              )
            : null,
      ),
    );
  }

  void addDevice(WidgetRef ref, DeviceType type) {
    final devices = ref.read(topologyProvider);

    final id = const Uuid().v4();

    final device = NetworkDeviceFactory.create(
      type: type,
      id: id,
      name: '${type.name}-${id.substring(0, 6)}',
      x: 100 + (devices.length % 5) * 40.0,
      y: 100 + (devices.length % 5) * 40.0,
    );

    ref.read(topologyProvider.notifier).addDevice(device);
  }
}
