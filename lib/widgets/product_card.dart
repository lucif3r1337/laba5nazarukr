import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import 'animated_counter.dart';

class ProductCard extends StatefulWidget {
  const ProductCard({
    super.key,
    required this.product,
    this.isFavorite = false,
    this.isLoading = false,
    this.onFavoriteToggle,
    this.onAddToCart,
  });

  final Product product;
  final bool isFavorite;
  final bool isLoading;
  final VoidCallback? onFavoriteToggle;
  final VoidCallback? onAddToCart;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {
    if (widget.isLoading) return const _ProductSkeleton();
    final product = widget.product;
    final theme = Theme.of(context);
    final card = Card(
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              Semantics(
                button: true,
                label: 'Збільшити зображення ${product.name}',
                child: InkWell(
                  onTap: () => _zoom(context, product),
                  child: ProductArt(kind: product.kind),
                ),
              ),
              Positioned(
                top: 6,
                right: 6,
                child: IconButton.filledTonal(
                  tooltip: widget.isFavorite
                      ? 'Прибрати з обраного'
                      : 'Додати в обране',
                  onPressed: widget.onFavoriteToggle,
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      widget.isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      key: ValueKey(widget.isFavorite),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.category, style: theme.textTheme.labelMedium),
                Text(
                  product.name,
                  style: theme.textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${product.price} ₴',
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    PressBounce(
                      child: IconButton(
                        tooltip: 'Додати в кошик',
                        onPressed: widget.onAddToCart,
                        icon: const Icon(Icons.add_shopping_cart_outlined),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
    if (widget.onFavoriteToggle == null) return card;
    return Dismissible(
      key: ValueKey(product.id),
      direction: DismissDirection.horizontal,
      background: ColoredBox(
        color: theme.colorScheme.primaryContainer,
        child: const Center(child: Icon(Icons.favorite_outline)),
      ),
      confirmDismiss: (_) async {
        widget.onFavoriteToggle?.call();
        return false;
      },
      child: card,
    );
  }

  Future<void> _zoom(BuildContext context, Product product) {
    return showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              InteractiveViewer(
                maxScale: 4,
                child: ProductArt(kind: product.kind),
              ),
              ListTile(
                title: Text(product.name),
                trailing: IconButton(
                  tooltip: 'Закрити',
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductArt extends StatelessWidget {
  const ProductArt({super.key, required this.kind});
  final ProductKind kind;

  @override
  Widget build(BuildContext context) {
    final (background, color, icon) = switch (kind) {
      ProductKind.bag => (
        const Color(0xffe1e8c8),
        const Color(0xff315745),
        Icons.backpack_outlined,
      ),
      ProductKind.bottle => (
        const Color(0xfff2d9c8),
        const Color(0xff944f38),
        Icons.water_drop_outlined,
      ),
      ProductKind.light => (
        const Color(0xfff4e6b5),
        const Color(0xff785d18),
        Icons.flashlight_on_outlined,
      ),
      ProductKind.notebook => (
        const Color(0xffdae6e5),
        const Color(0xff31605d),
        Icons.menu_book_outlined,
      ),
    };
    return AspectRatio(
      aspectRatio: 1.48,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [Colors.white, background],
            radius: 1.15,
            center: const Alignment(-.38, -.6),
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) => Center(
            child: Container(
              width: constraints.biggest.shortestSide * .65,
              height: constraints.biggest.shortestSide * .65,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withValues(alpha: .08),
              ),
              child: Icon(
                icon,
                color: color,
                size: constraints.biggest.shortestSide * .40,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProductSkeleton extends StatefulWidget {
  const _ProductSkeleton();
  @override
  State<_ProductSkeleton> createState() => _ProductSkeletonState();
}

class _ProductSkeletonState extends State<_ProductSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shimmer;

  @override
  void initState() {
    super.initState();
    _shimmer = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _shimmer.stop();
    } else if (!_shimmer.isAnimating) {
      _shimmer.repeat();
    }
  }

  @override
  void dispose() {
    _shimmer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      label: 'Завантаження товару',
      child: AnimatedBuilder(
        animation: _shimmer,
        builder: (context, _) => DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [
                colors.surfaceContainerHighest,
                colors.surface,
                colors.surfaceContainerHighest,
              ],
              begin: Alignment(-2 + 4 * _shimmer.value, -1),
              end: Alignment(4 * _shimmer.value, 1),
            ),
          ),
          child: const SizedBox(height: 220),
        ),
      ),
    );
  }
}
