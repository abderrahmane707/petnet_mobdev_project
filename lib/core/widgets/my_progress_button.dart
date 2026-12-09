import 'package:flutter/material.dart';
import 'custom_button.dart';

import '../utils/return_result.dart';
import 'my_snack_bar.dart';

class MyProgressButton extends StatefulWidget {
  final String label;
  final Future<ReturnResult> Function() onPressed;
  final ButtonKind kind;
  final bool silent;

  const MyProgressButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.kind = ButtonKind.primary,
    this.silent = false,
  });

  @override
  State<MyProgressButton> createState() => _MyProgressButtonState();
}

class _MyProgressButtonState extends State<MyProgressButton> {
  bool _isLoading = false;

  Future<void> _handlePress() async {
    if (_isLoading) return;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _isLoading = true);
    try {
      final result = await widget.onPressed();
      if (!widget.silent) {
        if (result.state) {
          if (result.message.isNotEmpty) {
            MySnackBar.showOn(messenger, result.message);
          }
        } else {
          MySnackBar.showOn(
            messenger,
            result.message.isEmpty ? 'Operation failed' : result.message,
            isError: true,
          );
        }
      }
    } catch (_) {
      if (!widget.silent) {
        MySnackBar.showOn(messenger, 'Operation Failed...', isError: true);
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final spinnerColor = widget.kind == ButtonKind.secondary
        ? Theme.of(context).colorScheme.primary
        : Colors.white;

    return Stack(
      alignment: Alignment.center,
      children: [
        CustomButton(
          label: _isLoading ? '' : widget.label,
          kind: widget.kind,
          onPressed: _handlePress,
        ),
        if (_isLoading)
          IgnorePointer(
            child: SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: spinnerColor,
              ),
            ),
          ),
      ],
    );
  }
}