import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'search_screen.dart';
import 'favorites_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;
  int _refresh = 0;

  void _refreshPages() => setState(() => _refresh++);

  String get _title => const [
    'CompraCerca', 'Buscar productos', 'Mis favoritos', 'Mi perfil'
  ][_index];

  Widget _selectedPage() {
    switch (_index) {
      case 1:
        return SearchScreen(
          key: ValueKey('search$_refresh'),
          onSaved: _refreshPages,
        );
      case 2:
        return FavoritesScreen(key: ValueKey('favorites$_refresh'));
      case 3:
        return ProfileScreen(key: ValueKey('profile$_refresh'));
      default:
        return HomeScreen(
          key: ValueKey('home$_refresh'),
          onChanged: _refreshPages,
        );
    }
  }

  NavigationBar _bottomNavigation() => NavigationBar(
    selectedIndex: _index,
    onDestinationSelected: (value) => setState(() => _index = value),
    destinations: const [
      NavigationDestination(
        icon: Icon(Icons.home_outlined),
        selectedIcon: Icon(Icons.home),
        label: 'Inicio',
      ),
      NavigationDestination(icon: Icon(Icons.search), label: 'Buscar'),
      NavigationDestination(
        icon: Icon(Icons.favorite_border),
        selectedIcon: Icon(Icons.favorite),
        label: 'Favoritos',
      ),
      NavigationDestination(
        icon: Icon(Icons.person_outline),
        selectedIcon: Icon(Icons.person),
        label: 'Perfil',
      ),
    ],
  );

  NavigationRail _sideNavigation() => NavigationRail(
    selectedIndex: _index,
    onDestinationSelected: (value) => setState(() => _index = value),
    labelType: NavigationRailLabelType.all,
    destinations: const [
      NavigationRailDestination(
        icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home),
        label: Text('Inicio'),
      ),
      NavigationRailDestination(
        icon: Icon(Icons.search), label: Text('Buscar'),
      ),
      NavigationRailDestination(
        icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite),
        label: Text('Favoritos'),
      ),
      NavigationRailDestination(
        icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person),
        label: Text('Perfil'),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_title, style: const TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: LayoutBuilder(builder: (context, constraints) {
        if (constraints.maxWidth >= 720) {
          return Row(children: [
            _sideNavigation(),
            const VerticalDivider(width: 1),
            Expanded(child: _selectedPage()),
          ]);
        }
        return _selectedPage();
      }),
      bottomNavigationBar:
          MediaQuery.sizeOf(context).width < 720 ? _bottomNavigation() : null,
    );
  }
}
