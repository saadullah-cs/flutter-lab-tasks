import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

class Utilize {
  void toastmessage(BuildContext context, String message) {
    toastification.show(
      context: context,
      type: ToastificationType.success,
      style: ToastificationStyle.flat,
      autoCloseDuration: const Duration(seconds: 5),
      title: Text(message),
    );
  }
}