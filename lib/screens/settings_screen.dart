import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cài đặt")),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.thermostat),
            title: const Text("Đơn vị nhiệt độ"),
            subtitle: const Text("Độ C (°C)"),
            trailing: Switch(value: true, onChanged: (val) {}), // Demo switch
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text("Phiên bản ứng dụng"),
            subtitle: const Text("1.0.0 - Student Project"),
          ),
        ],
      ),
    );
  }
}