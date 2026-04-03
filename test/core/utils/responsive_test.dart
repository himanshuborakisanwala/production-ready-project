import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:production_ready_project/core/utils/responsive.dart';

void main() {
  group('ScreenSize', () {
    test('compact for width < 600', () {
      expect(ScreenSizeExtension.fromWidth(320), ScreenSize.compact);
      expect(ScreenSizeExtension.fromWidth(375), ScreenSize.compact);
      expect(ScreenSizeExtension.fromWidth(599), ScreenSize.compact);
    });

    test('medium for width >= 600 and < 840', () {
      expect(ScreenSizeExtension.fromWidth(600), ScreenSize.medium);
      expect(ScreenSizeExtension.fromWidth(768), ScreenSize.medium);
      expect(ScreenSizeExtension.fromWidth(839), ScreenSize.medium);
    });

    test('expanded for width >= 840', () {
      expect(ScreenSizeExtension.fromWidth(840), ScreenSize.expanded);
      expect(ScreenSizeExtension.fromWidth(1024), ScreenSize.expanded);
      expect(ScreenSizeExtension.fromWidth(1920), ScreenSize.expanded);
    });
  });

  group('Responsive', () {
    Widget buildTestApp({required double width, required Widget child}) {
      return MediaQuery(
        data: MediaQueryData(size: Size(width, 800)),
        child: MaterialApp(home: child),
      );
    }

    testWidgets('returns compact values for small screens', (tester) async {
      late Responsive responsive;
      await tester.pumpWidget(
        buildTestApp(
          width: 360,
          child: Builder(
            builder: (context) {
              responsive = Responsive.of(context);
              return const SizedBox();
            },
          ),
        ),
      );

      expect(responsive.isCompact, isTrue);
      expect(responsive.gridCrossAxisCount, 2);
      expect(responsive.horizontalPadding, 16.0);
      expect(responsive.productCardAspectRatio, 0.65);
    });

    testWidgets('returns medium values for medium screens', (tester) async {
      late Responsive responsive;
      await tester.pumpWidget(
        buildTestApp(
          width: 700,
          child: Builder(
            builder: (context) {
              responsive = Responsive.of(context);
              return const SizedBox();
            },
          ),
        ),
      );

      expect(responsive.isMedium, isTrue);
      expect(responsive.gridCrossAxisCount, 3);
      expect(responsive.horizontalPadding, 24.0);
      expect(responsive.productCardAspectRatio, 0.7);
    });

    testWidgets('returns expanded values for large screens', (tester) async {
      late Responsive responsive;
      await tester.pumpWidget(
        buildTestApp(
          width: 1024,
          child: Builder(
            builder: (context) {
              responsive = Responsive.of(context);
              return const SizedBox();
            },
          ),
        ),
      );

      expect(responsive.isExpanded, isTrue);
      expect(responsive.gridCrossAxisCount, 4);
      expect(responsive.horizontalPadding, 32.0);
      expect(responsive.productCardAspectRatio, 0.75);
    });

    testWidgets('value() falls back correctly', (tester) async {
      late Responsive responsive;
      await tester.pumpWidget(
        buildTestApp(
          width: 1024,
          child: Builder(
            builder: (context) {
              responsive = Responsive.of(context);
              return const SizedBox();
            },
          ),
        ),
      );

      // expanded: uses expanded value
      expect(responsive.value(compact: 1, medium: 2, expanded: 3), 3);
      // expanded without expanded param: falls back to medium
      expect(responsive.value(compact: 1, medium: 2), 2);
      // expanded without medium or expanded: falls back to compact
      expect(responsive.value(compact: 1), 1);
    });
  });

  group('SizeExtension (Figma scaling)', () {
    void initScaleWith(BuildContext context) => initScale(context);

    Widget buildTestApp({
      required double width,
      required double height,
      required Widget child,
    }) {
      return MediaQuery(
        data: MediaQueryData(size: Size(width, height)),
        child: MaterialApp(
          builder: (context, c) {
            initScaleWith(context);
            return c ?? const SizedBox.shrink();
          },
          home: child,
        ),
      );
    }

    testWidgets('.w scales proportionally to design width', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          width: 375,
          height: 812,
          child: const SizedBox(),
        ),
      );
      expect(16.w, closeTo(16.0, 0.01));
    });

    testWidgets('.w scales up on wider screens', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          width: 750,
          height: 812,
          child: const SizedBox(),
        ),
      );
      expect(16.w, closeTo(32.0, 0.01));
    });

    testWidgets('.sp is clamped and does not grow unboundedly',
        (tester) async {
      // Small screen
      await tester.pumpWidget(
        buildTestApp(
          width: 320,
          height: 568,
          child: const SizedBox(),
        ),
      );
      final resultSmall = 14.sp;

      // Very large screen
      await tester.pumpWidget(
        buildTestApp(
          width: 1920,
          height: 1080,
          child: const SizedBox(),
        ),
      );
      final resultLarge = 14.sp;

      expect(resultSmall, closeTo(14 * 0.853, 0.1));
      expect(resultLarge, closeTo(14 * 1.3, 0.01));
      expect(resultLarge, lessThan(20));
    });
  });
}
