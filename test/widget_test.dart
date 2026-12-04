import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ostad_provider_cart/main.dart';
import 'package:ostad_provider_cart/models/product.dart';
import 'package:ostad_provider_cart/providers/cart_provider.dart';
import 'package:provider/provider.dart';

void main() {
  test('every catalog product has a bundled local photo', () async {
    for (final product in Product.catalog) {
      final image = await rootBundle.load(product.imageAsset);
      expect(image.lengthInBytes, greaterThan(0), reason: product.name);
    }
  });

  test('cart totals, quantities, and discount stay in sync', () {
    final cart = CartProvider();
    final coffee = Product.catalog.firstWhere(
      (product) => product.id == 'coffee',
    );

    cart.addToCart(coffee);
    cart.addToCart(coffee);
    cart.addToCart(coffee);
    cart.addToCart(coffee);

    expect(cart.itemCount, 4);
    expect(cart.subtotal, 2720);
    expect(cart.discount, 272);
    expect(cart.total, 2448);

    cart.decreaseQuantity(coffee.id);
    expect(cart.itemCount, 3);
    expect(cart.subtotal, 2040);
    expect(cart.discount, 204);

    cart.clearCart();
    for (final id in ['coffee', 'honey', 'cheese', 'bread', 'croissant']) {
      cart.addToCart(Product.catalog.firstWhere((product) => product.id == id));
    }
    expect(cart.subtotal, 2000);
    expect(cart.discount, 0);

    cart.addToCart(
      Product.catalog.firstWhere((product) => product.id == 'strawberry'),
    );
    expect(cart.subtotal, 2320);
    expect(cart.discount, 232);
    expect(cart.total, 2088);

    cart.clearCart();
    expect(cart.isEmpty, isTrue);
    expect(cart.total, 0);
  });

  test('product search and category filters are applied together', () {
    final cart = CartProvider();

    cart.selectCategory('Bakery');
    expect(
      cart.filteredProducts.map((product) => product.id),
      containsAll(['bread', 'croissant']),
    );

    cart.updateSearch('bread');
    expect(cart.filteredProducts.map((product) => product.id), ['bread']);
  });

  testWidgets('products can be added, adjusted, and cleared from the cart', (
    tester,
  ) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CartProvider(),
        child: const FreshBasketApp(),
      ),
    );

    final addButton = find.byKey(const Key('add-to-cart-avocado'));
    await tester.ensureVisible(addButton);
    await tester.pumpAndSettle();
    await tester.tap(addButton);
    await tester.pump();
    await tester.tap(find.byKey(const Key('cart_button')));
    await tester.pumpAndSettle();

    expect(find.text('Avocado'), findsOneWidget);
    expect(find.text('Total items'), findsOneWidget);
    expect(find.text('1'), findsNWidgets(2));

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('2'), findsNWidgets(2));

    await tester.tap(find.text('Clear cart'));
    await tester.pump();
    expect(find.text('Your basket is empty'), findsOneWidget);
    expect(find.text('Back to products'), findsOneWidget);
  });
}
