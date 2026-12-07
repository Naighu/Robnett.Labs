import '../../enums/device_type.dart';
import '../network_port.dart';
import 'network_device.dart';

class NetworkSwitch extends NetworkDevice {
  NetworkSwitch({
    required super.id,
    required super.name,
    required super.x,
    required super.y,
    super.isRunning = false,
    super.ports = const [],
  });

  @override
  DeviceType get type => DeviceType.networkSwitch;

  @override
  NetworkSwitch copyWith({
    String? name,
    double? x,
    double? y,
    bool? isRunning,
    List<NetworkPort>? ports,
  }) {
    return NetworkSwitch(
      id: id,
      name: name ?? this.name,
      x: x ?? this.x,
      y: y ?? this.y,
      isRunning: isRunning ?? this.isRunning,
      ports: ports ?? this.ports,
    );
  }
}
