import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../settings/views/legal_document_view.dart';
import '../controllers/auth_controller.dart';

class RegisterBusinessView extends GetView<AuthController> {
  const RegisterBusinessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        title: const Text('Hesap Oluştur'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () async {
            if (Navigator.of(context).canPop()) {
              Get.back();
            } else {
              await AuthService.to.signOut();
              Get.offAllNamed(AppRoutes.login);
            }
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: controller.registerFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Ücretsiz Hesabınızı Oluşturun',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimaryLight,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Bilgilerinizi girerek gider, personel ve araç takibine hemen başlayın.',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondaryLight,
                  ),
                ),
                const SizedBox(height: 24),

                // Çalışma Alanı Bilgileri
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.folder_shared_outlined, color: AppColors.primary),
                            SizedBox(width: 8),
                            Text(
                              'Çalışma Alanı Bilgileri',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 24),
                        AppTextField(
                          controller: controller.businessNameController,
                          label: 'Çalışma Alanı Adı',
                          hint: 'Örn: Kafe Takip, Şahsi Giderlerim',
                          prefixIcon: const Icon(Icons.work_outline_rounded),
                          validator: (v) => Validators.requiredField(v, message: 'Çalışma alanı adı zorunludur'),
                        ),
                        const SizedBox(height: 16),
                        AppTextField(
                          controller: controller.sectorController,
                          label: 'Kullanım Alanı / Sektör',
                          hint: 'Örn: Kafe, Dağıtım, Atölye, Market',
                          prefixIcon: const Icon(Icons.category_outlined),
                          validator: (v) => Validators.requiredField(v, message: 'Bu alan zorunludur'),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Kullanıcı Bilgileri
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.person_outline_rounded, color: AppColors.primary),
                            SizedBox(width: 8),
                            Text(
                              'Kullanıcı Bilgileri',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 24),
                        AppTextField(
                          controller: controller.ownerFullNameController,
                          label: 'Adınız Soyadınız',
                          hint: 'Örn: Ahmet Yılmaz',
                          prefixIcon: const Icon(Icons.person_outline),
                          validator: (v) => Validators.requiredField(v, message: 'Ad soyad zorunludur'),
                        ),
                        const SizedBox(height: 16),
                        AppTextField(
                          controller: controller.registerEmailController,
                          label: 'E-posta Adresi',
                          hint: 'ahmet@ornek.com',
                          keyboardType: TextInputType.emailAddress,
                          prefixIcon: const Icon(Icons.email_outlined),
                          validator: Validators.email,
                        ),
                        const SizedBox(height: 16),
                        Obx(
                          () => AppTextField(
                            controller: controller.registerPasswordController,
                            label: 'Şifre',
                            hint: 'En az 6 karakter',
                            obscureText: !controller.isPasswordVisible.value,
                            prefixIcon: const Icon(Icons.lock_outline_rounded),
                            suffixIcon: IconButton(
                              icon: Icon(
                                controller.isPasswordVisible.value
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                              ),
                              onPressed: controller.togglePasswordVisibility,
                            ),
                            validator: Validators.password,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                Obx(
                  () => Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Checkbox(
                        value: controller.acceptedTerms.value,
                        onChanged: (val) => controller.acceptedTerms.value = val ?? false,
                        activeColor: AppColors.primary,
                      ),
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: AppColors.textSecondaryLight,
                              height: 1.4,
                            ),
                            children: [
                              TextSpan(
                                text: 'Gizlilik Politikası',
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => Get.to(
                                        () => const LegalDocumentView(
                                          type: LegalDocumentType.privacyPolicy,
                                        ),
                                      ),
                              ),
                              const TextSpan(text: ' ve '),
                              TextSpan(
                                text: 'Kullanım Koşulları',
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => Get.to(
                                        () => const LegalDocumentView(
                                          type: LegalDocumentType.termsOfUse,
                                        ),
                                      ),
                              ),
                              const TextSpan(text: "'nı okudum ve kabul ediyorum."),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                Obx(
                  () => AppButton(
                    text: 'Hesabı Oluştur ve Başla',
                    isLoading: controller.isLoading.value,
                    onPressed: controller.registerBusiness,
                    icon: Icons.check_circle_outline_rounded,
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
