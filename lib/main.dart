import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';
import 'screens/products_screen.dart';
import 'screens/profile_screen.dart';
import 'utils/app_state.dart';
import 'utils/themes.dart';

void main() => runApp(const AtelierApp());

class AtelierApp extends StatefulWidget {
  const AtelierApp({super.key});

  @override
  State<AtelierApp> createState() => _AtelierAppState();
}

class _AtelierAppState extends State<AtelierApp> {
  final _state = AppState();
  int _tab = 0;

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  void _select(int index) => setState(() => _tab = index);

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Стежка',
    debugShowCheckedModeBanner: false,
    theme: atelierTheme(),
    home: ListenableBuilder(
      listenable: _state,
      builder: (context, _) => Scaffold(
        appBar: AppBar(
          title: const Text('СТЕЖКА'),
          actions: [
            IconButton(
              tooltip: 'Відкрити кошик',
              onPressed: () => showCart(context, _state),
              icon: Badge(
                isLabelVisible: _state.cartItemsCount > 0,
                label: Text('${_state.cartItemsCount}'),
                child: const Icon(Icons.shopping_bag_outlined),
              ),
            ),
            const SizedBox(width: 12),
          ],
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1050),
            child: IndexedStack(
              index: _tab,
              children: [
                HomeScreen(
                  user: _state.currentUser,
                  onOpenCatalog: () => _select(1),
                ),
                ProductsScreen(state: _state),
                ProfileScreen(state: _state),
              ],
            ),
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: _select,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.widgets_outlined),
              label: 'Вітрина',
            ),
            NavigationDestination(
              icon: Icon(Icons.grid_view),
              label: 'Каталог',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              label: 'Профіль',
            ),
          ],
        ),
      ),
    ),
  );
}
