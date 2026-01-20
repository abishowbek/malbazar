import 'package:cloud_firestore/cloud_firestore.dart';

class Listing {
  Listing({
    required this.id,
    required this.animalType,
    required this.breed,
    required this.gender,
    required this.age,
    required this.priceKgs,
    required this.region,
    required this.settlement,
    required this.description,
    required this.photos,
    required this.sellerId,
    required this.sellerName,
    required this.sellerPhone,
    required this.sellerWhatsApp,
    required this.createdAt,
    required this.viewsCount,
    this.weight,
    this.isTop = false,
  });

  final String id;
  final String animalType;
  final String breed;
  final String gender;
  final String age;
  final String? weight;
  final int priceKgs;
  final String region;
  final String settlement;
  final String description;
  final List<String> photos;
  final String sellerId;
  final String sellerName;
  final String sellerPhone;
  final String sellerWhatsApp;
  final DateTime createdAt;
  final int viewsCount;
  final bool isTop;

  Map<String, dynamic> toMap() {
    return {
      'animalType': animalType,
      'breed': breed,
      'gender': gender,
      'age': age,
      'weight': weight,
      'priceKgs': priceKgs,
      'region': region,
      'settlement': settlement,
      'description': description,
      'photos': photos,
      'sellerId': sellerId,
      'sellerName': sellerName,
      'sellerPhone': sellerPhone,
      'sellerWhatsApp': sellerWhatsApp,
      'createdAt': Timestamp.fromDate(createdAt),
      'viewsCount': viewsCount,
      'isTop': isTop,
    };
  }

  static Listing fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return Listing(
      id: doc.id,
      animalType: data['animalType'] as String? ?? '',
      breed: data['breed'] as String? ?? '',
      gender: data['gender'] as String? ?? '',
      age: data['age'] as String? ?? '',
      weight: data['weight'] as String?,
      priceKgs: (data['priceKgs'] as num?)?.toInt() ?? 0,
      region: data['region'] as String? ?? '',
      settlement: data['settlement'] as String? ?? '',
      description: data['description'] as String? ?? '',
      photos: List<String>.from(data['photos'] ?? []),
      sellerId: data['sellerId'] as String? ?? '',
      sellerName: data['sellerName'] as String? ?? '',
      sellerPhone: data['sellerPhone'] as String? ?? '',
      sellerWhatsApp: data['sellerWhatsApp'] as String? ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      viewsCount: (data['viewsCount'] as num?)?.toInt() ?? 0,
      isTop: data['isTop'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toCache() {
    return {
      'id': id,
      'animalType': animalType,
      'breed': breed,
      'gender': gender,
      'age': age,
      'weight': weight,
      'priceKgs': priceKgs,
      'region': region,
      'settlement': settlement,
      'description': description,
      'photos': photos,
      'sellerId': sellerId,
      'sellerName': sellerName,
      'sellerPhone': sellerPhone,
      'sellerWhatsApp': sellerWhatsApp,
      'createdAt': createdAt.toIso8601String(),
      'viewsCount': viewsCount,
      'isTop': isTop,
    };
  }

  static Listing fromCache(Map<String, dynamic> data) {
    return Listing(
      id: data['id'] as String,
      animalType: data['animalType'] as String,
      breed: data['breed'] as String,
      gender: data['gender'] as String,
      age: data['age'] as String,
      weight: data['weight'] as String?,
      priceKgs: data['priceKgs'] as int,
      region: data['region'] as String,
      settlement: data['settlement'] as String,
      description: data['description'] as String,
      photos: List<String>.from(data['photos'] ?? []),
      sellerId: data['sellerId'] as String,
      sellerName: data['sellerName'] as String,
      sellerPhone: data['sellerPhone'] as String,
      sellerWhatsApp: data['sellerWhatsApp'] as String,
      createdAt: DateTime.parse(data['createdAt'] as String),
      viewsCount: data['viewsCount'] as int? ?? 0,
      isTop: data['isTop'] as bool? ?? false,
    );
  }
}
