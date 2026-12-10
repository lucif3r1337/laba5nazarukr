import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../utils/app_state.dart';
import '../utils/constants.dart';
import '../widgets/product_card.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key, required this.state});
  final AppState state;

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  bool _onlyFavorites = false;
  bool _loading = false;
  Timer? _reloadTimer;

  void _reload() {
    _reloadTimer?.cancel();
    setState(() => _loading = true);
    _reloadTimer = Timer(const Duration(milliseconds: 1100), () {
      setState(() => _loading = false);
    });
  }

  @override
  void dispose() {
    _reloadTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final products = demoProducts
        .where((product) => !_onlyFavorites || widget.state.isFavorite(product))
        .toList();
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 760
            ? 3
            : constraints.maxWidth >= 520
            ? 2
            : 1;
        final cardWidth =
            (constraints.maxWidth - 40 - (columns - 1) * 12) / columns;
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Спорядження',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 8),
            const Text(
              'Додавайте товари в обране свайпом або кнопкою з серцем.',
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                FilterChip(
                  label: const Text('Лише обране'),
                  selected: _onlyFavorites,
                  onSelected: (value) => setState(() => _onlyFavorites = value),
                ),
                ActionChip(
                  avatar: const Icon(Icons.refresh),
                  label: const Text('Оновити'),
                  onPressed: _loading ? null : _reload,
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (products.isEmpty) const Text('В обраному поки порожньо.'),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final product in products)
                  SizedBox(
                    key: ValueKey('tile-${product.id}'),
                    width: cardWidth,
                    child: ProductCard(
                      product: product,
                      isLoading: _loading,
                      isFavorite: widget.state.isFavorite(product),
                      onFavoriteToggle: () =>
                          widget.state.toggleFavorite(product),
                      onAddToCart: () {
                        widget.state.addToCart(product);
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text('${product.name} додано в кошик'),
                            ),
                          );
                      },
                    ),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

Future<void> showCart(BuildContext context, AppState state) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (context) => ListenableBuilder(
      listenable: state,
      builder: (context, _) => ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        children: [
          Text('Кошик', style: Theme.of(context).textTheme.headlineSmall),
          if (state.cart.isEmpty) const Text('Кошик поки порожній.'),
          for (final line in state.cart.entries)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(line.key.name),
              subtitle: Text('${line.key.price} ₴ × ${line.value}'),
              trailing: IconButton(
                tooltip: 'Видалити одиницю',
                onPressed: () => state.removeFromCart(line.key),
                icon: const Icon(Icons.remove_circle_outline),
              ),
            ),
          const Divider(),
          Text('Разом: ${state.cartTotal} ₴'),
        ],
      ),
    ),
  );
}
