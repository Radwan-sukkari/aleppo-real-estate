import 'package:flutter/material.dart';

class AppSnackBar extends SnackBar {
  AppSnackBar({
    Key? key,
    required String content,
    required int duration,
    required bool isIndicator ,
  }) : super(
    key: key,
    backgroundColor: Colors.blue.withOpacity(0.70),
    behavior: SnackBarBehavior.floating,
    margin: const EdgeInsets.all(16),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    duration: Duration(microseconds: duration),
    content: Row(
      children: [
        if (isIndicator)
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            strokeWidth: 2,
          ),
        if (isIndicator) const SizedBox(width: 16), // Add spacing if indicator exists
        Expanded(
          child: Text(
            content,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    ),
  );
}
