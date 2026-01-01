import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/business_provider.dart';
import '../../models/financial_metric.dart';
import '../../theme/app_theme.dart';

class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    final config = context.watch<BusinessProvider>().config;
    
    // Generate sample metrics based on configuration
    final metrics = _getSampleMetrics(config.industry ?? 'Business');

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.business,
                          color: AppTheme.primaryBlue,
                          size: 32,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome!',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              config.financeRole ?? 'Finance Professional',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.background,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.business_center,
                              size: 16,
                              color: AppTheme.textSecondary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              config.industry ?? 'Industry',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(
                              Icons.public,
                              size: 16,
                              color: AppTheme.textSecondary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${config.country} • ${config.companySize}',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Financial metrics header
          Text(
            'Key Financial Metrics',
            style: Theme.of(context).textTheme.titleLarge,
          ),

          const SizedBox(height: 16),

          // Metrics grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.5,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: metrics.length,
            itemBuilder: (context, index) {
              return _buildMetricCard(context, metrics[index]);
            },
          ),

          const SizedBox(height: 24),

          // Quick actions
          Text(
            'Quick Actions',
            style: Theme.of(context).textTheme.titleLarge,
          ),

          const SizedBox(height: 16),

          _buildQuickAction(
            context,
            Icons.attach_money,
            'Cash Flow Analysis',
            'Review your cash position',
            AppTheme.accentGreen,
          ),

          const SizedBox(height: 12),

          _buildQuickAction(
            context,
            Icons.assessment,
            'Financial Reports',
            'Generate P&L and balance sheet',
            AppTheme.primaryBlue,
          ),

          const SizedBox(height: 12),

          _buildQuickAction(
            context,
            Icons.account_balance_wallet,
            'Tax Planning',
            'Review tax obligations',
            AppTheme.accentOrange,
          ),

          const SizedBox(height: 12),

          _buildQuickAction(
            context,
            Icons.analytics,
            'Budget Review',
            'Compare actuals vs budget',
            AppTheme.primaryBlueDark,
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard(BuildContext context, FinancialMetric metric) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    metric.title,
                    style: Theme.of(context).textTheme.bodyMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (metric.trend != null)
                  Icon(
                    metric.isPositive ? Icons.trending_up : Icons.trending_down,
                    color: metric.isPositive ? AppTheme.accentGreen : AppTheme.accentRed,
                    size: 20,
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              metric.value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppTheme.primaryBlue,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            if (metric.trend != null)
              Text(
                metric.trend!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: metric.isPositive ? AppTheme.accentGreen : AppTheme.accentRed,
                    ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    Color color,
  ) {
    return Card(
      child: InkWell(
        onTap: () {
          // Navigate to specific feature
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Opening $title...')),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  List<FinancialMetric> _getSampleMetrics(String industry) {
    // Generate sample metrics based on industry
    return [
      FinancialMetric(
        title: 'Monthly Revenue',
        value: '\$125,500',
        trend: '+15.2%',
        isPositive: true,
      ),
      FinancialMetric(
        title: 'Operating Margin',
        value: '18.5%',
        trend: '+2.3%',
        isPositive: true,
      ),
      FinancialMetric(
        title: 'Cash Position',
        value: '\$48,200',
        trend: '-5.1%',
        isPositive: false,
      ),
      FinancialMetric(
        title: 'Profit Margin',
        value: '12.8%',
        trend: '+1.2%',
        isPositive: true,
      ),
    ];
  }
}
