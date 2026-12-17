import 'package:flutter/material.dart';

import 'screens/catalog_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/registration_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const AssignmentApp());
}

class AssignmentApp extends StatefulWidget {
  const AssignmentApp({super.key});

  @override
  State<AssignmentApp> createState() => _AssignmentAppState();
}

class _AssignmentAppState extends State<AssignmentApp> {
  // Starts by following the operating system theme (ThemeMode.system).
  ThemeMode _themeMode = ThemeMode.system;

  /// Manually switches between Light and Dark themes based on the active brightness.
  void _toggleTheme(bool isCurrentlyDark) {
    setState(() {
      _themeMode = isCurrentlyDark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Assignment 2 - Styling, Input & Forms',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      home: MainNavigationShell(
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

/// Hosts the themed A1 screens (Profile, Catalog) alongside the new Registration form.
class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({
    super.key,
    required this.onToggleTheme,
  });

  final void Function(bool isCurrentlyDark) onToggleTheme;

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final bool isCurrentlyDark =
        Theme.of(context).brightness == Brightness.dark;

    void handleToggle() => widget.onToggleTheme(isCurrentlyDark);

    final List<Widget> screens = <Widget>[
      ProfileScreen(onToggleTheme: handleToggle),
      CatalogScreen(onToggleTheme: handleToggle),
      RegistrationScreen(onToggleTheme: handleToggle),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'Catalog',
          ),
          NavigationDestination(
            icon: Icon(Icons.app_registration_outlined),
            selectedIcon: Icon(Icons.app_registration),
            label: 'Register',
          ),
        ],
      ),
    );
  }
}