import 'package:flutter/material.dart';

/// NavigationProvider - Clean way to control navigation from anywhere
class NavigationProvider extends ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void setTab(int index) {
    if (_currentIndex != index) {
      _currentIndex = index;
      notifyListeners();
    }
  }

  void goToHome() => setTab(0);
  void goToSimulador() => setTab(1);
  void goToPortfolio() => setTab(2);
  void goToAcademia() => setTab(3);
  void goToRecursos() => setTab(4);
  void goToContact() => setTab(5);
}

/// NavigationController - Static accessor for NavigationProvider
class NavigationController {
  static GlobalKey<NavigatorState>? _navigatorKey;
  static NavigationProvider? _provider;

  static void init(GlobalKey<NavigatorState> key, NavigationProvider provider) {
    _navigatorKey = key;
    _provider = provider;
  }

  static void navigateToTab(int index) {
    _provider?.setTab(index);
  }
}
