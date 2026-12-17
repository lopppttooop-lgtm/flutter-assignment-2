import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:assignment_2/main.dart';

void main() {
  testWidgets(
    'App supports theme toggle, form validation, submission, and reset',
    (WidgetTester tester) async {
      // Use a tall mobile-friendly test viewport so all form fields remain accessible.
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const AssignmentApp());
      await tester.pump();

      // Verify initial A1 themed screen and navigation tabs.
      expect(find.text('Developer Profile'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);
      expect(find.text('Catalog'), findsOneWidget);
      expect(find.text('Register'), findsOneWidget);

      // Verify manual Light -> Dark theme toggle works.
      expect(find.byTooltip('Switch to Dark Mode'), findsOneWidget);
      await tester.tap(find.byTooltip('Switch to Dark Mode'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Switch to Light Mode'), findsOneWidget);

      // Navigate to the Registration tab.
      await tester.tap(find.text('Register'));
      await tester.pumpAndSettle();
      expect(find.text('Registration Form'), findsOneWidget);

      // Submit empty form to trigger validation errors.
      final Finder submitButton = find.byKey(const Key('submit_button'));
      await tester.ensureVisible(submitButton);
      await tester.tap(submitButton);
      await tester.pumpAndSettle();

      expect(find.text('Full name is required.'), findsOneWidget);
      expect(find.text('Email address is required.'), findsOneWidget);
      expect(find.text('Password is required.'), findsOneWidget);
      expect(find.text('Phone number is required.'), findsOneWidget);
      expect(find.text('Please select your academic major.'), findsOneWidget);
      expect(
        find.text('You must accept the Terms and Conditions.'),
        findsOneWidget,
      );

      // Verify autovalidateMode re-validates live as the user types.
      final Finder fullNameField = find.byKey(const Key('full_name_field'));
      await tester.ensureVisible(fullNameField);
      await tester.enterText(fullNameField, 'Ab');
      await tester.pump();
      expect(
        find.text('Full name must be at least 3 characters.'),
        findsOneWidget,
      );

      // Fill all fields with valid data.
      await tester.enterText(fullNameField, 'Saeed Al-Sleam');

      final Finder emailField = find.byKey(const Key('email_field'));
      await tester.ensureVisible(emailField);
      await tester.enterText(emailField, 'saeed@university.edu.sa');

      final Finder passwordField = find.byKey(const Key('password_field'));
      await tester.ensureVisible(passwordField);
      await tester.enterText(passwordField, 'SecurePass123');

      final Finder phoneField = find.byKey(const Key('phone_field'));
      await tester.ensureVisible(phoneField);
      await tester.enterText(phoneField, '0512345678');

      final Finder majorDropdown = find.byKey(const Key('major_dropdown'));
      await tester.ensureVisible(majorDropdown);
      await tester.tap(majorDropdown);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Computer Science').last);
      await tester.pumpAndSettle();

      final Finder termsCheckbox = find.byKey(const Key('terms_checkbox'));
      await tester.ensureVisible(termsCheckbox);
      await tester.tap(termsCheckbox);
      await tester.pumpAndSettle();

      // Submit valid form and verify SnackBar + AlertDialog summary.
      await tester.ensureVisible(submitButton);
      await tester.tap(submitButton);
      await tester.pumpAndSettle();

      expect(find.text('Registration Summary'), findsOneWidget);
      expect(
        find.text('Registration submitted successfully for Saeed Al-Sleam!'),
        findsOneWidget,
      );

      // Dismiss dialog and verify Reset clears the form fields cleanly.
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();

      final Finder resetButton = find.byKey(const Key('reset_button'));
      await tester.ensureVisible(resetButton);
      await tester.tap(resetButton);
      await tester.pumpAndSettle();

      expect(find.text('Full name is required.'), findsNothing);
      expect(find.text('Submitted Registrations (1)'), findsOneWidget);
    },
  );
}