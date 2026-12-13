import '../enums/device_type.dart';
import '../models/devices/network_device.dart';
import '../models/devices/switch.dart';
import '../models/devices/router.dart';
import '../models/devices/pc.dart';
import '../models/network_port.dart';

abstract final class NetworkDeviceFactory {
  static NetworkDevice create({
    required DeviceType type,
    required String id,
    required String name,
    double x = 100,
    double y = 100,
  }) {
    return switch (type) {
      DeviceType.networkSwitch => NetworkSwitch(
        id: id,
        name: name,
        x: x,
        y: y,
        ports: _generatePorts(8),
      ),

      DeviceType.router => Router(
        id: id,
        name: name,
        x: x,
        y: y,
        ports: _generatePorts(4),
      ),

      DeviceType.pc => PC(
        id: id,
        name: name,
        x: x,
        y: y,
        ports: _generatePorts(1),
      ),

      _ => throw UnsupportedError('Unsupported device type: $type'),
    };
  }

  static List<NetworkPort> _generatePorts(int count) {
    return List.generate(
      count,
      (index) => NetworkPort(
        name: 'Ethernet$index',
        shortName: 'e$index',
        adapterNumber: 0,
        portNumber: index,
      ),
    );
  }
}
