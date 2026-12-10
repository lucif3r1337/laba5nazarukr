import 'package:atelier_widgets/main.dart';
import 'package:atelier_widgets/models/user.dart';
import 'package:atelier_widgets/utils/app_state.dart';
import 'package:atelier_widgets/utils/constants.dart';
import 'package:atelier_widgets/widgets/animated_counter.dart';
import 'package:atelier_widgets/widgets/custom_button.dart';
import 'package:atelier_widgets/widgets/product_card.dart';
import 'package:atelier_widgets/widgets/profile_widget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget shell(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  test('state validates updates and tracks totals and favorites', () {
    final state = AppState();
    addTearDown(state.dispose);
    final product = demoProducts.first;
    expect(state.saveUser('  ', 'r@example.com'), isNotNull);
    expect(state.saveUser('Роман', 'bad'), isNotNull);
    expect(state.saveUser('Роман', 'r@example.com'), isNull);
    state.addToCart(product);
    state.addToCart(product);
    expect(state.cartTotal, product.price * 2);
    state.removeFromCart(product);
    expect(state.cartItemsCount, 1);
    state.toggleFavorite(product);
    expect(state.isFavorite(product), isTrue);
    state.toggleFavorite(product);
    expect(state.isFavorite(product), isFalse);
  });

  testWidgets('button renders, invokes callback and disables during loading', (
    tester,
  ) async {
    var hits = 0;
    await tester.pumpWidget(
      shell(CustomButton(text: 'Дія', onPressed: () => hits++)),
    );
    await tester.tap(find.text('Дія'));
    expect(hits, 1);
    await tester.pumpWidget(
      shell(
        CustomButton(text: 'Дія', isLoading: true, onPressed: () => hits++),
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.tap(find.text('Дія'));
    expect(hits, 1);
  });

  testWidgets('profile renders both layouts', (tester) async {
    const user = User(name: 'Роман Назарук', email: 'r@example.com');
    for (final compact in [false, true]) {
      await tester.pumpWidget(
        shell(ProfileWidget(user: user, isCompact: compact)),
      );
      expect(find.text(user.email), findsOneWidget);
      expect(find.text('РН'), findsOneWidget);
    }
  });

  testWidgets('counter reaches its maximum and blocks an extra increment', (
    tester,
  ) async {
    await tester.pumpWidget(
      shell(const AnimatedCounter(initialValue: 1, maxValue: 2)),
    );
    await tester.tap(find.byTooltip('Збільшити'));
    await tester.pumpAndSettle();
    expect(find.text('2'), findsOneWidget);
    expect(
      tester
          .widget<IconButton>(find.widgetWithIcon(IconButton, Icons.add))
          .onPressed,
      isNull,
    );
  });

  testWidgets('product zoom opens and favorite can be toggled by swipe', (
    tester,
  ) async {
    var favorites = 0;
    await tester.pumpWidget(
      shell(
        SizedBox(
          width: 300,
          child: ProductCard(
            product: demoProducts.first,
            onFavoriteToggle: () => favorites++,
          ),
        ),
      ),
    );
    await tester.tap(find.byType(ProductArt));
    await tester.pumpAndSettle();
    expect(find.byType(InteractiveViewer), findsOneWidget);
    await tester.tap(find.byTooltip('Закрити'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(Dismissible), const Offset(260, 0));
    await tester.pumpAndSettle();
    expect(favorites, 1);
    expect(find.byType(ProductCard), findsOneWidget);
  });

  testWidgets('catalog, favorite filter and cart share app state', (
    tester,
  ) async {
    await tester.pumpWidget(const AtelierApp());
    await tester.tap(find.text('Перейти до каталогу'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Додати в обране').first);
    await tester.tap(find.text('Лише обране'));
    await tester.pumpAndSettle();
    expect(find.text('Field Pack'), findsOneWidget);
    expect(find.text('Ridge Bottle'), findsNothing);
    await tester.tap(find.byTooltip('Додати в кошик'));
    await tester.tap(find.byTooltip('Відкрити кошик'));
    await tester.pumpAndSettle();
    expect(find.text('Разом: 2190 ₴'), findsOneWidget);
    await tester.tap(find.byTooltip('Видалити одиницю'));
    await tester.pumpAndSettle();
    expect(find.text('Кошик поки порожній.'), findsOneWidget);
  });
}
