# Hamster Shop

A simple e-commerce mobile app built with Flutter. Users can sign up, browse products, search and filter by category, view product details, manage a shopping cart, and place an order.

## How to run

1. Install Flutter (3.29.1 or newer) and Android Studio.
2. Clone the repository:
   ```
   git clone https://github.com/Rouds008/hamster-shop.git
   cd hamster-shop
   ```
3. Install packages:
   ```
   flutter pub get
   ```
4. Connect an Android phone (USB debugging on) or start an emulator.
5. Run the app:
   ```
   flutter run
   ```

## Features completed

- Sign up and login (mock/local login using shared_preferences)
- Home screen with product listing (data from fakestoreapi.com)
- Product categories and search
- Product details page (image, name, price, description)
- Cart: add, remove, change quantity, live total
- Checkout form and order confirmation screen
- Dark mode (saved between sessions)
- Loading and error states
- Logout

## Packages and state management

- `provider`: state management. I chose Provider because it is simple, official, and enough for an app of this size.
- `http`: API calls to fakestoreapi.com
- `shared_preferences`: saves the user account (local login) and the theme choice

## Project structure

```
lib/
  main.dart
  models/       Product, CartItem
  screens/      login, signup, home, product details, cart, checkout, confirmation
  widgets/      ProductCard
  services/     ProductService (API calls)
  providers/    Product, Cart, Auth, Theme providers
```

## Screenshots

![Home](screenshots/home.png)
![Home dark mode](screenshots/home-dark.png)
![Details](screenshots/details.png)
![Cart](screenshots/cart.png)
![Cart with quantity 2](screenshots/cart-qty2.png)
![Checkout](screenshots/checkout.png)
![Confirmation](screenshots/confirmation.png)

## Known issues and future improvements

- Login is a mock: the password is stored locally as plain text. A real app would use a backend and hashed passwords.
- The cart is not saved after the app is closed.
- No favorites/wishlist yet.
- Orders are not sent to a server.