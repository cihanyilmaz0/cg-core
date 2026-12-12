class PnlSummary {
  final int totalIncomeCents;
  final int totalExpenseCents;
  final int netProfitCents;
  final double profitMarginPercent;

  const PnlSummary({
    required this.totalIncomeCents,
    required this.totalExpenseCents,
    required this.netProfitCents,
    required this.profitMarginPercent,
  });

  bool get isProfit => netProfitCents > 0;
  bool get isLoss => netProfitCents < 0;
  bool get isBreakEven => netProfitCents == 0;

  String get statusLabel {
    if (isProfit) return 'Kârda';
    if (isLoss) return 'Zararda';
    return 'Başabaş';
  }
}

class PnlCalculator {
  PnlCalculator._();

  static int calculateNetProfitCents({
    required int totalIncomeCents,
    required int totalExpenseCents,
  }) {
    return totalIncomeCents - totalExpenseCents;
  }

  static double calculateProfitMarginPercent({
    required int totalIncomeCents,
    required int totalExpenseCents,
  }) {
    if (totalIncomeCents <= 0) return 0.0;
    final net = totalIncomeCents - totalExpenseCents;
    return (net / totalIncomeCents) * 100.0;
  }

  static PnlSummary summarize({
    required int totalIncomeCents,
    required int totalExpenseCents,
  }) {
    final net = calculateNetProfitCents(
      totalIncomeCents: totalIncomeCents,
      totalExpenseCents: totalExpenseCents,
    );
    final margin = calculateProfitMarginPercent(
      totalIncomeCents: totalIncomeCents,
      totalExpenseCents: totalExpenseCents,
    );
    return PnlSummary(
      totalIncomeCents: totalIncomeCents,
      totalExpenseCents: totalExpenseCents,
      netProfitCents: net,
      profitMarginPercent: margin,
    );
  }
}
