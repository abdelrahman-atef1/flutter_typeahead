import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:keyboard_detection/keyboard_detection.dart';
import 'package:flutter_typeahead/src/common/base/suggestions_controller.dart';

/// Hides the suggestions box when the keyboard is closed.
class SuggestionsFieldKeyboardConnector<T> extends StatefulWidget {
  const SuggestionsFieldKeyboardConnector({
    super.key,
    required this.controller,
    required this.child,
    this.hideWithKeyboard = true,
  });

  final SuggestionsController<T> controller;
  final Widget child;
  final bool hideWithKeyboard;

  @override
  State<SuggestionsFieldKeyboardConnector<T>> createState() =>
      _SuggestionsFieldKeyboardConnectorState<T>();
}

class _SuggestionsFieldKeyboardConnectorState<T>
    extends State<SuggestionsFieldKeyboardConnector<T>> {
  late KeyboardDetectionController _keyboardController;
  StreamSubscription<KeyboardState>? _subscription;

  @override
  void initState() {
    super.initState();
    _keyboardController = KeyboardDetectionController();
    _subscription = _keyboardController.stream.listen((state) {
      // Close suggestions when keyboard is hidden
      if (state == KeyboardState.hidden && widget.hideWithKeyboard) {
        widget.controller.close();
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardDetection(
      controller: _keyboardController,
      child: widget.child,
    );
  }
}
