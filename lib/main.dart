import 'package:flutter/material.dart';

// SCREENS (FEATURE-BASED)
import 'features/intro/intro_screen.dart';
import 'features/about/about_us_screen.dart';
import 'features/services/services_screen.dart';
import 'features/pages/products_screen.dart';
import 'features/splash/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  Widget _currentScreen = const IntroScreen();

  void _navigate(Widget screen) {
    setState(() {
      _currentScreen = screen;
    });
    Navigator.pop(context); // Close drawer after tap
  }

  Widget _menuTile(String text, {required VoidCallback onTap}) {
    return ListTile(
      title: Text(
        text,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      ),
      onTap: onTap,
      tileColor: Colors.lightGreen[50],
    );
  }

  Widget _submenuTile(String text, VoidCallback onTap) {
    return ListTile(
      title: Text(text, style: const TextStyle(fontSize: 13)),
      onTap: onTap,
      contentPadding: const EdgeInsets.only(left: 32),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mwaki Pharmacy'),
        backgroundColor: const Color(0xFF0A7C66),
      ),
      drawer: Drawer(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              color: const Color(0xFF0A7C66),
              child: Column(
                children: [
                  const Text(
                    'MENU',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: 30,
                    height: 3,
                    color: Colors.white,
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _menuTile(
                    'Home',
                    onTap: () => _navigate(const IntroScreen()),
                  ),

                  ExpansionTile(
                    title: const Text('About Us',
                        style: TextStyle(fontSize: 14)),
                    backgroundColor: Colors.lightGreen[100],
                    collapsedBackgroundColor: Colors.lightGreen[100],
                    children: [
                      _submenuTile(
                        'Our Background',
                        () => _navigate(const AboutUsScreen(section: 'background')),
                      ),
                      _submenuTile(
                        'Our Mission',
                        () => _navigate(const AboutUsScreen(section: 'mission')),
                      ),
                      _submenuTile(
                        'Our Vision',
                        () => _navigate(const AboutUsScreen(section: 'vision')),
                      ),
                      _submenuTile(
                        'Organization Structure',
                        () => _navigate(const AboutUsScreen(section: 'structure')),
                      ),
                      _submenuTile(
                        'Branches',
                        () => _navigate(const AboutUsScreen(section: 'branches')),
                      ),
                      _submenuTile(
                        'Suppliers',
                        () => _navigate(const AboutUsScreen(section: 'suppliers')),
                      ),
                    ],
                  ),

                  _menuTile(
                    'Services',
                    onTap: () => _navigate(const ServicesScreen()),
                  ),

                  _menuTile(
                    'Products',
                    onTap: () => _navigate(const ProductsScreen()),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: _currentScreen,
    );
  }
}