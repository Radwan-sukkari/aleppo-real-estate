import 'dart:async';

import 'package:flutter/material.dart';

import '../widgets/verify_form.dart';

class VerifyScreen extends StatelessWidget {
  const VerifyScreen({super.key, required this.number});

  final String number;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: VerifyForm(number: number,),
    );
  }
}
