import 'package:flutter/material.dart';

/// 案例 4：AnimatedSwitcher 切换内容 + AnimatedOpacity 淡入淡出。
class SwitcherPage extends StatefulWidget {
  const SwitcherPage({super.key});

  @override
  State<SwitcherPage> createState() => _SwitcherPageState();
}

class _SwitcherPageState extends State<SwitcherPage> {
  static const Duration _duration = Duration(milliseconds: 400);

  static const List<IconData> _icons = <IconData>[
    Icons.lightbulb_outline,
    Icons.favorite_border,
    Icons.star_border,
    Icons.bolt_outlined,
  ];

  int _step = 0;
  bool _visible = true;

  void _next() {
    setState(() => _step++);
  }

  void _toggleOpacity() {
    setState(() => _visible = !_visible);
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final int number = _step % 10;
    final IconData icon = _icons[_step % _icons.length];

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text('AnimatedSwitcher', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            Container(
              width: 200,
              height: 160,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.center,
              child: AnimatedSwitcher(
                duration: _duration,
                switchInCurve: Curves.easeOutBack,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return ScaleTransition(
                    scale: animation,
                    child: FadeTransition(opacity: animation, child: child),
                  );
                },
                // key 变化才会触发 AnimatedSwitcher 的切换动画
                child: Column(
                  key: ValueKey<int>(_step),
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(icon, size: 56, color: scheme.onPrimaryContainer),
                    const SizedBox(height: 8),
                    Text(
                      '$number',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: scheme.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _next,
              icon: const Icon(Icons.swap_horiz),
              label: const Text('切换内容（数字 / 图标）'),
            ),
            const SizedBox(height: 40),
            const Divider(),
            const SizedBox(height: 24),
            Text('AnimatedOpacity', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            AnimatedOpacity(
              opacity: _visible ? 1 : 0,
              duration: _duration,
              curve: Curves.easeInOut,
              child: Container(
                width: 200,
                height: 120,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: <Color>[scheme.secondary, scheme.tertiary],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: Text(
                  _visible ? '我看得见' : '我藏起来了',
                  style: TextStyle(
                    color: scheme.onSecondary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _toggleOpacity,
              icon: Icon(_visible ? Icons.visibility_off : Icons.visibility),
              label: Text(_visible ? '淡出' : '淡入'),
            ),
          ],
        ),
      ),
    );
  }
}
