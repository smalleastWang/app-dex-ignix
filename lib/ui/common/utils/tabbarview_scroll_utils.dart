import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class ScrollGestureRecognizerFactory extends GestureRecognizerFactory<HorizontalDragGestureRecognizer> {
  final PageController pageController;
  final ScrollController scrollController;
  final BuildContext context;

  Drag? _drag;
  bool isP = false;

  ScrollGestureRecognizerFactory({
    required this.pageController,
    required this.scrollController,
    required this.context,
  });

  @override
  HorizontalDragGestureRecognizer constructor() => HorizontalDragGestureRecognizer();

  @override
  void initializer(HorizontalDragGestureRecognizer instance) {
    instance
      ..onStart = _handleDragStart
      ..onUpdate = _handleDragUpdate
      ..onEnd = _handleDragEnd
      ..onCancel = _handleDragCancel;
  }

  void _handleDragStart(DragStartDetails details) {
    _drag = scrollController.position.drag(details, _disposeDrag);
    isP = false;
    return;
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    var scrollDirection = scrollController.position.userScrollDirection;
    if (scrollDirection == ScrollDirection.idle) {
      _drag?.update(details);
      return;
    }

    if ((scrollDirection == ScrollDirection.forward && scrollController.offset <= 0) ||
        (scrollDirection == ScrollDirection.reverse &&
            scrollController.offset >= scrollController.position.maxScrollExtent)) {
      if (isP) {
        _drag?.update(details);
      } else {
        isP = true;
        _drag?.cancel();
        _drag = pageController.position.drag(
            DragStartDetails(globalPosition: details.globalPosition, localPosition: details.localPosition),
            _disposeDrag);
      }
    } else {
      if (!isP) {
        _drag?.update(details);
      } else {
        isP = false;
        _drag?.cancel();
        _drag = scrollController.position.drag(
            DragStartDetails(globalPosition: details.globalPosition, localPosition: details.localPosition),
            _disposeDrag);
      }
    }
  }

  void _handleDragEnd(DragEndDetails details) {
    _drag?.end(details);
  }

  void _handleDragCancel() {
    _drag?.cancel();
  }

  void _disposeDrag() {
    _drag = null;
  }
}
