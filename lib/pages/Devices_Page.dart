import 'package:flutter/material.dart';
import 'package:sensor_manager_app/router/app_router.dart';

class DevicesPage extends StatefulWidget {
  const DevicesPage({super.key});

  @override
  State<DevicesPage> createState() => _DevicesPageState();
}

class _DevicesPageState extends State<DevicesPage> {
  bool loading = true;
  List<Map<String, dynamic>> devices = [];

  @override
  void initState() {
    super.initState();
    fetchDevices();
  }

  Future<void> fetchDevices() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      devices = [
        {"_id": "1", "name": "Device A", "status": "online"},
        {"_id": "2", "name": "Device B", "status": "offline"},
      ];
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Devices"),
        backgroundColor: Colors.blue, //
      ),
      body: ListView.builder(
        itemCount: devices.length,
        itemBuilder: (context, index) {
          final device = devices[index];
          return Card(
            child: ListTile(
              title: Text(device["name"]),
              subtitle: Text("Trạng thái: ${device["status"]}"),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRouter.devices,
                  arguments: device["_id"],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
