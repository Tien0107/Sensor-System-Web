import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue, // nền xanh
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(// viền trắng
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              "Dashboard",
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
        actions: [
          // 🔔 ICON THÔNG BÁO
          PopupMenuButton<String>(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onSelected: (value) {
              // 👉 Xử lý khi click từng thông báo
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Bạn chọn: $value")),
              );
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: "noti1",
                child: ListTile(
                  leading: Icon(Icons.mail, color: Colors.blue),
                  title: Text("Bạn có 1 tin nhắn mới"),
                ),
              ),
              const PopupMenuItem(
                value: "noti2",
                child: ListTile(
                  leading: Icon(Icons.warning, color: Colors.orange),
                  title: Text("Cảnh báo cảm biến nhiệt độ"),
                ),
              ),
              const PopupMenuItem(
                value: "noti3",
                child: ListTile(
                  leading: Icon(Icons.update, color: Colors.green),
                  title: Text("Hệ thống đã cập nhật"),
                ),
              ),
            ],
          ),

          PopupMenuButton<String>(
            icon: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Colors.blue),
            ),
            onSelected: (value) {
              if (value == "profile") {
                // 👉 đi tới trang profile
                Navigator.pushNamed(context, "/profile");
              } else if (value == "settings") {
                Navigator.pushNamed(context, "/settings");
              } else if (value == "logout") {
                Navigator.pushNamed(context, "/login");
                // 👉 xử lý logout
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Bạn đã logout!")),
                );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: "profile",
                child: Text("Profile"),
              ),
              const PopupMenuItem(
                value: "settings",
                child: Text("Settings"),
              ),
              const PopupMenuItem(
                value: "logout",
                child: Text("Logout"),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ========== GRID CARD ==========
            GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(16),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      "/devices",
                      arguments: {"sensorId": "123"},
                    );
                  },
                  child: const DashboardCard(
                      title: "Thiết bị", icon: Icons.devices),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      "/stations",
                      arguments: {"stationId": "ST01"},
                    );
                  },
                  child: const DashboardCard(
                      title: "Trạm", icon: Icons.apartment),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      "/sensors",
                      arguments: {"sensorId": "SENSOR01"},
                    );
                  },
                  child: const DashboardCard(
                      title: "Cảm biến", icon: Icons.sensors),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      "/users",
                      arguments: {"userId": "U001"},
                    );
                  },
                  child: const DashboardCard(
                      title: "Người dùng", icon: Icons.person),
                ),
              ],
            ),

            // ========== LIST SENSOR ==========
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                "Cảm biến gần đây",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                SensorItem(name: "Nhiệt độ", value: "37°C"),
                SensorItem(name: "Độ ẩm", value: "65%"),
                SensorItem(name: "Áp suất", value: "1013 hPa"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Widget Card chung
class DashboardCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const DashboardCard({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 50, color: Colors.blue),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

// Widget cho từng cảm biến
class SensorItem extends StatelessWidget {
  final String name;
  final String value;

  const SensorItem({super.key, required this.name, required this.value});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.sensors, color: Colors.green),
      title: Text(name),
      subtitle: Text("Giá trị: $value"),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        // 👉 sau này có thể chuyển sang SensorDetailPage
      },
    );
  }
}
