import 'package:flutter_test/flutter_test.dart';
import 'package:h01_muslim_alarm/features/zakat/zakat_calculator.dart';

void main() {
  test('2.5% of net wealth above the gold nisab', () {
    final r = ZakatCalculator.calculate(
      const ZakatInput(cash: 10000, goldGrams: 10, goldPrice: 100, debts: 1000),
    );
    expect(r.netWealth, 10000);
    expect(r.nisab, 8500);
    expect(r.aboveNisab, isTrue);
    expect(r.due, 250);
  });

  test('nothing due below the nisab', () {
    final r = ZakatCalculator.calculate(
      const ZakatInput(cash: 5000, goldPrice: 100),
    );
    expect(r.aboveNisab, isFalse);
    expect(r.due, 0);
  });

  test('silver nisab is lower and needs a silver price', () {
    const base = ZakatInput(cash: 5000, goldPrice: 100, nisabOnGold: false);
    expect(ZakatCalculator.calculate(base).nisab, isNull);
    final r = ZakatCalculator.calculate(
      const ZakatInput(
        cash: 5000,
        goldPrice: 100,
        silverPrice: 1,
        nisabOnGold: false,
      ),
    );
    expect(r.nisab, 595);
    expect(r.due, 125);
  });

  test('debts larger than assets give zero, not a negative', () {
    final r = ZakatCalculator.calculate(
      const ZakatInput(cash: 100, debts: 500, goldPrice: 1),
    );
    expect(r.netWealth, 0);
    expect(r.due, 0);
  });
}
