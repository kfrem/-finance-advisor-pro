/// Business configuration data constants
class BusinessData {
  // Industries with descriptions
  static const Map<String, String> industries = {
    'Insurance': 'Life, General, Health, Reinsurance',
    'Healthcare': 'Hospital, Clinic, Pharmacy, Medical Equipment, Telemedicine',
    'Manufacturing': 'FMCG, Industrial, Automotive, Electronics, Textiles',
    'Technology': 'Software, IT Services, SaaS, Hardware, Telecommunications',
    'Financial Services': 'Banking, Investment, Microfinance, Fintech, Asset Management',
    'Retail': 'E-commerce, Brick & Mortar, Franchise, Wholesale, Distribution',
    'Hospitality': 'Hotels, Restaurants, Tourism, Event Management',
    'Real Estate': 'Development, Property Management, Brokerage, REIT',
    'Agriculture': 'Farming, Agribusiness, Food Processing, Export',
    'Energy': 'Oil & Gas, Renewable, Utilities, Mining',
    'Education': 'Schools, Universities, EdTech, Training Centers',
    'Media & Marketing': 'Advertising, PR, Digital Marketing, Content Creation, Broadcasting',
    'Transportation': 'Shipping, Courier, Fleet Management, Warehousing',
    'Construction': 'Contracting, Engineering, Architecture, Building Materials',
    'Professional Services': 'Consulting, Legal, Accounting, HR Services',
    'Non-Profit': 'NGO, Charity, Foundation, Social Enterprise',
  };

  // Company sizes
  static const Map<String, String> companySizes = {
    'Micro': '1-9 employees, revenue <\$100K',
    'Small': '10-49 employees, revenue \$100K-\$1M',
    'Medium': '50-249 employees, revenue \$1M-\$10M',
    'Large': '250-999 employees, revenue \$10M-\$100M',
    'Enterprise': '1000+ employees, revenue >\$100M',
  };

  // Business stages
  static const Map<String, String> businessStages = {
    'Startup': '0-2 years, pre-revenue or early revenue',
    'Growth': '2-5 years, scaling operations',
    'Established': '5+ years, stable operations',
    'Mature': 'Market leader, diversified operations',
  };

  // Finance roles organized by level
  static const Map<String, List<String>> financeRolesByLevel = {
    'Strategic Leadership': [
      'Chief Financial Officer (CFO)',
      'Finance Director',
    ],
    'Operational Management': [
      'Financial Controller',
      'Finance Manager',
      'Management Accountant',
    ],
    'Specialized Functions': [
      'Treasury Manager',
      'Tax Manager',
      'Internal Auditor',
      'Financial Analyst',
    ],
    'Core Accounting': [
      'Senior Accountant',
      'Accountant',
      'Junior Accountant',
    ],
  };

  // Top countries with currency codes
  static const Map<String, Map<String, String>> countries = {
    'United States': {'code': 'US', 'currency': 'USD'},
    'United Kingdom': {'code': 'GB', 'currency': 'GBP'},
    'Canada': {'code': 'CA', 'currency': 'CAD'},
    'Australia': {'code': 'AU', 'currency': 'AUD'},
    'Germany': {'code': 'DE', 'currency': 'EUR'},
    'France': {'code': 'FR', 'currency': 'EUR'},
    'India': {'code': 'IN', 'currency': 'INR'},
    'Singapore': {'code': 'SG', 'currency': 'SGD'},
    'United Arab Emirates': {'code': 'AE', 'currency': 'AED'},
    'South Africa': {'code': 'ZA', 'currency': 'ZAR'},
    'Nigeria': {'code': 'NG', 'currency': 'NGN'},
    'Kenya': {'code': 'KE', 'currency': 'KES'},
    'Ghana': {'code': 'GH', 'currency': 'GHS'},
    'Egypt': {'code': 'EG', 'currency': 'EGP'},
    'Brazil': {'code': 'BR', 'currency': 'BRL'},
    'Mexico': {'code': 'MX', 'currency': 'MXN'},
    'Japan': {'code': 'JP', 'currency': 'JPY'},
    'China': {'code': 'CN', 'currency': 'CNY'},
    'South Korea': {'code': 'KR', 'currency': 'KRW'},
    'Indonesia': {'code': 'ID', 'currency': 'IDR'},
  };

  // Get all finance roles as flat list
  static List<String> getAllFinanceRoles() {
    return financeRolesByLevel.values
        .expand((roles) => roles)
        .toList();
  }

  // Get role description
  static String getRoleDescription(String role) {
    final descriptions = {
      'Chief Financial Officer (CFO)': 'Overall financial strategy, board reporting, M&A, investor relations',
      'Finance Director': 'Strategic financial planning, regulatory compliance, team leadership',
      'Financial Controller': 'Financial reporting, internal controls, budgeting, audit coordination',
      'Finance Manager': 'Day-to-day operations, cash flow, departmental budgets',
      'Management Accountant': 'Cost analysis, performance reporting, forecasting, variance analysis',
      'Treasury Manager': 'Cash management, investment, banking relationships, liquidity',
      'Tax Manager': 'Tax compliance, planning, audits, regulatory filings',
      'Internal Auditor': 'Risk assessment, controls testing, compliance, fraud detection',
      'Financial Analyst': 'Data analysis, reporting, modeling, KPI tracking',
      'Senior Accountant': 'Full accounting cycle, financial statements, reconciliations',
      'Accountant': 'Bookkeeping, accounts payable/receivable, payroll, reporting',
      'Junior Accountant': 'Data entry, invoice processing, basic reconciliations',
    };
    return descriptions[role] ?? 'Financial professional';
  }
}
