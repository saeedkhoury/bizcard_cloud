import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bizcard_cloud/cards_db.dart';
import 'package:bizcard_cloud/cards_list_screen.dart';
import 'package:bizcard_cloud/form_screen.dart';

Widget _app(Widget home) => MaterialApp(
  builder: (context, child) =>
      Directionality(textDirection: TextDirection.rtl, child: child!),
  home: home,
);

void main() {
  late FakeFirebaseFirestore fake;

  setUp(() {
    fake = FakeFirebaseFirestore();
    CardsDb.db = fake;
  });

  testWidgets('creating a card saves it in the cards collection', (
    tester,
  ) async {
    await tester.pumpWidget(_app(const FormScreen()));
    await tester.enterText(find.byType(TextFormField).first, 'Dana Levi');
    await tester.tap(find.text('צור כרטיס'));
    await tester.pumpAndSettle();

    final docs = (await fake.collection('cards').get()).docs;
    expect(docs, hasLength(1));
    expect(docs.first.data()['name'], 'Dana Levi');
    expect(docs.first.data()['createdAt'], isNotNull);
    // The id is the name of the document, not a field inside it.
    expect(docs.first.data().containsKey('id'), isFalse);
  });

  testWidgets('the list shows the count and the cards, newest first', (
    tester,
  ) async {
    await fake.collection('cards').add({
      'name': 'Old',
      'job': 'a',
      'phone': '1',
      'site': 's',
      'createdAt': DateTime(2024, 1, 1),
    });
    await fake.collection('cards').add({
      'name': 'New',
      'job': 'b',
      'phone': '2',
      'site': 't',
      'createdAt': DateTime(2025, 1, 1),
    });
    await tester.pumpWidget(_app(const CardsListScreen()));
    await tester.pumpAndSettle();

    expect(find.text('2 כרטיסים בענן'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('New')).dy,
      lessThan(tester.getTopLeft(find.text('Old')).dy),
    );
  });

  testWidgets('long press asks first, and cancel does not delete', (
    tester,
  ) async {
    await fake.collection('cards').add({
      'name': 'Keep me',
      'job': '',
      'phone': '',
      'site': '',
      'createdAt': DateTime(2025, 1, 1),
    });
    await tester.pumpWidget(_app(const CardsListScreen()));
    await tester.pumpAndSettle();

    await tester.longPress(find.text('Keep me'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ביטול'));
    await tester.pumpAndSettle();
    expect((await fake.collection('cards').get()).docs, hasLength(1));
  });

  testWidgets('confirming a delete removes the card by its id', (tester) async {
    await fake.collection('cards').add({
      'name': 'Bye',
      'job': '',
      'phone': '',
      'site': '',
      'createdAt': DateTime(2025, 1, 1),
    });
    await tester.pumpWidget(_app(const CardsListScreen()));
    await tester.pumpAndSettle();

    await tester.longPress(find.text('Bye'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('מחק'));
    await tester.pumpAndSettle();
    expect((await fake.collection('cards').get()).docs, isEmpty);
    expect(find.text('אין עדיין כרטיסים. צרו את הראשון!'), findsOneWidget);
  });
}
