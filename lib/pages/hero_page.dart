import 'package:flutter/material.dart';

/// 案例 3：Hero 转场。
///
/// 列表页 6 个色块卡片，点击任意卡片进入详情页，色块通过 Hero 在页面间飞去。
class HeroPage extends StatelessWidget {
  const HeroPage({super.key});

  static const List<Color> _colors = <Color>[
    Colors.deepPurple,
    Colors.indigo,
    Colors.teal,
    Colors.orange,
    Colors.pink,
    Colors.blueGrey,
  ];

  static const List<String> _names = <String>[
    '深紫',
    '靛蓝',
    '青绿',
    '橙色',
    '粉红',
    '蓝灰',
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.15,
      ),
      itemCount: _colors.length,
      itemBuilder: (BuildContext context, int index) {
        final String tag = 'hero-block-$index';
        return InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (BuildContext context) => _HeroDetailPage(
                  tag: tag,
                  color: _colors[index],
                  name: _names[index],
                  index: index,
                ),
              ),
            );
          },
          child: Column(
            children: <Widget>[
              Expanded(
                child: Hero(
                  tag: tag,
                  child: Container(
                    decoration: BoxDecoration(
                      color: _colors[index],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text('色块 ${index + 1} · ${_names[index]}'),
            ],
          ),
        );
      },
    );
  }
}

class _HeroDetailPage extends StatelessWidget {
  const _HeroDetailPage({
    required this.tag,
    required this.color,
    required this.name,
    required this.index,
  });

  final String tag;
  final Color color;
  final String name;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('色块 ${index + 1} · $name')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Hero(
              tag: tag,
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(28),
                ),
                alignment: Alignment.center,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 72,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              '$name 色块的大图',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back),
              label: const Text('返回列表'),
            ),
          ],
        ),
      ),
    );
  }
}
