import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/devices/network_device.dart';

final topologyProvider =
    NotifierProvider<TopologyNotifier, List<NetworkDevice>>(
      TopologyNotifier.new,
    );

class TopologyNotifier extends Notifier<List<NetworkDevice>> {
  @override
  List<NetworkDevice> build() => [];

  void addDevice(NetworkDevice device) {
    state = [...state, device];
  }

  void removeDevice(String id) {
    state = state.where((device) => device.id != id).toList();
  }

  void moveDevice(String id, double dx, double dy) {
    state = [
      for (final device in state)
        if (device.id == id)
          device.copyWith(x: device.x + dx, y: device.y + dy)
        else
          device,
    ];
  }
}
