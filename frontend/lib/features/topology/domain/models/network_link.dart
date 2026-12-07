class NetworkLink {
  final String id;

  final String sourceDeviceId;
  final int sourceAdapterNumber;
  final int sourcePortNumber;

  final String targetDeviceId;
  final int targetAdapterNumber;
  final int targetPortNumber;

  const NetworkLink({
    required this.id,
    required this.sourceDeviceId,
    required this.sourceAdapterNumber,
    required this.sourcePortNumber,
    required this.targetDeviceId,
    required this.targetAdapterNumber,
    required this.targetPortNumber,
  });
}
