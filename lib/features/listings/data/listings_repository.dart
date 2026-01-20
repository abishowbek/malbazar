import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/cache/listings_cache.dart';
import '../../../core/providers.dart';
import 'listing_model.dart';

class ListingsRepository {
  ListingsRepository(this._firestore, this._cache);

  final FirebaseFirestore _firestore;
  final ListingsCache _cache;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection('listings');

  Stream<List<Listing>> watchListings() {
    return _collection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      final listings = snapshot.docs.map(Listing.fromDoc).toList();
      // Локальный кеш для офлайн-режима.
      _cache.save(listings);
      return listings;
    });
  }

  Future<List<Listing>> fetchCachedListings() => _cache.load();

  Future<void> addListing(Listing listing) async {
    await _collection.add(listing.toMap());
  }

  Future<void> updateListing(Listing listing) async {
    await _collection.doc(listing.id).update(listing.toMap());
  }

  Future<void> deleteListing(String id) async {
    await _collection.doc(id).delete();
  }

  Future<Listing?> fetchById(String id) async {
    final doc = await _collection.doc(id).get();
    if (!doc.exists) return null;
    return Listing.fromDoc(doc);
  }
}

final listingsRepositoryProvider = Provider<ListingsRepository>((ref) {
  return ListingsRepository(
    ref.watch(firestoreProvider),
    ListingsCache(),
  );
});

final listingsStreamProvider = StreamProvider<List<Listing>>((ref) {
  return ref.watch(listingsRepositoryProvider).watchListings();
});
