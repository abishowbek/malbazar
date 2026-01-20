import 'package:cloud_firestore/cloud_firestore.dart';

class AppUser {
  AppUser({
    required this.id,
    required this.name,
    required this.phone,
    this.region,
    required this.createdAt,
  });

  final String id;
  final String name;
  final String phone;
  final String? region;
  final DateTime createdAt;

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'region': region,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  static AppUser fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return AppUser(
      id: doc.id,
      name: data['name'] as String? ?? '',
      phone: data['phone'] as String? ?? '',
      region: data['region'] as String?,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }
}
