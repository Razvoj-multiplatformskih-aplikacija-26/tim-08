import 'package:domain/domain.dart';
import 'package:flutter/services.dart';

class DeviceCapabilitiesPlugin implements DeviceCapabilitiesPort {
  const DeviceCapabilitiesPlugin();

  static const MethodChannel _channel =
      MethodChannel('com.tim08/device_capabilities');

  @override
  Future<DeviceCapabilities> getCapabilities() async {
    try {
      final result =
          await _channel.invokeMapMethod<String, dynamic>('getCapabilities');
      if (result == null) {
        return const DeviceCapabilities(
          supported: false,
          platformName: 'unknown',
          fallbackMessage:
              'Podaci o uređaju trenutno nisu dostupni na ovoj platformi.',
        );
      }
      return DeviceCapabilities(
        supported: true,
        platformName: (result['platform'] as String?) ?? 'unknown',
        osVersion: result['osVersion'] as String?,
        deviceModel: result['model'] as String?,
        batteryLevel: result['batteryLevel'] as int?,
      );
    } on MissingPluginException {
      return const DeviceCapabilities(
        supported: false,
        platformName: 'unsupported',
        fallbackMessage:
            'Nativni plugin za informacije o uređaju nije podržan na ovoj platformi.',
      );
    } on PlatformException catch (e) {
      return DeviceCapabilities(
        supported: false,
        platformName: 'error',
        fallbackMessage: e.message ?? 'Greška pri čitanju podataka sa uređaja.',
      );
    }
  }
}