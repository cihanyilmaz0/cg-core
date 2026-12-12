import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/constants/app_enums.dart';

class IncomeModel {
  static const List<String> defaultCategories = [
    'Satış',
    'Hizmet',
    'Tahsilat',
    'Komisyon',
    'Kira Geliri',
    'Diğer',
  ];

  final String id;
  final String title;
  final String category;
  final int amountCents;
  final PaymentMethod paymentMethod;
  final String? description;
  final DateTime date;
  final String? createdBy;
  final DateTime createdAt;

  IncomeModel({
    required this.id,
    required this.title,
    required this.category,
    required this.amountCents,
    this.paymentMethod = PaymentMethod.cash,
    this.description,
    required this.date,
    this.createdBy,
    required this.createdAt,
  });

  factory IncomeModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return IncomeModel.fromMap(data, doc.id);
  }

  factory IncomeModel.fromMap(Map<String, dynamic> data, String id) {
    return IncomeModel(
      id: id,
      title: data['title'] as String? ?? '',
      category: data['category'] as String? ?? 'Satış',
      amountCents: (data['amountCents'] as num?)?.toInt() ?? 0,
      paymentMethod: PaymentMethod.fromString(data['paymentMethod'] as String?),
      description: data['description'] as String?,
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      createdBy: data['createdBy'] as String?,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'amountCents': amountCents,
      'paymentMethod': paymentMethod.firestoreKey,
      if (description != null && description!.isNotEmpty)
        'description': description,
      'date': Timestamp.fromDate(date),
      if (createdBy != null && createdBy!.isNotEmpty) 'createdBy': createdBy,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
