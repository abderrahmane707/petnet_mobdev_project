import 'package:petnet_mobdev_project/core/utils/message_translator.dart';
import 'package:flutter/material.dart';

class MySnackBar {
  MySnackBar._();

  static const _green = Color(0xFF5F8A4B);
  static const _red = Color(0xFFB3402A);

  static void success(BuildContext context, String message) {
    showOn(ScaffoldMessenger.of(context), message);
  }

  static void error(BuildContext context, String message) {
    showOn(ScaffoldMessenger.of(context), message, isError: true);
  }

  static void showOn(
    ScaffoldMessengerState messenger,
    String message, {
    bool isError = false,
  }) {
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Builder(
            builder: (context) => Text(translateMessage(context, message)),
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: isError ? _red : _green,
          duration: Duration(seconds: isError ? 6 : 2),
        ),
      );
  }
}