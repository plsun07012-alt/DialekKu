import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/app_state.dart';
import 'screens/welcome_screen.dart';
import 'screens/origin_selection_screen.dart';
import 'screens/dialect_selection_new_screen.dart';
import 'screens/category_selection_screen.dart';
import 'screens/pronunciation_lesson_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const DialekKuApp(),
    ),
  );
}

class DialekKuApp extends StatelessWidget {
  const DialekKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DialekKu',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const WelcomeScreen(),
      routes: {
        '/welcome': (context) => const WelcomeScreen(),
        '/origin_selection': (context) => const OriginSelectionScreen(),
        '/home': (context) => const MainNavigator(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/dialect_selection') {
          final originId = settings.arguments as String;
          return MaterialPageRoute(
            builder: (context) =>
                DialectSelectionNewScreen(originId: originId),
          );
        } else if (settings.name == '/category_selection') {
          final dialectId = settings.arguments as String;
          return MaterialPageRoute(
            builder: (context) =>
                CategorySelectionScreen(dialectId: dialectId),
          );
        } else if (settings.name == '/pronunciation_lesson') {
          final args = settings.arguments as Map<String, String>;
          return MaterialPageRoute(
            builder: (context) => PronunciationLessonScreen(
              dialectId: args['dialectId']!,
              categoryId: args['categoryId']!,
            ),
          );
        }
        return null;
      },
    );
  }
}

class MainNavigator extends StatefulWidget {
  const MainNavigator({super.key});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF58CC02),
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() => _selectedIndex = index);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
