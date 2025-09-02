import 'dart:async';
import 'dart:math';

import '../models/resource_data.dart';

class ResourceController {
  final _controller = StreamController<ResourceData>();
  Stream<ResourceData> get stream => _controller.stream;

  Timer? _timer;
  final Random _random = Random();

  void start() {
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      final cpu = _random.nextDouble() * 100;
      final ram = _random.nextDouble() * 100;
      _controller.sink.add(ResourceData(cpu, ram));
    });
  }

  void dispose() {
    _timer?.cancel();
    _controller.close();
  }
}
