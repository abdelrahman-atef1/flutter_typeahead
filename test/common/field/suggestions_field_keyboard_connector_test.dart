import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_typeahead/src/common/base/suggestions_controller.dart';
import 'package:flutter_typeahead/src/common/field/suggestions_field_keyboard_connector.dart';

void main() {
  group('SuggestionsFieldKeyboardConnector', () {
    late SuggestionsController controller;
    late Widget child;

    setUp(() {
      controller = SuggestionsController();
      child = Container();
    });

    tearDown(() {
      controller.dispose();
    });

    testWidgets('closes suggestions box when keyboard is hidden',
        (WidgetTester tester) async {
      // Reset viewInsets before test
      tester.view.resetViewInsets();
      
      controller.open();

      await tester.pumpWidget(
        MaterialApp(
          home: Material(
            child: SuggestionsFieldKeyboardConnector(
              controller: controller,
              hideWithKeyboard: true,
              child: child,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Simulate keyboard visible
      tester.view.viewInsets = const FakeViewPadding(bottom: 200.0);
      await tester.pumpAndSettle();

      // Simulate keyboard hidden
      tester.view.resetViewInsets();
      await tester.pumpAndSettle();

      expect(controller.isOpen, isFalse);
      
      // Dispose widget tree to clean up timers
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      
      // Reset viewInsets after test
      tester.view.resetViewInsets();
    });

    testWidgets(
        'does not close suggestions box when keyboard is hidden and hideWithKeyboard is false',
        (WidgetTester tester) async {
      // Reset viewInsets before test
      tester.view.resetViewInsets();
      
      controller.open();

      await tester.pumpWidget(
        MaterialApp(
          home: Material(
            child: SuggestionsFieldKeyboardConnector(
              controller: controller,
              hideWithKeyboard: false,
              child: child,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Simulate keyboard visible
      tester.view.viewInsets = const FakeViewPadding(bottom: 200.0);
      await tester.pumpAndSettle();

      // Simulate keyboard hidden
      tester.view.resetViewInsets();
      await tester.pumpAndSettle();

      expect(controller.isOpen, isTrue);
      
      // Dispose widget tree to clean up timers
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      
      // Reset viewInsets after test
      tester.view.resetViewInsets();
    });
  });
}
