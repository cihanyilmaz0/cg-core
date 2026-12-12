# CG Core — Gelecek Sürüm Planı: Gelir Yönetimi, Kâr/Zarar ve Genel Durum

> **Durum:** Planlandı (Henüz geliştirme başlatılmadı)

## 1. Gelir (Income) Modülü
- **Veri Modeli (`IncomeModel`):** Tutar (`amountCents`), tarih, kategori (Satış, Hizmet, Tahsilat, Diğer), ödeme yöntemi (Nakit, Kredi Kartı, Havale/EFT), açıklama, opsiyonel belge/fiş görseli.
- **Firestore Koleksiyonu:** `businesses/{businessId}/incomes/{incomeId}` ve `businesses/{businessId}/incomeCategories/{categoryId}`.
- **Güvenlik Kuralları:** `firestore.rules` içine `incomes` ve `incomeCategories` için multi-tenant (`isTenantMember`) okuma/yazma kurallarının eklenmesi.
- **UI:** Gelir ekleme/düzenleme/silme, ay bazlı listeleme, kategori ve ödeme yöntemine göre filtreleme.

## 2. Kâr / Zarar (P&L) Ölçümü
- **Aylık ve Yıllık Net Sonuç Hesabı:**
  - `Toplam Gelir - (Personel Giderleri + Araç Giderleri + Genel İşletme Giderleri) = Net Kâr / Zarar`
- **Kâr Marjı (%) ve Trend:** Önceki aya göre kâr/zarar değişim oranı.
- **Birim Testleri:** `PnlCalculator` için kuruş bazlı (`cents`) saf hesaplama testleri.

## 3. Genel Durum (Dashboard & Raporlar) Güncellemesi
- **Özet (Dashboard) Ekranı:**
  - Üst finansal özet kartında **Toplam Gelir**, **Toplam Gider** ve **Net Kâr / Zarar** (kârda yeşil, zararda kırmızı gösterge).
  - Hızlı İşlemler bölümüne **"Gelir Ekle"** kısayolu.
- **Raporlar ve Analiz:**
  - Gelir vs. Gider karşılaştırmalı aylık sütun grafiği.
  - Gelir kategori dağılımı pasta grafiği.
  - **PDF ve Excel (`.xlsx`)** raporlarına Gelir tablosu ve Kâr/Zarar özet sayfasının eklenmesi.
