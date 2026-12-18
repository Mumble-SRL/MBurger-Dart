import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mburger/mburger.dart';

void main() {
  late Uri requestedUrl;

  MBurgerClient buildClient() {
    final httpClient = MockClient((request) async {
      requestedUrl = request.url;
      return http.Response('', 204);
    });
    return MBurgerClient(token: 'mb_delivery_test', httpClient: httpClient);
  }

  test('sends list parameters as comma-separated values', () async {
    await buildClient().content.listDeliveryEntries(
      'bottle',
      fields: ['name', 'winery.name'],
      populate: ['producer', 'image'],
      sort: ['-publishedAt', 'name'],
    );

    expect(requestedUrl.queryParameters['fields'], 'name,winery.name');
    expect(requestedUrl.queryParameters['populate'], 'producer,image');
    expect(requestedUrl.queryParameters['sort'], '-publishedAt,name');
  });

  test('skips blank values and omits empty lists', () async {
    await buildClient().content.getDeliveryEntry(
      'bottle',
      'entry-id',
      fields: [' name ', '', '  '],
      populate: [],
    );

    expect(requestedUrl.queryParameters['fields'], 'name');
    expect(requestedUrl.queryParameters.containsKey('populate'), isFalse);
  });
}
