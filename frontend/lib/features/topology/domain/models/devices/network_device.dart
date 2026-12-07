import 'package:robnett_labs/features/topology/domain/enums/device_type.dart';
import 'package:robnett_labs/features/topology/domain/models/network_port.dart';

abstract class NetworkDevice {
  final String id;
  final String name;

  final double x;
  final double y;

  final bool isRunning;
  final List<NetworkPort> ports;

  NetworkDevice({
    required this.id,
    required this.name,
    required this.x,
    required this.y,
    this.isRunning = false,
    List<NetworkPort> ports = const [],
  }) : ports = List.unmodifiable(ports);

  // Each subclass must define its device type.
  DeviceType get type;

  // Common calculated properties.
  int get portCount => ports.length;

  int get connectedPortCount => ports.where((port) => port.isConnected).length;

  List<NetworkPort> get availablePorts =>
      ports.where((port) => !port.isConnected).toList();

  // Each subclass must implement copyWith.
  NetworkDevice copyWith({
    String? name,
    double? x,
    double? y,
    bool? isRunning,
    List<NetworkPort>? ports,
  });
}
