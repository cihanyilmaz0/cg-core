import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/services/tenant_service.dart';
import '../models/income_model.dart';

abstract class IIncomeRepository {
  Future<List<IncomeModel>> getIncomes({DateTime? startDate, DateTime? endDate});
  Future<IncomeModel> addIncome(IncomeModel income);
  Future<void> updateIncome(IncomeModel income);
  Future<void> deleteIncome(String incomeId);
}

class IncomeRepository implements IIncomeRepository {
  final TenantService _tenantService = TenantService.to;

  CollectionReference<Map<String, dynamic>> get _incomesCol =>
      _tenantService.subCollection(AppConstants.subCollectionIncomes);

  @override
  Future<List<IncomeModel>> getIncomes({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    Query<Map<String, dynamic>> query = _incomesCol;
    if (startDate != null) {
      query = query.where(
        'date',
        isGreaterThanOrEqualTo: Timestamp.fromDate(startDate),
      );
    }
    if (endDate != null) {
      query = query.where(
        'date',
        isLessThanOrEqualTo: Timestamp.fromDate(endDate),
      );
    }
    query = query.orderBy('date', descending: true);
    final snapshot = await query.get();
    return snapshot.docs.map((d) => IncomeModel.fromFirestore(d)).toList();
  }

  @override
  Future<IncomeModel> addIncome(IncomeModel income) async {
    final docRef = _incomesCol.doc();
    final created = IncomeModel(
      id: docRef.id,
      title: income.title,
      category: income.category,
      amountCents: income.amountCents,
      paymentMethod: income.paymentMethod,
      description: income.description,
      date: income.date,
      createdBy: income.createdBy,
      createdAt: income.createdAt,
    );
    await docRef.set(created.toMap());
    return created;
  }

  @override
  Future<void> updateIncome(IncomeModel income) async {
    await _incomesCol.doc(income.id).update(income.toMap());
  }

  @override
  Future<void> deleteIncome(String incomeId) async {
    await _incomesCol.doc(incomeId).delete();
  }
}
