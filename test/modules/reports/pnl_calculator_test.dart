import 'package:flutter_test/flutter_test.dart';
import 'package:saas_isletme/modules/reports/utils/pnl_calculator.dart';

void main() {
  group('PnlCalculator Tests', () {
    test('calculates positive net profit and profit margin correctly', () {
      final summary = PnlCalculator.summarize(
        totalIncomeCents: 1000000, // 10.000,00 TL
        totalExpenseCents: 650000, // 6.500,00 TL
      );

      expect(summary.netProfitCents, 350000);
      expect(summary.profitMarginPercent, closeTo(35.0, 0.001));
      expect(summary.isProfit, isTrue);
      expect(summary.isLoss, isFalse);
      expect(summary.statusLabel, 'Kârda');
    });

    test('calculates negative net profit (loss) correctly', () {
      final summary = PnlCalculator.summarize(
        totalIncomeCents: 400000, // 4.000,00 TL
        totalExpenseCents: 500000, // 5.000,00 TL
      );

      expect(summary.netProfitCents, -100000);
      expect(summary.profitMarginPercent, closeTo(-25.0, 0.001));
      expect(summary.isLoss, isTrue);
      expect(summary.statusLabel, 'Zararda');
    });

    test('handles zero income without division by zero', () {
      final summary = PnlCalculator.summarize(
        totalIncomeCents: 0,
        totalExpenseCents: 250000,
      );

      expect(summary.netProfitCents, -250000);
      expect(summary.profitMarginPercent, 0.0);
      expect(summary.statusLabel, 'Zararda');
    });

    test('handles break-even state accurately', () {
      final summary = PnlCalculator.summarize(
        totalIncomeCents: 500000,
        totalExpenseCents: 500000,
      );

      expect(summary.netProfitCents, 0);
      expect(summary.profitMarginPercent, 0.0);
      expect(summary.isBreakEven, isTrue);
      expect(summary.statusLabel, 'Başabaş');
    });
  });
}
