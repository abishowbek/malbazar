import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../listings/data/listing_model.dart';

class FavoritesRepository {
  FavoritesRepository(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _favorites(String userId) {
    return _firestore.collection('users').doc(userId).collection('favorites');
  }

  Stream<List<Listing>> watchFavorites(String userId) {
    return _favorites(userId).snapshots().map(
          (snapshot) =>
              snapshot.docs.map((doc) => Listing.fromDoc(doc)).toList(),
        );
  }

  Future<void> addFavorite(String userId, Listing listing) async {
    await _favorites(userId).doc(listing.id).set(listing.toMap());
  }

  Future<void> removeFavorite(String userId, String listingId) async {
    await _favorites(userId).doc(listingId).delete();
  }
}

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  return FavoritesRepository(ref.watch(firestoreProvider));
});

final favoritesStreamProvider =
    StreamProvider.family<List<Listing>, String>((ref, userId) {
  return ref.watch(favoritesRepositoryProvider).watchFavorites(userId);
});
