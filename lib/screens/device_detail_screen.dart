import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/device_provider.dart';
import '../models/device.dart';

class DeviceDetailScreen extends StatelessWidget {
  final String deviceId;
  const DeviceDetailScreen({Key? key, required this.deviceId})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DeviceProvider>(context);
    final device = provider.devices.firstWhere((d) => d.id == deviceId);

    return Scaffold(
      appBar: AppBar(
        title: Text(device.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  SizedBox(
                    height: 150,
                    child: device.iconAsset.isNotEmpty
                        ? Image.asset(device.iconAsset)
                        : const Icon(Icons.devices, size: 120),
                  ),
                  const SizedBox(height: 10),
                  Text(device.room, style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Power', style: TextStyle(fontSize: 16)),
                Switch(
                  value: device.isOn,
                  onChanged: (_) => provider.togglePower(device.id),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (device.type == DeviceType.light)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Brightness', style: TextStyle(fontSize: 16)),
                  Slider(
                    value: device.value,
                    min: 0.0,
                    max: 1.0,
                    onChanged: device.isOn
                        ? (val) => provider.setValue(device.id, val)
                        : null,
                  ),
                ],
              ),
            if (device.type == DeviceType.thermostat)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Temperature', style: TextStyle(fontSize: 16)),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () =>
                            provider.setValue(device.id, device.value - 0.5),
                        icon: const Icon(Icons.remove),
                      ),
                      Text('${device.value.toStringAsFixed(1)}°C'),
                      IconButton(
                        onPressed: () =>
                            provider.setValue(device.id, device.value + 0.5),
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  )
                ],
              ),
          ],
        ),
      ),
    );
  }
}
