// Za 5. stavku
abstract interface class DeviceCapabilitiesPort {
  Future<DeviceCapabilities> getCapabilities();
}

final class DeviceCapabilities {
  const DeviceCapabilities({
    required this.supported,
    required this.platformName,
    this.osVersion,
    this.deviceModel,
    this.batteryLevel,
    this.fallbackMessage,
  });

  final bool supported;
  final String platformName;
  final String? osVersion;
  final String? deviceModel;
  final int? batteryLevel; // 0..100
  final String? fallbackMessage;
}