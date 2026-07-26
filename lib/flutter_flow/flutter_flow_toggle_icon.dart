import 'package:flutter/material.dart';

class ToggleIcon extends StatelessWidget {
  const ToggleIcon({super.key, required this.onPressed, required this.value, required this.onIcon, required this.offIcon});
  final Future<void> Function()? onPressed;
  final bool value;
  final Widget onIcon;
  final Widget offIcon;
  @override
  Widget build(BuildContext context) => IconButton(
        onPressed: onPressed == null ? null : () => onPressed!(),
        icon: value ? onIcon : offIcon,
      );
}
