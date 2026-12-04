# Fresh Basket

A Flutter shopping cart app demonstrating Provider state management. Product
data is stored locally in the app; no backend or database is used.

## Features

- Browse eight products with locally bundled, optimized product photos.
- Search products and filter by category.
- Add products to the cart, adjust quantities, or remove items.
- View item count, subtotal, a 10% discount on subtotals above ৳2,000, and the
  final total.
- Track progress toward the discount and quickly add suggested local products
  from the cart.
- Clear the cart and return to shopping from the empty-cart screen.
- View a locally bundled market photo banner with the discount threshold
  highlighted, plus subtle transitions for cart and quantity interactions.
- Explore product cards with perspective tilt on hover/press, staggered entrance
  motion, and photo transitions into the cart.

## Run

```sh
flutter pub get
flutter run
```

The app uses `CartProvider` (`ChangeNotifier`) for cart and product-filter
state. Cart screens subscribe with `context.watch`, and user actions update
state with `context.read`.
