import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lap6/main.dart';

void main() {
  testWidgets('renders quiz question and answer buttons', (tester) async {
    await tester.pumpWidget(const QuizzlerApp());

    expect(find.textContaining('Loai chim canh cut'), findsOneWidget);
    expect(find.text('Dung'), findsOneWidget);
    expect(find.text('Sai'), findsOneWidget);
  });

  testWidgets('adds score icon after answering', (tester) async {
    await tester.pumpWidget(const QuizzlerApp());

    await tester.tap(find.text('Dung'));
    await tester.pump();

    expect(find.byIcon(Icons.check), findsOneWidget);
    expect(find.textContaining('Mat troi'), findsOneWidget);
  });
}
