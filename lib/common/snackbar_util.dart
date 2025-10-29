import 'package:flutter/material.dart';

import '../main.dart';

void showSnackBar(
  String message, {
  Duration duration = const Duration(seconds: 2),
}) {
  scaffoldMessengerKey.currentState?.showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: Colors.green,
      duration: duration,
    ),
  );
}
