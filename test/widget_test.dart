import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wisata_bandung/detail_screen.dart';
import 'package:wisata_bandung/main.dart';

void main() {
  testWidgets('DetailScreen renders Farm House Lembang layout and gallery', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(DetailScreen), findsOneWidget);
    expect(find.byType(SafeArea), findsOneWidget);
    expect(find.byType(SingleChildScrollView), findsOneWidget);

    expect(find.text('Farm House Lembang'), findsOneWidget);

    expect(find.byIcon(Icons.calendar_today), findsOneWidget);
    expect(find.text('Open Everyday'), findsOneWidget);

    expect(find.byIcon(Icons.access_time), findsOneWidget);
    expect(find.text('09.00 - 20.00'), findsOneWidget);

    expect(find.byIcon(Icons.monetization_on), findsOneWidget);
    expect(find.text('Rp 25.000'), findsOneWidget);

    expect(
      find.textContaining('Berada di jalur utama Bandung-Lembang'),
      findsOneWidget,
    );

    final listViewFinder = find.byType(ListView);
    expect(listViewFinder, findsOneWidget);
    final listView = tester.widget<ListView>(listViewFinder);
    expect(listView.scrollDirection, Axis.horizontal);

    expect(find.byType(ClipRRect), findsWidgets);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName == 'images/farm-house.jpg',
      ),
      findsOneWidget,
    );
  });
}
