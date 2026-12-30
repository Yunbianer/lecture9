import 'package:flutter/material.dart';

/// 案例 1：AnimatedContainer 隐式动画。
///
/// 点击方块即可在「小方块」与「大圆角矩形」两种状态之间切换，
/// 宽高、圆角、颜色、阴影都由 AnimatedContainer 自动补间。
class AnimatedContainerPage extends StatefulWidget {
  const AnimatedContainerPage({super.key});

  @override
  State<AnimatedContainerPage> createState() => _AnimatedContainerPageState();
}

class _AnimatedContainerPageState extends State<AnimatedContainerPage> {
  static const Duration _duration = Duration(milliseconds: 300);

  bool _isExpanded = false;

  void _toggle() {
    setState(() => _isExpanded = !_isExpanded);
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              '点击方块，观察隐式动画的过渡效果',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              '当前时长：${_duration.inMilliseconds} ms',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 40),
            GestureDetector(
              onTap: _toggle,
              child: AnimatedContainer(
                duration: _duration,
                curve: Curves.easeInOut,
                width: _isExpanded ? 260 : 120,
                height: _isExpanded ? 170 : 120,
                decoration: BoxDecoration(
                  color: _isExpanded ? scheme.secondary : scheme.primary,
                  borderRadius: BorderRadius.circular(_isExpanded ? 56 : 12),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: (_isExpanded ? scheme.secondary : scheme.primary)
                          .withValues(alpha: 0.35),
                      blurRadius: _isExpanded ? 28 : 8,
                      spreadRadius: _isExpanded ? 6 : 1,
                      offset: Offset(0, _isExpanded ? 14 : 4),
                    ),
                  ],
                ),
                child: Center(
                  child: AnimatedDefaultTextStyle(
                    duration: _duration,
                    style: TextStyle(
                      color: scheme.onPrimary,
                      fontSize: _isExpanded ? 22 : 16,
                      fontWeight: FontWeight.bold,
                    ),
                    child: Text(_isExpanded ? '大圆角矩形' : '小方块'),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            FilledButton.icon(
              onPressed: _toggle,
              icon: const Icon(Icons.autorenew),
              label: Text(_isExpanded ? '切换回小方块' : '切换到大圆角矩形'),
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text('知识点', style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 8),
                    const Text('AnimatedContainer 会在属性变化时，'
                        '依据 duration 与 curve 自动对宽高、圆角、颜色、阴影做补间动画，'
                        '无需手动管理 AnimationController。'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
