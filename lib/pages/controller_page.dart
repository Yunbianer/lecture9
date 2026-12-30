import 'package:flutter/material.dart';

/// 案例 2：AnimationController + Tween + CurvedAnimation。
///
/// 用同一个 AnimationController 驱动一个「旋转 + 缩放」的卡片，
/// 底部提供 播放 / 暂停 / 重置 三个按钮，并实时显示 controller.value 进度。
class ControllerPage extends StatefulWidget {
  const ControllerPage({super.key});

  @override
  State<ControllerPage> createState() => _ControllerPageState();
}

class _ControllerPageState extends State<ControllerPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _curvedAnimation;
  late final Animation<double> _rotation;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    // CurvedAnimation：把线性进度映射成缓动进度。
    _curvedAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    // Tween：把 0 → 1 的进度映射成具体的角度和倍率。
    _rotation = Tween<double>(begin: 0, end: 1).animate(_curvedAnimation);
    _scale = Tween<double>(begin: 0.6, end: 1.15).animate(_curvedAnimation);
  }

  @override
  void dispose() {
    _curvedAnimation.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _play() {
    if (_controller.isCompleted) {
      _controller.forward(from: 0);
    } else {
      _controller.forward();
    }
  }

  void _pause() {
    _controller.stop();
  }

  void _reset() {
    _controller.reset();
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
            SizedBox(
              height: 260,
              child: Center(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (BuildContext context, Widget? child) {
                    return Transform.rotate(
                      angle: _rotation.value * 2 * 3.1415926,
                      child: Transform.scale(
                        scale: _scale.value,
                        child: child,
                      ),
                    );
                  },
                  child: Container(
                    width: 150,
                    height: 190,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: <Color>[scheme.primary, scheme.tertiary],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                          color: scheme.primary.withValues(alpha: 0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Icon(Icons.auto_awesome, size: 48, color: scheme.onPrimary),
                        const SizedBox(height: 8),
                        Text(
                          'Flutter 动画',
                          style: TextStyle(
                            color: scheme.onPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // 实时显示 controller.value（线性进度 0 → 1）
            AnimatedBuilder(
              animation: _controller,
              builder: (BuildContext context, Widget? child) {
                return Column(
                  children: <Widget>[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: _controller.value,
                        minHeight: 10,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'controller.value = ${_controller.value.toStringAsFixed(3)}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              alignment: WrapAlignment.center,
              children: <Widget>[
                FilledButton.icon(
                  onPressed: _play,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('播放'),
                ),
                FilledButton.tonalIcon(
                  onPressed: _pause,
                  icon: const Icon(Icons.pause),
                  label: const Text('暂停'),
                ),
                OutlinedButton.icon(
                  onPressed: _reset,
                  icon: const Icon(Icons.restart_alt),
                  label: const Text('重置'),
                ),
              ],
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
                    const Text('AnimationController 负责时长与进度，'
                        'Tween 负责把进度映射成任意数值区间，'
                        'CurvedAnimation 负责给进度加上曲线（这里用 easeInOut）。'
                        '三者串联后由 AnimatedBuilder 驱动 UI 重绘。'),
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
