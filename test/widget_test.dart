import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:production_ready_project/main.dart';

void main() {
  testWidgets('ShopEaseApp renders without crashing', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: ShopEaseApp()),
    );
    await tester.pump();
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
