import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:th_movie_ticket_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const CineMaxApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
