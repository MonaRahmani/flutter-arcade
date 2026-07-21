import 'package:flutter/material.dart';
import 'package:flutter_arcade/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('dashboard lists both games', (tester) async {
    await tester.pumpWidget(const MiniArcadeApp());

    expect(find.text('Pocket Arcade'), findsOneWidget);
    expect(find.text('Tic-Tac-Toe'), findsOneWidget);
    expect(find.text('Memory Match'), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
