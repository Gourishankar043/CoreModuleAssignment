
import 'dart:async';

import 'package:flutter/material.dart';

/// Runs the first tap immediately and ignores further taps
/// until the debounce duration has elapsed.
class Debouncer extends StatefulWidget {
  final VoidCallback? onPress;
  final Widget child;
  final Duration duration;
  final bool enabled;

  const Debouncer({
    super.key,
    required this.child,
    this.onPress,
    this.duration = const Duration(milliseconds: 500),
    this.enabled = true,
  });

  @override
  State<Debouncer> createState() => _DebouncerState();
}

class _DebouncerState extends State<Debouncer> {
  Timer? _timer;

  void _handlePress() {
    if (!widget.enabled) {
      widget.onPress?.call();
      return;
    }

    if (_timer?.isActive ?? false) {
      return;
    }

    // Start the debounce window before calling the callback.
    _timer = Timer(widget.duration, () {});

    // The first tap fires immediately.
    widget.onPress?.call();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onPress == null ? null : _handlePress,
      child: widget.child,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
