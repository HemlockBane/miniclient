import 'dart:developer' as dev;

import 'package:injectable/injectable.dart';

@lazySingleton
class TideMonitoring {
  const TideMonitoring();

  Future<void> log(String message) async {
    dev.log(
      'LOG: $message',
      time: DateTime.now(),
    );
  }
}
