class NetworkPort {
  final String name;
  final String shortName;
  final int adapterNumber;
  final int portNumber;
  final bool isConnected;

  const NetworkPort({
    required this.name,
    required this.shortName,
    required this.adapterNumber,
    required this.portNumber,
    this.isConnected = false,
  });

  String get id => '$adapterNumber:$portNumber';

  NetworkPort copyWith({bool? isConnected}) {
    return NetworkPort(
      name: name,
      shortName: shortName,
      adapterNumber: adapterNumber,
      portNumber: portNumber,
      isConnected: isConnected ?? this.isConnected,
    );
  }
}
