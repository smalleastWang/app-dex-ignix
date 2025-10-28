import 'package:flutter/material.dart';

class DebouncedInkWell extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Duration debounceDuration;
  final BorderRadius? borderRadius;

  const DebouncedInkWell({
    super.key,
    required this.child,
    this.onTap,
    this.debounceDuration = const Duration(milliseconds: 500),
    this.borderRadius,
  });

  @override
  State<DebouncedInkWell> createState() => _DebouncedInkWellState();
}

class _DebouncedInkWellState extends State<DebouncedInkWell> {
  bool _enabled = true;

  void _handleTap() {
    if (!_enabled) return;
    widget.onTap?.call();
    setState(() => _enabled = false);
    Future.delayed(widget.debounceDuration, () {
      if (mounted) setState(() => _enabled = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: widget.borderRadius,
      onTap: widget.onTap != null ? _handleTap : null,
      child: widget.child,
    );
  }
}
