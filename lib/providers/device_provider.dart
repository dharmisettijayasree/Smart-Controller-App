import 'package:flutter/material.dart';
import '../models/device.dart';

class DeviceProvider extends ChangeNotifier {
  final List<Device> _devices = [];

  List<Device> get devices => List.unmodifiable(_devices);

  void loadMockData() {
    _devices.clear();
    _devices.addAll([
      Device(
        id: 'd1',
        name: 'Living Room Lamp',
        type: DeviceType.light,
        isOn: true,
        value: 0.8,
        room: 'Living Room',
        iconAsset: 'assets/images/lamp.jpg',
      ),
      Device(
        id: 'd2',
        name: 'Bedroom Plug',
        type: DeviceType.plug,
        isOn: false,
        value: 0.0,
        room: 'Bedroom',
        iconAsset: 'assets/images/plug.jpg',
      ),
      Device(
        id: 'd3',
        name: 'Thermostat',
        type: DeviceType.thermostat,
        isOn: true,
        value: 22.5,
        room: 'Hall',
        iconAsset: 'assets/images/thermostat.jpg',
      ),
      Device(
        id: 'd4',
        name: 'Kitchen Speaker',
        type: DeviceType.speaker,
        isOn: false,
        value: 0.4,
        room: 'Kitchen',
        iconAsset: 'assets/images/kitchenspeaker.jpg',
      ),
    ]);
    notifyListeners();
  }

  void togglePower(String id) {
    final index = _devices.indexWhere((d) => d.id == id);
    if (index != -1) {
      _devices[index].isOn = !_devices[index].isOn;
      notifyListeners();
    }
  }

  void setValue(String id, double value) {
    final index = _devices.indexWhere((d) => d.id == id);
    if (index != -1) {
      _devices[index].value = value;
      notifyListeners();
    }
  }

  Device? findById(String id) =>
      // ignore: cast_from_null_always_fails
      _devices.firstWhere((d) => d.id == id, orElse: () => null as Device);
}
