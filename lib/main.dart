import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'providers/academia/academia_provider.dart';
import 'providers/portfolio_provider.dart';
import 'providers/navigation_provider.dart';
import 'providers/recursos_provider.dart';
import 'screens/home_screen.dart';
import 'screens/simulador_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/academia/academia_screen.dart';
import 'screens/contact_screen.dart';
import 'screens/recursos_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const VertixApp());
}

class VertixApp extends StatelessWidget {
  const VertixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AcademiaProvider()),
        ChangeNotifierProvider(create: (_) => PortfolioProvider()),
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => RecursosProvider()),
      ],
      child: MaterialApp(
        title: 'VERTIX',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const MainNavigation(),
      ),
    );
  }
}

class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final currentIndex = context.watch<NavigationProvider>().currentIndex;

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: const [
          HomeScreen(),
          SimuladorScreen(),
          DashboardScreen(),
          AcademiaScreen(),
          RecursosScreen(),
          ContactScreen(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home,
                  label: 'Inicio',
                  isActive: currentIndex == 0,
                  onTap: () => context.read<NavigationProvider>().setTab(0),
                ),
                _NavItem(
                  icon: Icons.show_chart_rounded,
                  activeIcon: Icons.trending_up_rounded,
                  label: 'Simulador',
                  isActive: currentIndex == 1,
                  onTap: () => context.read<NavigationProvider>().setTab(1),
                ),
                _NavItem(
                  icon: Icons.dashboard_outlined,
                  activeIcon: Icons.dashboard,
                  label: 'Portfolio',
                  isActive: currentIndex == 2,
                  onTap: () => context.read<NavigationProvider>().setTab(2),
                ),
                _NavItem(
                  icon: Icons.school_outlined,
                  activeIcon: Icons.school,
                  label: 'Academia',
                  isActive: currentIndex == 3,
                  onTap: () => context.read<NavigationProvider>().setTab(3),
                ),
                _NavItem(
                  icon: Icons.download_outlined,
                  activeIcon: Icons.download,
                  label: 'Recursos',
                  isActive: currentIndex == 4,
                  onTap: () => context.read<NavigationProvider>().setTab(4),
                ),
                _NavItem(
                  icon: Icons.mail_outline,
                  activeIcon: Icons.mail,
                  label: 'Contacto',
                  isActive: currentIndex == 5,
                  onTap: () => context.read<NavigationProvider>().setTab(5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? AppTheme.primary.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isActive ? activeIcon : icon,
              color: isActive ? AppTheme.primary : AppTheme.textSecondary,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                color: isActive ? AppTheme.primary : AppTheme.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
