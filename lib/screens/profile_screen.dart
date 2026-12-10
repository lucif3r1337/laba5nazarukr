import 'package:material_ui/material_ui.dart';

import '../utils/app_state.dart';
import '../widgets/custom_button.dart';
import '../widgets/profile_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.state});
  final AppState state;

  void _edit(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => _EditProfile(state: state),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Профіль', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 8),
          const Text('Переглядайте та змінюйте контактні дані.'),
          const SizedBox(height: 20),
          ProfileWidget(
            user: state.currentUser,
            isCompact: constraints.maxWidth < 520,
            onEditPressed: () => _edit(context),
          ),
        ],
      ),
    );
  }
}

class _EditProfile extends StatefulWidget {
  const _EditProfile({required this.state});
  final AppState state;

  @override
  State<_EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<_EditProfile> {
  late final TextEditingController _name;
  late final TextEditingController _email;
  String? _error;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.state.currentUser.name);
    _email = TextEditingController(text: widget.state.currentUser.email);
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  void _save() {
    final error = widget.state.saveUser(_name.text, _email.text);
    if (error == null) {
      Navigator.of(context).pop();
    } else {
      setState(() => _error = error);
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Редагувати профіль'),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            decoration: const InputDecoration(labelText: 'Ім’я'),
          ),
          TextField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          if (_error case final message?)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                message,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Скасувати'),
      ),
      CustomButton(text: 'Зберегти', onPressed: _save),
    ],
  );
}
