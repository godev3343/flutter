// lib/core/widgets/app_toast.dart
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

void showErrorToast(BuildContext context, String message) {
  toastification.show(
    context: context,
    type: ToastificationType.error,
    style: ToastificationStyle.fillColored,
    title: Text(message),
    alignment: Alignment.topCenter,
    autoCloseDuration: const Duration(seconds: 4),
  );
}

void showSuccessToast(BuildContext context, String message) {
  toastification.show(
    context: context,
    type: ToastificationType.success,
    style: ToastificationStyle.fillColored,
    title: Text(message),
    alignment: Alignment.topCenter,
    autoCloseDuration: const Duration(seconds: 3),
  );
}

void showInfoToast(BuildContext context, String message, {String? description}) {
  toastification.show(
    context: context,
    type: ToastificationType.info,
    style: ToastificationStyle.fillColored,
    title: Text(message),
    description: description == null ? null : Text(description),
    alignment: Alignment.topCenter,
    autoCloseDuration: const Duration(seconds: 4),
  );
}
