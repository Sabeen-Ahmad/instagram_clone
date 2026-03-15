import 'package:flutter/material.dart';
import 'package:instagram/screens/placeholder_screen.dart';
import 'home_screen.dart';

import '../widgets/common/instagram_bottom_nav.dart';

/// RootShell manages the bottom navigation tab switching.
/// HomeScreen is always kept alive via IndexedStack so the scroll
/// position and provider state are never lost when switching tabs.
class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _currentIndex = 0;

  static const List<Widget> _screens = [
    HomeScreen(),
    SearchScreen(),
    AddPostScreen(),
    ReelsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack keeps all tabs mounted but only renders the active one.
      // This preserves HomeScreen scroll position when switching tabs.
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: InstagramBottomNav(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}
