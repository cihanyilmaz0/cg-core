import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_enums.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/services/tenant_service.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../dashboard/controllers/dashboard_controller.dart';
import '../../reports/controllers/reports_controller.dart';
import '../models/income_model.dart';
import '../repositories/income_repository.dart';

class IncomesController extends GetxController {
  final IIncomeRepository _incomeRepository = Get.find<IIncomeRepository>();
  final TenantService _tenantService = TenantService.to;
  final AuthService _authService = AuthService.to;

  final RxList<IncomeModel> incomes = <IncomeModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isSaving = false.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedCategoryFilter = 'Tümü'.obs;
  final Rx<DateTime> selectedMonth =
      DateTime(DateTime.now().year, DateTime.now().month).obs;

  // Form state
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  final descriptionController = TextEditingController();
  final RxString selectedCategory = IncomeModel.defaultCategories.first.obs;
  final Rx<PaymentMethod> selectedPaymentMethod = PaymentMethod.cash.obs;
  final Rx<DateTime> selectedDate = DateTime.now().obs;
  IncomeModel? editingIncome;

  @override
  void onInit() {
    super.onInit();
    loadIncomes();
  }

  List<IncomeModel> get filteredIncomes {
    return incomes.where((item) {
      if (selectedCategoryFilter.value != 'Tümü' &&
          item.category != selectedCategoryFilter.value) {
        return false;
      }
      final q = searchQuery.value.trim().toLowerCase();
      if (q.isNotEmpty) {
        final matchTitle = item.title.toLowerCase().contains(q);
        final matchCat = item.category.toLowerCase().contains(q);
        final matchDesc = (item.description ?? '').toLowerCase().contains(q);
        return matchTitle || matchCat || matchDesc;
      }
      return true;
    }).toList();
  }

  int get monthlyTotalCents =>
      filteredIncomes.fold(0, (sum, item) => sum + item.amountCents);

  Future<void> loadIncomes() async {
    if (!_tenantService.hasActiveBusiness) return;
    try {
      isLoading.value = true;
      final m = selectedMonth.value;
      final start = DateTime(m.year, m.month, 1);
      final end = DateTime(m.year, m.month + 1, 0, 23, 59, 59);
      final list = await _incomeRepository.getIncomes(
        startDate: start,
        endDate: end,
      );
      incomes.assignAll(list);
    } catch (e) {
      AppSnackbar.showError('Hata', 'Gelirler yüklenemedi: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void previousMonth() {
    final c = selectedMonth.value;
    selectedMonth.value = DateTime(c.year, c.month - 1);
    loadIncomes();
  }

  void nextMonth() {
    final c = selectedMonth.value;
    selectedMonth.value = DateTime(c.year, c.month + 1);
    loadIncomes();
  }

  void prepareNewIncome() {
    editingIncome = null;
    titleController.clear();
    amountController.clear();
    descriptionController.clear();
    selectedCategory.value = IncomeModel.defaultCategories.first;
    selectedPaymentMethod.value = PaymentMethod.cash;
    selectedDate.value = DateTime.now();
  }

  void prepareEditIncome(IncomeModel income) {
    editingIncome = income;
    titleController.text = income.title;
    amountController.text =
        CurrencyFormatter.formatCents(income.amountCents, includeSymbol: false);
    descriptionController.text = income.description ?? '';
    selectedCategory.value = IncomeModel.defaultCategories.contains(income.category)
        ? income.category
        : IncomeModel.defaultCategories.last;
    selectedPaymentMethod.value = income.paymentMethod;
    selectedDate.value = income.date;
  }

  Future<void> saveIncome() async {
    if (!formKey.currentState!.validate()) return;
    final amountCents = CurrencyFormatter.parseToCents(amountController.text);
    if (amountCents <= 0) {
      AppSnackbar.showError('Geçersiz Tutar', 'Lütfen 0\'dan büyük bir tutar girin.');
      return;
    }

    try {
      isSaving.value = true;
      final uid = _authService.firebaseUser.value?.uid;
      if (editingIncome == null) {
        final model = IncomeModel(
          id: '',
          title: titleController.text.trim(),
          category: selectedCategory.value,
          amountCents: amountCents,
          paymentMethod: selectedPaymentMethod.value,
          description: descriptionController.text.trim().isEmpty
              ? null
              : descriptionController.text.trim(),
          date: selectedDate.value,
          createdBy: uid,
          createdAt: DateTime.now(),
        );
        await _incomeRepository.addIncome(model);
      } else {
        final updated = IncomeModel(
          id: editingIncome!.id,
          title: titleController.text.trim(),
          category: selectedCategory.value,
          amountCents: amountCents,
          paymentMethod: selectedPaymentMethod.value,
          description: descriptionController.text.trim().isEmpty
              ? null
              : descriptionController.text.trim(),
          date: selectedDate.value,
          createdBy: editingIncome!.createdBy ?? uid,
          createdAt: editingIncome!.createdAt,
        );
        await _incomeRepository.updateIncome(updated);
      }

      await loadIncomes();
      _refreshRelatedControllers();
      Get.back();
      AppSnackbar.showSuccess(
        'Kaydedildi',
        editingIncome == null ? 'Gelir kaydı eklendi.' : 'Gelir kaydı güncellendi.',
      );
    } catch (e) {
      AppSnackbar.showError('Hata', 'Gelir kaydedilemedi: $e');
    } finally {
      isSaving.value = false;
    }
  }

  Future<void> deleteIncome(String incomeId) async {
    try {
      await _incomeRepository.deleteIncome(incomeId);
      incomes.removeWhere((i) => i.id == incomeId);
      _refreshRelatedControllers();
      AppSnackbar.showInfo('Silindi', 'Gelir kaydı silindi.');
    } catch (e) {
      AppSnackbar.showError('Hata', 'Gelir silinemedi: $e');
    }
  }

  void _refreshRelatedControllers() {
    if (Get.isRegistered<DashboardController>()) {
      Get.find<DashboardController>().loadDashboardData();
    }
    if (Get.isRegistered<ReportsController>()) {
      Get.find<ReportsController>().loadReport();
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    amountController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
