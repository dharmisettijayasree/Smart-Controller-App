enum DeviceType { light, plug, thermostat, speaker }

class Device {
  final String id;
  final String name;
  final DeviceType type;
  bool isOn;
  double value; // brightness / temp / volume etc.
  final String room;
  final String iconAsset; // path to asset

  Device({
    required this.id,
    required this.name,
    required this.type,
    this.isOn = false,
    this.value = 0.0,
    this.room = '',
    this.iconAsset = '',
  });

  Device copyWith({
    bool? isOn,
    double? value,
  }) {
    return Device(
      id: id,
      name: name,
      type: type,
      isOn: isOn ?? this.isOn,
      value: value ?? this.value,
      room: room,
      iconAsset: iconAsset,
    );
  }
}
