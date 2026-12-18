# MBurger Dart

Dart and Flutter client for the [MBurger](https://www.mburger.cloud) Delivery API.

## Installation

Until v3 is published on pub.dev, depend on the `v3` branch:

```yaml
dependencies:
  mburger:
    git:
      url: git@github.com:Mumble-SRL/MBurger-Dart.git
      ref: v3
```

## Usage

Create a client with a delivery token (`mb_delivery_*`, published content) or a preview token (`mb_preview_*`, drafts):

```dart
import 'package:mburger/mburger.dart';

final mburger = MBurgerClient(token: deliveryToken);
```

- `environment` selects the host: `MBurgerEnvironment.production` (default) or `MBurgerEnvironment.develop`.
- `httpClient` replaces the default `http.Client`, for example to log requests or mock responses in tests.
- Never hardcode the token: load it from your build configuration (for example `--dart-define`).

The client exposes the APIs:

| Property | API | Methods |
|----------|-----|---------|
| `content` | `MBurgerContentApi` (wraps `ContentApi`) | `listDeliveryEntries`, `getDeliveryEntry` |
| `schema` | `SchemaApi` | `getDeliverySchema` |
| `system` | `SystemApi` | `getDeliveryHealth` |

### List entries

```dart
final page = await mburger.content.listDeliveryEntries(
  'bottle', // apiId of the content type
  locale: 'it',
  filter: {
    'price': {'lte': '20'},
  },
  sort: ['-publishedAt'],
  skip: 0,
  take: 25,
);

for (final entry in page!.data) {
  print('${entry.id}: ${entry['name']}');
}
print(page.meta?.total);
```

- System fields are typed properties: `id`, `contentType`, `locale`, `locales`, `publishedAt`, `updatedAt`.
- Content type fields are in `entry.fields`, keyed by field `apiId`, as the API returned them; `entry['name']` is a shortcut for `entry.fields['name']`.
- For a `single` content type, `data` holds its only entry and `meta` is `null` (`page.isSingle`).
- `filter` maps to `filter[<field>][<operator>]=<value>`. Operators: `eq`, `ne`, `in`, `nin`, `lt`, `lte`, `gt`, `gte`, `contains`, `startsWith`, `exists`.
- `sort` takes a list of keys, applied in order, `-` for descending. Default: `-publishedAt`.
- `take` is at most 100. Default: 25.
- `q` runs a full-text search.

### Get one entry

```dart
final result = await mburger.content.getDeliveryEntry(
  'bottle',
  entryId,
  populate: ['producer', 'image'],
);
final entry = result!.data;
```

Both content methods accept:

- `locale`: the locale to resolve localized fields in; `*` returns every locale as a raw map.
- `fallback`: disables the locale fallback chain.
- `fields`: the list of fields to return besides the system fields.
- `populate`: the list of relation and asset fields to expand, with dot paths up to 3 levels deep.

List parameters (`fields`, `populate`, `sort`) are sent as comma-separated values: `['producer', 'image']` becomes `populate=producer,image`. Blank values are dropped, and an empty list leaves the parameter out. The generated `ContentApi`, which takes these parameters as strings, is available as `mburger.content.api`.

### Content model

```dart
final schema = await mburger.schema.getDeliverySchema();
final contentTypes = schema!.data.contentTypes;
```

### Errors

A failed request throws an `ApiException`:

- `code`: the HTTP status, or 400 when no response arrived.
- `message`: text you can show to the user, never empty. It holds the messages of the API's errors, one per line. If the response has none, it holds a short plain-text body, such as the client's own description of a connection error. If the body is empty, invalid JSON, HTML or too long, it holds a generic description of the status, such as `Not found.`
- `errors`: the API's errors as `ErrorItem`s, with `code`, `field` and `reason`. It is empty when the response is not an error envelope.
- `body`: the raw response body.

```dart
try {
  await mburger.content.getDeliveryEntry('bottle', entryId);
} on ApiException catch (e) {
  if (e.code == 404) {
    // Missing, trashed, unpublished, or of another content type.
  }
  showError(e.message);
}
```

`toString()` prints `ApiException <code>: <message>`.

## Development

The client in `lib/api` is generated from `assets/MBurger v2.openapi.json`: do not edit it by hand. After changing the spec, regenerate it with:

```bash
fvm dart run tool/generate_api.dart
```

The script runs the OpenAPI generator and then fixes what the Dart generator gets wrong. Do not run `build_runner` directly. The Flutter version is pinned in `.fvmrc`.

```
lib/
├── mburger.dart          # Public entry point
├── mburger_client.dart   # MBurgerClient and environments
├── open_api.dart         # Generator configuration
└── api/                  # Generated Delivery API client
tool/
└── generate_api.dart     # Regenerates lib/api
```
