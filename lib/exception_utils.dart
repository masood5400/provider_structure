import 'package:flutter/material.dart';

class ExceptionUtils {
  /// Converts an exception to a user-friendly message.
  static void handleException(BuildContext context, String errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(errorMessage),
        duration: const Duration(milliseconds: 300),
      ),
    );
  }
}
