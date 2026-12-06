import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/theme_provider.dart';

/// Compact theme switch shared by the login and account creation screens.
class AuthThemeToggle extends ConsumerWidget {
  const AuthThemeToggle({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foreground = Theme.of(context).colorScheme.onSurface;
    final nextMode = isDark ? ThemeMode.light : ThemeMode.dark;

    return Tooltip(
      message: isDark ? 'Switch to light mode' : 'Switch to dark mode',
      child: OutlinedButton.icon(
        onPressed: () => ref.read(themeModeProvider.notifier).setThemeMode(nextMode),
        icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined, size: 18),
        label: compact ? const SizedBox.shrink() : Text(isDark ? 'Light' : 'Dark'),
        style: OutlinedButton.styleFrom(
          foregroundColor: foreground,
          side: BorderSide(color: foreground.withValues(alpha: 0.18)),
          padding: EdgeInsets.symmetric(horizontal: compact ? 10 : 14, vertical: 10),
          minimumSize: Size(compact ? 40 : 0, 40),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
