import 'dart:convert';

import 'package:models/models.dart';
import 'package:services/services.dart';

/// The cart stays on this device until it is ordered.
class CartRepository {
  const CartRepository(this._store);

  static const _key = 'cart';

  final KeyValueStore _store;

  List<CartLine> load() {
    try {
      final saved = jsonDecode(_store.getString(_key) ?? '[]') as List;
      return [
        for (final line in saved)
          CartLine.fromJson(line as Map<String, dynamic>),
      ];
    } on Object {
      // Written by another version of the app: an empty cart is recoverable.
      return const [];
    }
  }

  Future<void> save(List<CartLine> lines) => _store.setString(
    _key,
    jsonEncode([for (final line in lines) line.toJson()]),
  );
}
