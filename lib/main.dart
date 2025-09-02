import 'package:flutter/material.dart';
import 'pages/resource_monitor_page.dart';

void main() => runApp(ResourceMonitorApp());

class ResourceMonitorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Monitor de Recursos Simulado',
      home: ResourceMonitorPage(),
    );
  }
}
