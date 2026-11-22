/// Zakat arithmetic, kept apart from the UI so it can be tested.
class ZakatInput {
  const ZakatInput({
    this.cash = 0,
    this.goldGrams = 0,
    this.silverGrams = 0,
    this.investments = 0,
    this.receivables = 0,
    this.debts = 0,
    this.goldPrice = 0,
    this.silverPrice = 0,
    this.nisabOnGold = true,
  });

  final double cash;
  final double goldGrams;
  final double silverGrams;
  final double investments;
  final double receivables;
  final double debts;
  final double goldPrice;
  final double silverPrice;
  final bool nisabOnGold;
}

class ZakatResult {
  const ZakatResult({required this.netWealth, this.nisab, required this.due});

  final double netWealth;

  /// Null when the price it depends on is missing.
  final double? nisab;
  final double due;

  bool get aboveNisab => nisab != null && netWealth >= nisab!;
}

class ZakatCalculator {
  static const goldNisabGrams = 85.0;
  static const silverNisabGrams = 595.0;
  static const rate = 0.025;

  static ZakatResult calculate(ZakatInput input) {
    final net =
        input.cash +
        input.goldGrams * input.goldPrice +
        input.silverGrams * input.silverPrice +
        input.investments +
        input.receivables -
        input.debts;
    final price = input.nisabOnGold ? input.goldPrice : input.silverPrice;
    final grams = input.nisabOnGold ? goldNisabGrams : silverNisabGrams;
    final nisab = price > 0 ? price * grams : null;
    final due = nisab != null && net >= nisab ? net * rate : 0.0;
    return ZakatResult(netWealth: net < 0 ? 0 : net, nisab: nisab, due: due);
  }
}
