import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/device.dart';
import '../providers/device_provider.dart';

class DeviceTile extends StatelessWidget {
  final Device device;
  const DeviceTile({Key? key, required this.device}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DeviceProvider>(context, listen: false);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: device.isOn ? Colors.blue.shade50 : Colors.grey.shade100,
              ),
              child: device.iconAsset.isNotEmpty
                  ? Image.asset(device.iconAsset, width: 32, height: 32)
                  : const Icon(Icons.devices, size: 32),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(device.name,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Text(device.room,
                      style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            Column(
              children: [
                Switch(
                  value: device.isOn,
                  onChanged: (_) => provider.togglePower(device.id),
                ),
                if (device.type == DeviceType.light ||
                    device.type == DeviceType.speaker)
                  SizedBox(
                    width: 120,
                    child: Slider(
                      value: device.value,
                      min: 0.0,
                      max: 1.0,
                      onChanged: device.isOn
                          ? (val) => provider.setValue(device.id, val)
                          : null,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
