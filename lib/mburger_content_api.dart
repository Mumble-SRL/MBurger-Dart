import 'package:mburger/api/lib/api.dart';

/// Entries of the content types, with list parameters typed as lists.
///
/// Wraps the generated [ContentApi]: the Delivery API takes `fields`,
/// `populate` and `sort` as comma-separated strings, which this class builds
/// from lists.
class MBurgerContentApi {
  /// Creates the content API on top of the generated [api].
  MBurgerContentApi(this.api);

  /// The generated API every request is sent through.
  final ContentApi api;

  /// Lists the entries of the content type [contentType] (its `apiId`).
  ///
  /// - [locale]: the locale to resolve localized fields in; `*` returns every
  ///   locale as a raw map.
  /// - [fallback]: disables the locale fallback chain.
  /// - [fields]: fields to return besides the system fields.
  /// - [populate]: relation and asset fields to expand, with dot paths up to
  ///   3 levels deep.
  /// - [filter]: maps to `filter[<field>][<operator>]=<value>`.
  /// - [sort]: sort keys applied in order, each prefixed with `-` for
  ///   descending. Default: `-publishedAt`.
  /// - [q]: full-text search over the entry content.
  /// - [skip], [take]: pagination; [take] is at most 100.
  Future<ListDeliveryEntries200Response?> listDeliveryEntries(
    String contentType, {
    String? locale,
    String? fallback,
    List<String>? fields,
    List<String>? populate,
    Map<String, Map<String, String>>? filter,
    List<String>? sort,
    String? q,
    int? skip,
    int? take,
  }) {
    return api.listDeliveryEntries(
      contentType,
      locale: locale,
      fallback: fallback,
      fields: _joinValues(fields),
      populate: _joinValues(populate),
      filter: filter,
      sort: _joinValues(sort),
      q: q,
      skip: skip,
      take: take,
    );
  }

  /// Gets the entry [entryId] of the content type [contentType] (its `apiId`).
  ///
  /// [locale], [fallback], [fields] and [populate] work as in
  /// [listDeliveryEntries].
  Future<ListDeliveryEntries200ResponseAnyOf1?> getDeliveryEntry(
    String contentType,
    String entryId, {
    String? locale,
    String? fallback,
    List<String>? fields,
    List<String>? populate,
  }) {
    return api.getDeliveryEntry(
      contentType,
      entryId,
      locale: locale,
      fallback: fallback,
      fields: _joinValues(fields),
      populate: _joinValues(populate),
    );
  }

  /// Joins [values] with commas, skipping blank ones.
  ///
  /// Returns `null` when nothing is left, so the parameter is not sent.
  static String? _joinValues(List<String>? values) {
    if (values == null) {
      return null;
    }
    final trimmed = <String>[
      for (final value in values)
        if (value.trim().isNotEmpty) value.trim(),
    ];
    return trimmed.isEmpty ? null : trimmed.join(',');
  }
}
