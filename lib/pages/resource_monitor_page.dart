import 'package:flutter/material.dart';
import '../streams/resource_controller.dart';
import '../models/resource_data.dart';

class ResourceMonitorPage extends StatefulWidget {
  @override
  _ResourceMonitorPageState createState() => _ResourceMonitorPageState();
}

class _ResourceMonitorPageState extends State<ResourceMonitorPage> {
  final ResourceController _resourceController = ResourceController();

  @override
  void initState() {
    super.initState();
    _resourceController.start();
  }

  @override
  void dispose() {
    _resourceController.dispose();
    super.dispose();
  }

  Widget _buildUsageBar(String label, double value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label: ${value.toStringAsFixed(1)}%',
          style: TextStyle(fontSize: 18),
        ),
        SizedBox(height: 6),
        LinearProgressIndicator(
          value: value / 100,
          color: color,
          backgroundColor: color.withOpacity(0.3),
          minHeight: 20,
        ),
        SizedBox(height: 16),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Monitor de Recursos Simulado')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: StreamBuilder<ResourceData>(
          stream: _resourceController.stream,
          initialData: ResourceData(0, 0),
          builder: (context, snapshot) {
            final data = snapshot.data!;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildUsageBar('CPU Usage', data.cpuUsage, Colors.blue),
                _buildUsageBar('RAM Usage', data.ramUsage, Colors.green),
              ],
            );
          },
        ),
      ),
    );
  }
}
