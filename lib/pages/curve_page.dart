import 'package:flutter/material.dart';

/// 案例 5：曲线对比。
///
/// 同一条 1 秒动画分别用 linear / easeInOut / elasticOut / bounceOut 四条曲线并排跑，
/// 点击「全部播放」时四个 controller 同时 forward。
class CurvePage extends StatefulWidget {
  const CurvePage({super.key});

  @override
  State<CurvePage> createState() => _CurvePageState();
}

class _CurveSpec {
  const _CurveSpec(this.label, this.curve, this.color);

  final String label;
  final Curve curve;
  final Color color;
}

class _CurvePageState extends State<CurvePage> with TickerProviderStateMixin {
  static const Duration _duration = Duration(seconds: 1);

  static const List<_CurveSpec> _specs = <_CurveSpec>[
    _CurveSpec('Curves.linear', Curves.linear, Colors.deepPurple),
    _CurveSpec('Curves.easeInOut', Curves.easeInOut, Colors.teal),
    _CurveSpec('Curves.elasticOut', Curves.elasticOut, Colors.orange),
    _CurveSpec('Curves.bounceOut', Curves.bounceOut, Colors.pink),
  ];

  final List<AnimationController> _controllers = <AnimationController>[];
  final List<CurvedAnimation> _curvedAnimations = <CurvedAnimation>[];

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < _specs.length; i++) {
      final AnimationController controller = AnimationController(
        vsync: this,
        duration: _duration,
      );
      _controllers.add(controller);
      _curvedAnimations.add(
        CurvedAnimation(parent: controller, curve: _specs[i].curve),
      );
    }
  }

  @override
  void dispose() {
    for (final CurvedAnimation curved in _curvedAnimations) {
      curved.dispose();
    }
    for (final AnimationController controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _playAll() {
    for (final AnimationController controller in _controllers) {
      controller.forward(from: 0);
    }
  }

  void _resetAll() {
    for (final AnimationController controller in _controllers) {
      controller.reset();
    }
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
              '同一条 1 秒动画，四种曲线同时起跑',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 24),
            for (int i = 0; i < _specs.length; i++) ...<Widget>[
              _CurveRow(
                spec: _specs[i],
                animation: _curvedAnimations[i],
              ),
              const SizedBox(height: 20),
            ],
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              alignment: WrapAlignment.center,
              children: <Widget>[
                FilledButton.icon(
                  onPressed: _playAll,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('全部播放'),
                ),
                OutlinedButton.icon(
                  onPressed: _resetAll,
                  icon: const Icon(Icons.restart_alt),
                  label: const Text('重置'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              '提示：elasticOut / bounceOut 会产生回弹与过冲，'
              '所以粉色、橙色方块会冲出终点再收回。',
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

class _CurveRow extends StatelessWidget {
  const _CurveRow({required this.spec, required this.animation});

  final _CurveSpec spec;
  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(spec.label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Container(
            height: 48,
            width: double.infinity,
            color: spec.color.withValues(alpha: 0.1),
            child: AnimatedBuilder(
              animation: animation,
              builder: (BuildContext context, Widget? child) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Transform.translate(
                      offset: Offset(220 * animation.value, 0),
                      child: child,
                    ),
                  ),
                );
              },
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: spec.color,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
