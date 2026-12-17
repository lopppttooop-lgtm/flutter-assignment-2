import 'package:flutter/material.dart';

import '../widgets/theme_toggle_button.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.onToggleTheme,
  });

  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Developer Profile'),
        actions: <Widget>[
          ThemeToggleButton(onToggleTheme: onToggleTheme),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            // ConstrainedBox keeps the card clean and centered on wide screens.
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520.0),
              child: Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 12.0,
                ),
                elevation: 2.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.0),
                  side: BorderSide(
                    color: colorScheme.outlineVariant,
                    width: 1.5,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      // Layered circular avatar with a themed verified badge using Stack & Positioned.
                      Stack(
                        clipBehavior: Clip.none,
                        children: <Widget>[
                          Container(
                            width: 114.0,
                            height: 114.0,
                            padding: const EdgeInsets.all(3.0),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: colorScheme.primary,
                                width: 2.5,
                              ),
                            ),
                            child: ClipOval(
                              child: Image.network(
                                'https://avatars.githubusercontent.com/u/583231?v=4',
                                width: 108.0,
                                height: 108.0,
                                fit: BoxFit.cover,
                                loadingBuilder: (
                                  BuildContext context,
                                  Widget child,
                                  ImageChunkEvent? loadingProgress,
                                ) {
                                  if (loadingProgress == null) {
                                    return child;
                                  }
                                  return Container(
                                    color: colorScheme.primaryContainer,
                                    alignment: Alignment.center,
                                    child: const CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                    ),
                                  );
                                },
                                errorBuilder: (
                                  BuildContext context,
                                  Object error,
                                  StackTrace? stackTrace,
                                ) {
                                  // Fallback icon ensures the avatar never breaks offline.
                                  return Container(
                                    color: colorScheme.primaryContainer,
                                    alignment: Alignment.center,
                                    child: Icon(
                                      Icons.person,
                                      size: 56.0,
                                      color: colorScheme.onPrimaryContainer,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 2.0,
                            right: 2.0,
                            child: Container(
                              width: 32.0,
                              height: 32.0,
                              decoration: BoxDecoration(
                                color: colorScheme.tertiary,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: colorScheme.surfaceContainerLow,
                                  width: 3.0,
                                ),
                              ),
                              child: Icon(
                                Icons.verified,
                                color: colorScheme.onTertiary,
                                size: 16.0,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16.0),
                      Text(
                        'Saeed Al-Sleam',
                        textAlign: TextAlign.center,
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4.0),
                      Text(
                        'Computer Science Student • Flutter & AI Developer',
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      Divider(
                        height: 32.0,
                        thickness: 1.0,
                        color: colorScheme.outlineVariant,
                      ),
                      _buildContactRow(
                        context: context,
                        icon: Icons.email_outlined,
                        label: 'saeed.alsleam@university.edu.sa',
                      ),
                      const SizedBox(height: 12.0),
                      _buildContactRow(
                        context: context,
                        icon: Icons.phone_outlined,
                        label: '+966 50 123 4567',
                      ),
                      const SizedBox(height: 12.0),
                      _buildContactRow(
                        context: context,
                        icon: Icons.location_on_outlined,
                        label: 'Najran, Saudi Arabia',
                      ),
                      const SizedBox(height: 12.0),
                      _buildContactRow(
                        context: context,
                        icon: Icons.code_rounded,
                        label: 'github.com/saeed-cs-dev',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContactRow({
    required BuildContext context,
    required IconData icon,
    required String label,
  }) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        children: <Widget>[
          Icon(icon, color: colorScheme.primary, size: 22.0),
          const SizedBox(width: 12.0),
          // Expanded ensures the Text widget fits remaining row width cleanly
          // without causing horizontal overflow on narrow screens.
          Expanded(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}