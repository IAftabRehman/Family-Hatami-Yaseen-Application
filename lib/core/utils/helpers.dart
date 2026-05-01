import 'package:flutter/material.dart';

/// General helper methods for the application.
/// Includes UI helpers like SnackBar displays and validation logic.
class AppHelpers {
  static void showSnackBar(BuildContext context, String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Add more global helper functions as the app grows
}
