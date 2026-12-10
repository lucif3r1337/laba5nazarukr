import 'package:material_ui/material_ui.dart';

import '../models/user.dart';
import '../widgets/animated_counter.dart';
import '../widgets/custom_button.dart';
import '../widgets/profile_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.user,
    required this.onOpenCatalog,
  });
  final User user;
  final VoidCallback onOpenCatalog;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _compact = false;
  bool _loading = false;
  bool _slow = false;

  void _pressed(String label) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Натиснуто: $label')));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final types = {
      CustomButtonStyle.primary: 'Основна',
      CustomButtonStyle.secondary: 'Додаткова',
      CustomButtonStyle.danger: 'Небезпечна',
      CustomButtonStyle.outline: 'Контурна',
    };
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: const Color(0xff203e34),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.terrain, color: Color(0xffe5eccc), size: 45),
              const SizedBox(height: 10),
              Text(
                'Стежка',
                style: theme.textTheme.displaySmall?.copyWith(
                  color: const Color(0xfffcf8e9),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Вітрина Flutter-компонентів для каталогу спорядження.',
                style: TextStyle(color: Color(0xffe5eccc)),
              ),
              const SizedBox(height: 16),
              FilledButton.tonal(
                onPressed: widget.onOpenCatalog,
                child: const Text('Перейти до каталогу'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text('Компоненти', style: theme.textTheme.headlineSmall),
        const SizedBox(height: 8),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Компактний профіль'),
          value: _compact,
          onChanged: (value) => setState(() => _compact = value),
        ),
        ProfileWidget(user: widget.user, isCompact: _compact),
        const SizedBox(height: 12),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Стан завантаження кнопок'),
          value: _loading,
          onChanged: (value) => setState(() => _loading = value),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final type in types.entries)
              CustomButton(
                text: type.value,
                style: type.key,
                onPressed: () => _pressed(type.value),
                isLoading: _loading,
              ),
          ],
        ),
        const SizedBox(height: 22),
        Material(
          color: colors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(22),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Анімований лічильник', style: theme.textTheme.titleLarge),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Повільна анімація'),
                  value: _slow,
                  onChanged: (value) => setState(() => _slow = value),
                ),
                AnimatedCounter(
                  initialValue: 2,
                  maxValue: 5,
                  animationDuration: Duration(milliseconds: _slow ? 700 : 290),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
