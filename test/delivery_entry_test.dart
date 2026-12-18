import 'package:flutter_test/flutter_test.dart';
import 'package:mburger/mburger.dart';

void main() {
  final json = <String, dynamic>{
    'id': '0192f3d4-0000-7000-8000-000000000002',
    'contentType': 'bottle',
    'locale': 'it',
    'locales': ['it', 'en'],
    'publishedAt': null,
    'updatedAt': '2026-09-05T09:12:00.000Z',
    'name': 'Barolo Riserva',
    'vintage': 2019,
    'winery': {'id': 'w1', 'contentType': 'winery', 'name': 'Cantina Rossi'},
  };

  test('keeps the content fields apart from the system fields', () {
    final entry = DeliveryEntry.fromJson(json)!;

    expect(entry.id, '0192f3d4-0000-7000-8000-000000000002');
    expect(entry.publishedAt, isNull);
    expect(entry.fields.keys, ['name', 'vintage', 'winery']);
    expect(entry['vintage'], 2019);
    expect((entry['winery'] as Map)['name'], 'Cantina Rossi');
  });

  test('serializes back to the API shape', () {
    expect(DeliveryEntry.fromJson(json)!.toJson(), json);
  });

  test('parses the content fields of a page of entries', () {
    final page = ListDeliveryEntries200Response.fromJson({
      'data': [json],
      'meta': {'total': 1, 'skip': 0, 'take': 25},
    })!;

    expect(page.data.single['name'], 'Barolo Riserva');
  });
}
