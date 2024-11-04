import 'dart:async';
import 'dart:ui';

// 创建一个节流函数
class Throttle {
  final int milliseconds;
  Timer? _timer;

  Throttle({required this.milliseconds});

  void run(VoidCallback action) {
    if (_timer?.isActive ?? false) return;

    action();

    _timer = Timer(Duration(milliseconds: milliseconds), () {
      _timer = null;
    });
  }
}
