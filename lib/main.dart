import 'package:flutter/material.dart';

import 'pages/animated_container_page.dart';
import 'pages/controller_page.dart';
import 'pages/curve_page.dart';
import 'pages/hero_page.dart';
import 'pages/switcher_page.dart';

void main() {
  runApp(const Lecture9App());
}

class Lecture9App extends StatelessWidget {
  const Lecture9App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '动画案例集',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const HomeSkeleton(title: '动画案例集'),
    );
  }
}

/// 带底部 NavigationBar 的骨架页，五个动画案例各占一个 tab。
class HomeSkeleton extends StatefulWidget {
  const HomeSkeleton({super.key, required this.title});

  final String title;

  @override
  State<HomeSkeleton> createState() => _HomeSkeletonState();
}

class _HomeSkeletonState extends State<HomeSkeleton> {
  int _currentIndex =
      (int.tryParse(Uri.base.queryParameters['tab'] ?? '') ?? 0).clamp(0, 4);

  static const List<String> _titles = <String>[
    'AnimatedContainer 隐式动画',
    'AnimationController + Tween',
    'Hero 转场',
    'AnimatedSwitcher / AnimatedOpacity',
    '曲线对比',
  ];

  static const List<Widget> _pages = <Widget>[
    AnimatedContainerPage(),
    ControllerPage(),
    HeroPage(),
    SwitcherPage(),
    CurvePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        centerTitle: true,
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (int index) {
          setState(() => _currentIndex = index);
        },
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.animation),
            label: '隐式动画',
          ),
          NavigationDestination(
            icon: Icon(Icons.play_circle_outline),
            label: '控制器',
          ),
          NavigationDestination(
            icon: Icon(Icons.open_in_full),
            label: 'Hero',
          ),
          NavigationDestination(
            icon: Icon(Icons.swap_horiz),
            label: '切换',
          ),
          NavigationDestination(
            icon: Icon(Icons.show_chart),
            label: '曲线',
          ),
        ],
      ),
    );
  }
}
