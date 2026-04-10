import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

void alertDialog({required String message, bool isError = true}) {
  toastification.dismissAll(delayForAnimation: true);

  toastification.show(
    description: Text(
      message,
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
    style: .minimal,
    type: !isError ? ToastificationType.success : ToastificationType.error,
    autoCloseDuration: const Duration(seconds: 3),
  );
}
