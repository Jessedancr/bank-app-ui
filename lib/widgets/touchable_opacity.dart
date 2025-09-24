import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TouchableOpacity extends StatefulWidget {
  final void Function()? onTap;
  final Widget child;
  final double activeOpacity;
  const TouchableOpacity({
    super.key,
    required this.onTap,
    required this.child,
    this.activeOpacity = 0.2,
  });

  @override
  State<TouchableOpacity> createState() => _TouchableOpacityState();
}

class _TouchableOpacityState extends State<TouchableOpacity> {
  final Rx<bool> _isPressed = Rx(false);
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _isPressed.value = true,
      onTapUp: (_) => _isPressed.value = false,
      onTapCancel: () => _isPressed.value = false,
      onTap: widget.onTap,
      child: Obx(
        () => Opacity(
          opacity: _isPressed.value ? widget.activeOpacity : 1,
          child: widget.child,
        ),
      ),
    );
  }
}
