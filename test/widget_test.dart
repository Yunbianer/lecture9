import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lecture9/main.dart';

void main() {
  testWidgets('骨架页显示标题与五个导航项', (WidgetTester tester) async {
    await tester.pumpWidget(const Lecture9App());

    expect(find.text('AnimatedContainer 隐式动画'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(5));
    expect(find.text('控制器'), findsOneWidget);
  });
}
