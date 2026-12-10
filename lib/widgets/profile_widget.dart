import 'package:material_ui/material_ui.dart';

import '../models/user.dart';
import 'custom_button.dart';

/// Supply a User and select the compact layout when space is limited.
class ProfileWidget extends StatelessWidget {
  const ProfileWidget({
    super.key,
    required this.user,
    this.onEditPressed,
    this.isCompact = false,
  });

  final User user;
  final VoidCallback? onEditPressed;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final avatar = CircleAvatar(
      radius: isCompact ? 24 : 42,
      backgroundColor: theme.colorScheme.primaryContainer,
      foregroundColor: theme.colorScheme.onPrimaryContainer,
      child: Text(
        user.initials,
        style: isCompact
            ? theme.textTheme.titleMedium
            : theme.textTheme.headlineSmall,
      ),
    );
    final details = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: isCompact
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Text(
          user.name,
          style: theme.textTheme.titleLarge,
          textAlign: isCompact ? TextAlign.start : TextAlign.center,
        ),
        Text(
          user.email,
          style: theme.textTheme.bodyMedium,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsets.all(isCompact ? 14 : 24),
        child: isCompact
            ? Row(
                children: [
                  avatar,
                  const SizedBox(width: 12),
                  Expanded(child: details),
                  if (onEditPressed != null)
                    IconButton(
                      tooltip: 'Редагувати профіль',
                      onPressed: onEditPressed,
                      icon: const Icon(Icons.edit_outlined),
                    ),
                ],
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  avatar,
                  const SizedBox(height: 12),
                  details,
                  if (onEditPressed != null) ...[
                    const SizedBox(height: 16),
                    CustomButton(
                      text: 'Редагувати профіль',
                      style: CustomButtonStyle.outline,
                      onPressed: onEditPressed,
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
