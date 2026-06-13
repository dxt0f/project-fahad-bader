class SavingsCalculator {
  final double salary;
  final double expenses;

  SavingsCalculator({
    required this.salary,
    required this.expenses,
  });

  double get remainingAmount => salary - expenses;

  double get savingsPercentage {
    if (salary == 0) return 0;
    return (remainingAmount / salary) * 100;
  }

  String get savingsRating {
    if (savingsPercentage >= 20) return 'ممتاز 🌟';
    if (savingsPercentage >= 10) return 'جيد 👍';
    if (savingsPercentage > 0)  return 'مقبول ⚠️';
    return 'يحتاج تحسين 🔴';
  }

  String get savingsAdvice {
    if (savingsPercentage >= 20) {
      return 'رائع! أنت تدخر بشكل ممتاز. فكّر في استثمار جزء من مدخراتك.';
    } else if (savingsPercentage >= 10) {
      return 'أداء جيد! حاول رفع نسبة ادخارك إلى 20% بتقليل المصروفات الكمالية.';
    } else if (savingsPercentage > 0) {
      return 'تدخر لكن النسبة منخفضة. راجع مصروفاتك وحدّد ما يمكن تقليله.';
    } else {
      return 'مصروفاتك تتجاوز دخلك! راجع ميزانيتك فورًا لتجنب الديون.';
    }
  }

  static String? validateInputs(double salary, double expenses) {
    if (salary <= 0) return 'يرجى إدخال راتب صحيح أكبر من صفر.';
    if (expenses < 0) return 'لا يمكن أن تكون المصروفات رقمًا سالبًا.';
    return null;
  }
}