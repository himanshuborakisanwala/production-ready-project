import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:production_ready_project/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('E2E: Login → Browse → Add to Cart → Checkout', () {
    testWidgets('full user flow', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: ShopEaseApp()),
      );
      await tester.pumpAndSettle();

      // --- Step 1: Login ---
      // Should be on the login screen
      expect(find.text('Welcome Back'), findsOneWidget);

      // Enter credentials
      await tester.enterText(
        find.byType(TextFormField).first,
        'john@example.com',
      );
      await tester.enterText(
        find.byType(TextFormField).last,
        'password123',
      );

      // Tap sign in
      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();

      // --- Step 2: Browse Products ---
      // Should navigate to product list
      expect(find.text('ShopEase'), findsOneWidget);

      // Wait for products to load
      await tester.pumpAndSettle(const Duration(seconds: 1));

      // Should see product cards
      expect(find.text('Product 1'), findsWidgets);

      // --- Step 3: View Product Detail ---
      // Tap on first product
      await tester.tap(find.text('Product 1').first);
      await tester.pumpAndSettle(const Duration(seconds: 1));

      // Should see product detail
      expect(find.text('Description'), findsOneWidget);
      expect(find.text('Add to Cart'), findsOneWidget);

      // --- Step 4: Add to Cart ---
      await tester.tap(find.text('Add to Cart'));
      await tester.pumpAndSettle();

      // Should see snackbar confirmation
      expect(find.text('Added to cart'), findsOneWidget);

      // --- Step 5: Go to Cart ---
      await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
      await tester.pumpAndSettle(const Duration(seconds: 1));

      // Should see cart screen
      expect(find.text('Cart'), findsOneWidget);
      expect(find.text('Checkout'), findsOneWidget);

      // --- Step 6: Checkout ---
      await tester.tap(find.text('Checkout'));
      await tester.pumpAndSettle(const Duration(seconds: 1));

      // Should see checkout screen
      expect(find.text('Delivery Address'), findsOneWidget);
      expect(find.text('Order Summary'), findsOneWidget);
      expect(find.text('Place Order'), findsOneWidget);
    });
  });
}
