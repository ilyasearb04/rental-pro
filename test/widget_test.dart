
import 'package:flutter_test/flutter_test.dart';
import 'package:rental_pro/main.dart';

void main() {
  testWidgets('Rental Pro Login Screen test',
      (WidgetTester tester) async {

    await tester.pumpWidget(const RentalProApp());

    expect(find.text('RENTAL PRO'), findsOneWidget);
    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(find.text('Sign in to continue'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Forgot Password?'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
  });
}
