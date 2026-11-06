import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('milestone row title lays out horizontally, no overflow',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            final cardWidth = MediaQuery.of(context).size.width - 40;
            return Scaffold(
              body: Padding(
                padding: const EdgeInsets.all(20),
                child: Container(
                  width: cardWidth,
                  padding: const EdgeInsets.all(14),
                  color: Colors.white,
                  child: Row(
                    children: [
                      const SizedBox(width: 52, height: 52),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('First Smile'),
                            SizedBox(height: 2),
                            Text('Smiling for the first time'),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text('Mark as done'),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );

    expect(tester.takeException(), isNull);

    final titleSize = tester.getSize(find.text('First Smile'));
    expect(titleSize.width, greaterThan(40),
        reason: 'Title collapsed to a vertical single-character column');

    expect(find.text('Mark as done'), findsOneWidget);
  });
}
