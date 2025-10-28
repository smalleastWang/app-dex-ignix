import 'package:flutter/material.dart';

class DebouncedElevatedButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final Duration debounceDuration;
  final ButtonStyle? style;
  final Clip clipBehavior;
  final FocusNode? focusNode;
  final bool autofocus;
  final ValueChanged<bool>? onHover;
  final ValueChanged<bool>? onFocusChange;

  const DebouncedElevatedButton({
    super.key,
    required this.child,
    this.onPressed,
    this.onLongPress,
    this.debounceDuration = const Duration(milliseconds: 500),
    this.style,
    this.clipBehavior = Clip.none,
    this.focusNode,
    this.autofocus = false,
    this.onHover,
    this.onFocusChange,
  });

  @override
  State<DebouncedElevatedButton> createState() => _DebouncedElevatedButtonState();
}

class _DebouncedElevatedButtonState extends State<DebouncedElevatedButton> {
  bool _enabled = true;

  void _handleTap() {
    if (!_enabled) return;
    widget.onPressed?.call();
    setState(() => _enabled = false);
    Future.delayed(widget.debounceDuration, () {
      if (mounted) setState(() => _enabled = true);
    });
  }

  void _handleLongPress() {
    if (!_enabled) return;
    widget.onLongPress?.call();
    setState(() => _enabled = false);
    Future.delayed(widget.debounceDuration, () {
      if (mounted) setState(() => _enabled = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.onPressed != null ? _handleTap : null,
      onLongPress: widget.onLongPress != null ? _handleLongPress : null,
      style: widget.style,
      clipBehavior: widget.clipBehavior,
      focusNode: widget.focusNode,
      autofocus: widget.autofocus,
      onHover: widget.onHover,
      onFocusChange: widget.onFocusChange,
      child: widget.child,
    );
  }
}
