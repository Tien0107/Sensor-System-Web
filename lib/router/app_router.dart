import 'package:flutter/material.dart';

// Import các page bạn có
import 'package:sensor_manager_app/pages/dashboard_page.dart';
import 'package:sensor_manager_app/pages/devices_page.dart';
import 'package:sensor_manager_app/pages/stations_page.dart';
import 'package:sensor_manager_app/pages/login_page.dart';
import 'package:sensor_manager_app/pages/sensorDetail_page.dart';
import 'package:sensor_manager_app/pages/Sensor_Page.dart';
import 'package:sensor_manager_app/pages/Profile_Page.dart';

class AppRouter {
  // Đặt tên route constant để dễ quản lý
  static const String dashboard = "/";
  static const String devices = "/devices";
  static const String stations = "/stations";
  static const String login = "/login";
  static const String sensorDetail = "/sensors/Detail";
  static const String sensor = "/sensors";
  static const String profile = "/profile";

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardPage());

      case devices:
        return MaterialPageRoute(builder: (_) => const DevicesPage());

      case stations:
        return MaterialPageRoute(builder: (_) => const StationsPage());

      case login:
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case profile:
        return MaterialPageRoute(builder: (_) => const ProfilePage());

      case '/sensors':
        return MaterialPageRoute(builder: (_) => const SensorListPage());

      case '/sensors/detail':
        final sensorId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => SensorDetailPage(sensorId: sensorId),
        );


      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text("Page not found")),
          ),
        );
    }
  }
}
