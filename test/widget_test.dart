import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:gadget_store/main.dart';
import 'package:gadget_store/services/auth_service.dart';
import 'package:gadget_store/providers/cart_provider.dart';
import 'package:gadget_store/providers/wishlist_provider.dart';
import 'package:gadget_store/providers/order_provider.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // Wrap TechHarborApp with necessary providers to avoid ProviderNotFoundException during tests
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<AuthService>(create: (_) => AuthService()),
          ChangeNotifierProvider(create: (_) => CartProvider()),
          ChangeNotifierProvider(create: (_) => WishlistProvider()),
          ChangeNotifierProvider(create: (_) => OrderProvider()),
        ],
        child: const TechHarborApp(),
      ),
    );

    // Verify that the app starts. 
    // In a test environment, the StreamBuilder in TechHarborApp
    // will show the loading indicator while waiting for the auth stream.
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
