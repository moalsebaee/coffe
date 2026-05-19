import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:coffee_code/main.dart';

void main() {
  testWidgets('App loads', (tester) async {
    await tester.pumpWidget(const CoffeeCode());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
