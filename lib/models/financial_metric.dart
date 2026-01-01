/// Financial metric model
class FinancialMetric {
  final String title;
  final String value;
  final String? trend;
  final bool isPositive;
  final String? subtitle;

  FinancialMetric({
    required this.title,
    required this.value,
    this.trend,
    this.isPositive = true,
    this.subtitle,
  });
}
