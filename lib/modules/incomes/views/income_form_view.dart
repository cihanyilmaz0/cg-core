import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_enums.dart';
import '../../../core/utils/currency_input_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../controllers/incomes_controller.dart';
import '../models/income_model.dart';

class IncomeFormView extends GetView<IncomesController> {
  const IncomeFormView({super.key});

  @override
  Widget build(BuildContext context) {
    final isEdit = controller.editingIncome != null;
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        title: Text(isEdit ? 'Geliri Düzenle' : 'Yeni Gelir Ekle'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppTextField(
                          controller: controller.titleController,
                          label: 'Gelir Başlığı',
                          hint: 'Örn: Günlük Satış, Hizmet Tahsilatı',
                          prefixIcon: const Icon(Icons.title_rounded),
                          validator: (v) =>
                              Validators.requiredField(v, message: 'Başlık zorunludur'),
                        ),
                        const SizedBox(height: 16),
                        AppTextField(
                          controller: controller.amountController,
                          label: 'Tutar (₺)',
                          hint: '0,00',
                          keyboardType:
                              const TextInputType.numberWithOptions(decimal: true),
                          inputFormatters: [TurkishCurrencyInputFormatter()],
                          prefixIcon: const Icon(Icons.payments_outlined),
                          validator: Validators.positiveAmount,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Kategori',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondaryLight,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Obx(
                          () => DropdownButtonFormField<String>(
                            initialValue: controller.selectedCategory.value,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 14,
                              ),
                            ),
                            items: IncomeModel.defaultCategories
                                .map(
                                  (c) => DropdownMenuItem(value: c, child: Text(c)),
                                )
                                .toList(),
                            onChanged: (val) {
                              if (val != null) {
                                controller.selectedCategory.value = val;
                              }
                            },
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Ödeme Yöntemi',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondaryLight,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Obx(
                          () => DropdownButtonFormField<PaymentMethod>(
                            initialValue: controller.selectedPaymentMethod.value,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 14,
                              ),
                            ),
                            items: PaymentMethod.values
                                .map(
                                  (m) => DropdownMenuItem(
                                    value: m,
                                    child: Text(m.displayName),
                                  ),
                                )
                                .toList(),
                            onChanged: (val) {
                              if (val != null) {
                                controller.selectedPaymentMethod.value = val;
                              }
                            },
                          ),
                        ),
                        const SizedBox(height: 16),
                        Obx(
                          () => ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(
                              Icons.calendar_today_rounded,
                              color: AppColors.primary,
                            ),
                            title: const Text(
                              'Tarih',
                              style: TextStyle(fontSize: 13, color: AppColors.textSecondaryLight),
                            ),
                            subtitle: Text(
                              DateFormatter.formatDate(controller.selectedDate.value),
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimaryLight,
                              ),
                            ),
                            trailing: const Icon(Icons.edit_calendar_rounded),
                            onTap: () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: controller.selectedDate.value,
                                firstDate: DateTime(2020),
                                lastDate: DateTime(2100),
                              );
                              if (picked != null) {
                                controller.selectedDate.value = picked;
                              }
                            },
                          ),
                        ),
                        const SizedBox(height: 12),
                        AppTextField(
                          controller: controller.descriptionController,
                          label: 'Açıklama (İsteğe Bağlı)',
                          hint: 'Not veya detay ekleyin...',
                          maxLines: 3,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Obx(
                  () => AppButton(
                    text: isEdit ? 'Değişiklikleri Kaydet' : 'Geliri Kaydet',
                    isLoading: controller.isSaving.value,
                    onPressed: controller.saveIncome,
                    icon: Icons.check_rounded,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
