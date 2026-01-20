import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../features/listings/data/listing_model.dart';

class ListingsCache {
  static const _cacheKey = 'listings_cache';

  Future<void> save(List<Listing> listings) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonData = jsonEncode(listings.map((e) => e.toCache()).toList());
    await prefs.setString(_cacheKey, jsonData);
  }

  Future<List<Listing>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_cacheKey);
    if (raw == null) return [];
    final data = jsonDecode(raw) as List<dynamic>;
    return data
        .map((item) => Listing.fromCache(item as Map<String, dynamic>))
        .toList();
  }
}
