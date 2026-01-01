import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/business_config.dart';
import '../models/chat_message.dart';

class BusinessProvider with ChangeNotifier {
  BusinessConfig _config = BusinessConfig();
  final List<ChatMessage> _chatHistory = [];
  
  BusinessConfig get config => _config;
  List<ChatMessage> get chatHistory => List.unmodifiable(_chatHistory);
  
  BusinessProvider() {
    _loadConfig();
  }

  // Load configuration from local storage
  Future<void> _loadConfig() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final configJson = prefs.getString('business_config');
      if (configJson != null) {
        _config = BusinessConfig.fromJson(json.decode(configJson));
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error loading config: $e');
      }
    }
  }

  // Save configuration to local storage
  Future<void> _saveConfig() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('business_config', json.encode(_config.toJson()));
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error saving config: $e');
      }
    }
  }

  // Update configuration
  Future<void> updateConfig(BusinessConfig newConfig) async {
    _config = newConfig;
    await _saveConfig();
    notifyListeners();
  }

  // Add chat message
  void addChatMessage(ChatMessage message) {
    _chatHistory.add(message);
    notifyListeners();
  }

  // Get AI advisor response based on configuration
  Future<String> getAIResponse(String userQuery) async {
    // Simulate AI response based on business configuration
    await Future.delayed(const Duration(seconds: 1));
    
    final role = _config.financeRole ?? 'Financial Professional';
    final industry = _config.industry ?? 'your industry';
    final country = _config.country ?? 'your country';
    
    return _generateContextualResponse(userQuery, role, industry, country);
  }

  String _generateContextualResponse(String query, String role, String industry, String country) {
    final lowerQuery = query.toLowerCase();
    
    // Check if query is too vague - ask clarifying questions
    if (_isVagueQuery(lowerQuery)) {
      return _askClarifyingQuestion(query, industry, country);
    }
    
    // Financial reporting and standards
    if (lowerQuery.contains('financial reporting') || 
        lowerQuery.contains('reporting standard') ||
        lowerQuery.contains('ifrs') || 
        lowerQuery.contains('gaap') ||
        lowerQuery.contains('accounting standard')) {
      return '''**Financial Reporting Standards Summary:**

For your ${industry} business in ${country}:

**📋 Main Standards:**
• ${country == 'United States' ? 'US GAAP (Generally Accepted Accounting Principles)' : 'IFRS (International Financial Reporting Standards)'}
• Annual audited statements required
• Monthly/quarterly management accounts recommended

**📊 Required Statements:**
1. Balance Sheet (Statement of Financial Position)
2. Income Statement (Profit & Loss)
3. Cash Flow Statement
4. Statement of Changes in Equity
5. Notes to Financial Statements

**⏰ Typical Deadlines:**
• Annual filing: 3-6 months after year-end
• Tax returns: Coordinate with annual statements
• Audit completion: 2-3 months

**🎯 Key Principles:**
✓ Going Concern - Assume business continues
✓ Accrual Basis - Record when earned, not when paid
✓ Consistency - Same methods each year
✓ Materiality - Report significant items

**Industry Note for ${industry}:**
${_getIndustryReportingNote(industry)}

---
💡 **Want more details?** Ask me about:
• "Explain IFRS requirements in detail"
• "What are common reporting mistakes?"
• "How do I prepare for audit?"
• "Industry-specific reporting requirements"
''';
    }
    
    // Tax planning
    if (lowerQuery.contains('tax planning') ||
        lowerQuery.contains('tax strategy') ||
        lowerQuery.contains('reduce tax')) {
      return '''**Tax Planning Summary:**

1. **Primary Accounting Standards**
   ${_config.country == 'United States' ? '• US GAAP - Generally Accepted Accounting Principles' : '• IFRS - International Financial Reporting Standards'}
   • IFRS for SMEs (simplified for small/medium entities)
   • Local country-specific standards for ${_config.country ?? 'your jurisdiction'}

2. **Key Financial Statements Required**
   • Statement of Financial Position (Balance Sheet)
   • Statement of Comprehensive Income (P&L)
   • Statement of Cash Flows
   • Statement of Changes in Equity
   • Notes to Financial Statements

3. **Industry-Specific Reporting for ${_config.industry}**
   ${_getIndustryReportingRequirements()}

4. **Reporting Frequency**
   • Annual audited financial statements (mandatory for most companies)
   • Quarterly management accounts (recommended)
   • Monthly internal reporting for decision-making
   • Tax authority submissions (varies by ${_config.country})

5. **Key Principles to Follow**
   • Going Concern - Assume business continues operating
   • Accrual Basis - Record when earned/incurred, not when paid
   • Consistency - Use same methods year over year
   • Materiality - Report items that affect decisions
   • Fair Presentation - True and fair view of financial position

6. **Common Reporting Challenges in ${_config.industry}**
   • Revenue recognition timing and methods
   • Asset valuation and depreciation
   • Provision and contingent liability estimation
   • Related party transaction disclosure
   • Going concern assessment

7. **Compliance Deadlines for ${_config.country}**
   • Annual filing: Typically 3-6 months after year-end
   • Tax returns: Coordinate with annual financial statements
   • Regulatory submissions: Industry-specific requirements
   • Audit completion: Allow 2-3 months for auditor work

**Recommended Next Steps:**
1. Determine which accounting framework applies to your business
2. Engage qualified accountant/auditor familiar with ${_config.country} requirements
3. Set up accounting system that supports required reporting format
4. Establish month-end close procedures
5. Create reporting calendar with all deadlines''';
    }
    
    if (lowerQuery.contains('cash flow') || lowerQuery.contains('cashflow')) {
      return '''**Cash Flow Management Summary:**

**🔍 Your Situation:**
Current cash position needs monitoring for ${industry} in ${country}.

**💰 Quick Wins (Immediate Actions):**
1. **Speed up collections** - Invoice immediately, follow up at 7 days
2. **Slow down payments** - Pay suppliers on day 30, not day 1
3. **Review inventory** - Reduce slow-moving stock to free cash

**📊 Key Metric to Track:**
**Cash Conversion Cycle** = (Days to collect) + (Days in inventory) - (Days to pay)
→ Goal: Reduce this number

**⚠️ Red Flags to Watch:**
• Cash balance dropping below 1 month of expenses
• Late payments from major customers
• Supplier pressure for faster payment

**🎯 Your Action Plan:**
Week 1: Create 13-week cash forecast
Week 2: Contact slow-paying customers
Week 3: Negotiate payment terms with top 3 suppliers

---
💡 **Need more detail?** Ask:
• "Show me how to build a cash flow forecast"
• "What if I'm running out of cash soon?"
• "How do I calculate cash conversion cycle?"
''';
    }
    
    if (lowerQuery.contains('tax') || lowerQuery.contains('compliance')) {
      return '''**Tax & Compliance Summary for ${country}:**

**📋 Your Main Obligations:**
1. **Corporate Income Tax** - Annual return
2. **VAT/Sales Tax** - Monthly or quarterly filing
3. **Payroll Taxes** - Monthly withholding and remittance
4. **Withholding Tax** - On payments to contractors/suppliers

**⏰ Critical Deadlines (Typical):**
• Monthly: VAT & Payroll (around 15th of next month)
• Quarterly: Estimated tax payments
• Annual: Corporate tax return (3-4 months after year-end)

**💰 Quick Optimization Tips:**
✓ Keep ALL receipts (7-year retention required)
✓ Classify expenses correctly (consult tax advisor)
✓ Use available deductions (depreciation, business expenses)
✓ File on time (penalties are expensive!)

**⚠️ Common Mistakes in ${industry}:**
${_getIndustryTaxNote(industry)}

**🎯 Next Steps:**
1. Set calendar reminders for all deadlines
2. Use accounting software to track deductions
3. Consult local tax advisor for ${country} specifics

---
💡 **Want more?** Ask:
• "What expenses can I deduct?"
• "How do I calculate VAT?"
• "What tax incentives are available?"
''';
    }
    
    if (lowerQuery.contains('profitability') || lowerQuery.contains('margin') || lowerQuery.contains('profit')) {
      return '''**Profitability Improvement Summary:**

**📊 Key Margins to Track:**
• **Gross Margin** = (Revenue - Cost of Goods) / Revenue
• **Net Margin** = Net Profit / Revenue × 100%

**Typical ${industry} Margins:**
${_getIndustryMarginBenchmark(industry)}

**🎯 Quick Ways to Improve:**

**Option 1: Increase Prices** (Fastest)
→ Test 5-10% price increase on new customers
→ Most businesses undercharge

**Option 2: Reduce Costs** (Most Common)
→ Negotiate with top 3 suppliers (10% savings possible)
→ Reduce waste/inefficiency
→ Automate repetitive tasks

**Option 3: Better Product Mix** (Strategic)
→ Focus on high-margin products/services
→ Upsell existing customers
→ Drop low-margin offerings

**💡 Calculate Your Margin:**
Last month revenue: _____
Last month costs: _____
**Your margin: (_____- _____) / _____ = ____%**

---
💡 **Next?** Ask:
• "How do I price my products?"
• "Where can I cut costs?"
• "What are good margins for my industry?"
''';
    }
    
    if (lowerQuery.contains('budget') || lowerQuery.contains('forecast')) {
      return '''**Budgeting & Forecasting Summary:**

**📋 Simple Budget Process:**

**Step 1: Revenue Forecast**
→ Start with last year's revenue
→ Adjust for growth/decline (realistic estimate)
→ Break down by month (seasonal patterns)

**Step 2: Cost Budget**
→ Fixed costs: Rent, salaries, insurance (same monthly)
→ Variable costs: Materials, commissions (% of revenue)

**Step 3: Monthly Review**
→ Compare actual vs budget
→ Explain big differences (>10%)
→ Adjust forecast monthly

**📊 For ${industry} Business:**
${_getIndustryBudgetNote(industry)}

**⚠️ Common Mistakes:**
✗ Too optimistic on revenue
✗ Forgetting seasonal patterns
✗ Not reviewing monthly
✗ No contingency buffer (add 5-10%)

**🎯 Quick Action:**
Create simple spreadsheet:
• Column A: Budget
• Column B: Actual
• Column C: Difference
• Update monthly

---
💡 **Need help?** Ask:
• "Show me a budget template"
• "How do I forecast revenue?"
• "What if actuals differ from budget?"
''';
    }
    
    if (lowerQuery.contains('startup') || lowerQuery.contains('new business')) {
      return '''**Startup Financial Setup Summary:**
   - Build expense budgets by department
   - Include capital expenditure plans
   - Set aside contingency (5-10% of total)

2. **Monthly Budget Review**
   - Compare actual vs. budget (variance analysis)
   - Explain material variances (>10%)
   - Update rolling forecast based on actuals
   - Adjust spending if revenue falls short

3. **Forecasting Best Practices**
   - Use 12-month rolling forecast
   - Update monthly with latest data
   - Include multiple scenarios
   - Link to strategic objectives''';
    }
    
    if (lowerQuery.contains('startup') || lowerQuery.contains('new business')) {
      return '''**Startup Financial Setup:**

1. **Essential First Steps**
   - Register business and obtain tax ID
   - Open dedicated business bank account
   - Set up accounting system (cloud-based recommended)
   - Create chart of accounts for your industry

2. **Financial Controls**
   - Separate business and personal finances
   - Implement expense approval process
   - Set up invoicing system with clear payment terms
   - Track all receipts (7-year retention)

3. **Key Metrics to Monitor**
   - Monthly revenue and growth rate
   - Cash burn rate and runway
   - Customer acquisition cost
   - Gross margin by product/service
   
4. **When to Hire Professional Help**
   - Revenue exceeds \$500K annually
   - Seeking investment or loans
   - Complex tax situations
   - Spending >10 hours/month on bookkeeping''';
    }
    
    // Investment and funding
    if (lowerQuery.contains('investment') || 
        lowerQuery.contains('investor') || 
        lowerQuery.contains('funding') ||
        lowerQuery.contains('raise capital')) {
      return '''**Investment & Funding Summary:**

**💰 Funding Options:**
• Angel Investors: \$25K-\$500K
• Venture Capital: \$2M+ for growth stage
• Bank Loans: Lower cost but requires collateral
• Grants: Check ${country} government programs

**📊 What Investors Want to See:**
1. **Last 2 years financials** (audited if possible)
2. **3-year projections** (revenue, expenses, cash)
3. **Unit economics** - How much to get/keep customers
4. **Growth rate** - MoM and YoY revenue growth
5. **Path to profit** - When will you break even?

**🎯 Key Metrics for ${industry}:**
${_getInvestorMetrics(industry)}

**⚠️ Before Approaching Investors:**
✓ Have at least 12 months of financial history
✓ Know your numbers cold (revenue, burn rate, runway)
✓ Clear story: Problem → Solution → Market → Traction
✓ Be realistic (don't overinflate projections)

---
💡 **Need more?** Ask:
• "How do I value my company?"
• "What questions will investors ask?"
• "Show me investor pitch financials"
''';
    }

    // Payroll and HR financial matters
    if (lowerQuery.contains('payroll') || 
        lowerQuery.contains('salary') || 
        lowerQuery.contains('compensation') ||
        lowerQuery.contains('employee cost')) {
      return '''**Payroll & Compensation Management:**

1. **Payroll Components in ${_config.country}**
   • Gross salary/wages
   • Income tax withholding (PAYE)
   • Social security contributions (employer + employee)
   • Pension/retirement contributions
   • Health insurance deductions
   • Other benefits and allowances

2. **Employer Cost Calculation**
   • Base salary: 100%
   • Employer social security: typically 10-15%
   • Benefits (health, pension): typically 5-10%
   • **Total employer cost: 115-125% of base salary**

3. **Payroll Compliance for ${_config.country}**
   • Monthly payroll tax remittance deadlines
   • Annual tax reconciliation and employee certificates
   • Social security registration for all employees
   • Minimum wage compliance verification
   • Overtime and leave pay regulations
   • Termination and severance requirements

4. **Payroll Accounting**
   • Record gross salaries as expense
   • Track employer contributions separately
   • Account for payroll taxes payable
   • Reconcile payroll to general ledger monthly
   • Maintain employee earning records (7 years)

5. **Cost Optimization Strategies**
   • Benchmark salaries against ${_config.industry} standards
   • Performance-based compensation structures
   • Outsource payroll processing to reduce admin
   • Review benefit plans for cost-effectiveness
   • Consider contractor vs. employee classification''';
    }

    // Financial metrics and KPIs
    if (lowerQuery.contains('metric') || 
        lowerQuery.contains('kpi') || 
        lowerQuery.contains('performance') ||
        lowerQuery.contains('dashboard')) {
      return '''**Financial Metrics & KPIs for ${_config.industry}:**

1. **Profitability Metrics**
   • Gross Profit Margin = (Revenue - COGS) / Revenue
   • Operating Profit Margin = EBIT / Revenue
   • Net Profit Margin = Net Income / Revenue
   • EBITDA Margin = EBITDA / Revenue
   • Return on Assets (ROA) = Net Income / Total Assets
   • Return on Equity (ROE) = Net Income / Shareholders Equity

2. **Liquidity Metrics**
   • Current Ratio = Current Assets / Current Liabilities (target >1.5)
   • Quick Ratio = (Current Assets - Inventory) / Current Liabilities
   • Cash Ratio = Cash / Current Liabilities
   • Working Capital = Current Assets - Current Liabilities

3. **Efficiency Metrics**
   • Inventory Turnover = COGS / Average Inventory
   • Days Sales Outstanding (DSO) = (A/R / Revenue) × 365
   • Days Payable Outstanding (DPO) = (A/P / COGS) × 365
   • Cash Conversion Cycle = DSO + DIO - DPO
   • Asset Turnover = Revenue / Total Assets

4. **Growth Metrics**
   • Revenue Growth Rate = (Current - Previous) / Previous × 100%
   • Customer Growth Rate (new customers per period)
   • Market Share = Your Revenue / Total Market Revenue
   • Same-Store Sales Growth (for retail/restaurant)

5. **Industry-Specific KPIs for ${_config.industry}**
   ${_getIndustryKPIs()}

6. **Dashboard Recommendations**
   • Update metrics monthly minimum
   • Compare to prior period and budget
   • Set target ranges and alert thresholds
   • Visualize trends with charts
   • Share with key stakeholders weekly''';
    }

    // Audit and internal controls
    if (lowerQuery.contains('audit') || 
        lowerQuery.contains('internal control') || 
        lowerQuery.contains('fraud') ||
        lowerQuery.contains('compliance check')) {
      return '''**Audit & Internal Controls:**

1. **Types of Audits**
   • External financial audit (annual requirement for many companies)
   • Internal audit (periodic control testing)
   • Tax audit (by revenue authority)
   • Regulatory audit (industry-specific for ${_config.industry})
   • Special purpose audits (due diligence, fraud investigation)

2. **Essential Internal Controls**
   • Segregation of duties (authorize vs. record vs. custody)
   • Approval hierarchies for expenses and payments
   • Bank reconciliations (daily/weekly)
   • Physical inventory counts (periodic)
   • Access controls to systems and data
   • Document retention policies

3. **Audit Preparation Checklist**
   • Complete month-end close for all periods
   • Reconcile all balance sheet accounts
   • Prepare supporting schedules (A/R aging, fixed assets, etc.)
   • Gather contracts, invoices, bank statements
   • Document significant transactions and judgments
   • Review prior year audit findings and resolutions

4. **Common Audit Findings to Avoid**
   • Missing or inadequate supporting documentation
   • Unreconciled accounts or unexplained differences
   • Revenue recognition timing errors
   • Inventory valuation issues
   • Related party transactions not disclosed
   • Weakness in IT controls and access

5. **Fraud Prevention Measures**
   • Mandatory vacation policy for finance staff
   • Surprise cash counts and inventory checks
   • Vendor verification and duplicate payment checks
   • Whistleblower hotline or reporting mechanism
   • Regular review of user access rights
   • Background checks for financial positions

6. **Post-Audit Actions**
   • Implement management letter recommendations
   • Update policies and procedures
   • Train staff on control improvements
   • Schedule follow-up internal audit
   • Communicate results to board/stakeholders''';
    }

    // Cost accounting and pricing
    if (lowerQuery.contains('cost') || 
        lowerQuery.contains('pricing') || 
        lowerQuery.contains('price') ||
        lowerQuery.contains('margin')) {
      return '''**Cost Accounting & Pricing Strategy:**

1. **Cost Classification**
   • **Direct Costs**: Materials, labor directly tied to product
   • **Indirect Costs**: Overhead, admin, facility costs
   • **Variable Costs**: Change with production volume
   • **Fixed Costs**: Remain constant regardless of volume
   • **Semi-Variable**: Partly fixed, partly variable

2. **Cost Calculation Methods**
   • Job Costing (for custom projects)
   • Process Costing (for continuous production)
   • Activity-Based Costing (ABC) - allocate by activities
   • Standard Costing - set predetermined costs
   • Absorption Costing - include all manufacturing costs

3. **Break-Even Analysis**
   • Break-Even Point = Fixed Costs / (Price - Variable Cost per Unit)
   • Target Profit Volume = (Fixed Costs + Target Profit) / Contribution Margin
   • Margin of Safety = Actual Sales - Break-Even Sales

4. **Pricing Strategies for ${_config.industry}**
   • Cost-Plus Pricing: Cost + Desired Margin %
   • Market-Based Pricing: Competitive positioning
   • Value-Based Pricing: Customer perceived value
   • Penetration Pricing: Low initial price to gain share
   • Premium Pricing: High price for quality positioning

5. **Profitability Analysis**
   • Calculate contribution margin per product/service
   • Identify high-margin vs. low-margin offerings
   • Analyze customer profitability (80/20 rule)
   • Review channel profitability (online vs. retail)
   • Assess geographic profitability

6. **Cost Reduction Opportunities**
   • Negotiate volume discounts with suppliers
   • Reduce waste and scrap rates
   • Optimize product mix toward high-margin items
   • Outsource non-core activities
   • Automate repetitive processes
   • Review and eliminate low-value activities''';
    }

    // Financial statements
    if (lowerQuery.contains('balance sheet') || 
        lowerQuery.contains('income statement') || 
        lowerQuery.contains('p&l') ||
        lowerQuery.contains('financial statement') ||
        lowerQuery.contains('profit and loss')) {
      return '''**Financial Statements Guidance:**

1. **Income Statement (P&L) Components**
   • Revenue / Sales
   • Cost of Goods Sold (COGS)
   • **Gross Profit** = Revenue - COGS
   • Operating Expenses (admin, sales, marketing)
   • **Operating Profit (EBIT)** = Gross Profit - OpEx
   • Interest and taxes
   • **Net Profit** = EBIT - Interest - Tax

2. **Balance Sheet Structure**
   **ASSETS**
   • Current: Cash, receivables, inventory, prepayments
   • Non-Current: Property, equipment, intangibles
   
   **LIABILITIES**
   • Current: Payables, short-term loans, accruals
   • Non-Current: Long-term debt, deferred tax
   
   **EQUITY**
   • Share capital
   • Retained earnings
   • **Equation: Assets = Liabilities + Equity**

3. **Cash Flow Statement Categories**
   • **Operating Activities**: Cash from core business
   • **Investing Activities**: Purchase/sale of assets
   • **Financing Activities**: Loans, equity, dividends
   • Net Change in Cash = Sum of all three

4. **Key Ratios from Financial Statements**
   • **Liquidity**: Current Ratio, Quick Ratio
   • **Profitability**: Gross/Net Margin, ROE, ROA
   • **Efficiency**: Asset Turnover, Inventory Turnover
   • **Leverage**: Debt-to-Equity, Interest Coverage

5. **Statement Preparation Best Practices**
   • Use accounting software (not spreadsheets if possible)
   • Reconcile all accounts monthly
   • Review for reasonableness and trends
   • Prepare comparative statements (current vs. prior year)
   • Add notes explaining significant items
   • Have manager/owner review before finalizing

6. **Common Errors to Avoid**
   • Misclassifying revenue vs. liability (deferred revenue)
   • Capitalizing expenses (or vice versa)
   • Incorrect depreciation calculations
   • Missing accruals or prepayments
   • Balance sheet not balancing
   • Cash flow not reconciling to balance sheet''';
    }

    // Working capital
    if (lowerQuery.contains('working capital') || 
        lowerQuery.contains('receivable') || 
        lowerQuery.contains('payable') ||
        lowerQuery.contains('inventory management')) {
      return '''**Working Capital Management:**

1. **Working Capital Components**
   • Working Capital = Current Assets - Current Liabilities
   • Current Assets: Cash, A/R, Inventory, Prepayments
   • Current Liabilities: A/P, Accruals, Short-term debt
   • Target: Positive working capital for operational flexibility

2. **Cash Conversion Cycle (CCC)**
   • Days Inventory Outstanding (DIO) = (Inventory / COGS) × 365
   • Days Sales Outstanding (DSO) = (A/R / Revenue) × 365
   • Days Payable Outstanding (DPO) = (A/P / COGS) × 365
   • **CCC = DIO + DSO - DPO** (shorter is better)

3. **Accounts Receivable Management**
   • Set clear payment terms (Net 30, Net 45)
   • Credit check new customers
   • Send invoices immediately upon delivery
   • Automated payment reminders (7 days before, on due date, 7 days after)
   • Offer early payment discounts (2% if paid in 10 days)
   • Age receivables weekly (0-30, 31-60, 61-90, 90+)
   • Follow up on overdue accounts promptly
   • Consider factoring for immediate cash

4. **Accounts Payable Optimization**
   • Negotiate favorable payment terms (45-60 days)
   • Take advantage of early payment discounts if cost-effective
   • Centralize payment processing
   • Automate payments for efficiency
   • Build strong supplier relationships
   • Avoid late payments (damages relationships and credit)

5. **Inventory Management for ${_config.industry}**
   • Calculate optimal order quantities (EOQ formula)
   • Implement just-in-time (JIT) if feasible
   • Regular stock counts and cycle counting
   • Identify slow-moving and obsolete inventory
   • FIFO or weighted average costing
   • Safety stock levels for critical items
   • Supplier lead time tracking

6. **Working Capital Improvement Tactics**
   • **Reduce DSO**: Faster invoicing, better collections
   • **Reduce DIO**: Improve inventory turnover
   • **Extend DPO**: Negotiate longer payment terms
   • **Target**: Reduce CCC by 10-15 days = significant cash unlock''';
    }

    // Risk management
    if (lowerQuery.contains('risk') || 
        lowerQuery.contains('insurance') || 
        lowerQuery.contains('hedge') ||
        lowerQuery.contains('currency')) {
      return '''**Financial Risk Management:**

1. **Types of Financial Risks**
   • **Liquidity Risk**: Inability to meet short-term obligations
   • **Credit Risk**: Customer/counterparty default
   • **Market Risk**: Currency, interest rate, commodity price fluctuations
   • **Operational Risk**: Process failures, fraud, system outages
   • **Strategic Risk**: Competition, industry disruption, regulation

2. **Currency Risk Management (for ${_config.country})**
   • Identify foreign currency exposures (receivables, payables, loans)
   • Natural hedging: Match currency of revenues and costs
   • Forward contracts: Lock in exchange rates
   • Currency options: Right but not obligation to exchange
   • Diversify currency exposure across markets
   • Invoice in ${_config.currency} when possible

3. **Credit Risk Mitigation**
   • Credit checks on new customers (credit reports, references)
   • Set credit limits based on customer assessment
   • Require deposits for large orders or new customers
   • Diversify customer base (avoid over-reliance on one customer)
   • Credit insurance for major customers
   • Letters of credit for international transactions
   • Regular review of customer creditworthiness

4. **Liquidity Risk Management**
   • Maintain cash reserves (3-6 months operating expenses)
   • Establish credit facilities before you need them
   • Daily/weekly cash flow monitoring
   • 13-week rolling cash forecast
   • Diversify funding sources
   • Stress test liquidity under adverse scenarios

5. **Interest Rate Risk**
   • Assess exposure to variable rate debt
   • Consider fixed-rate financing for stability
   • Interest rate swaps to convert variable to fixed
   • Match debt maturity to asset life
   • Maintain appropriate debt-to-equity ratio

6. **Insurance Coverage for ${_config.industry}**
   • General liability insurance
   • Professional indemnity (E&O)
   • Property and equipment insurance
   • Business interruption insurance
   • Key person insurance (for critical employees)
   • Cyber insurance (data breach, ransomware)
   • Directors and Officers (D&O) insurance
   • Industry-specific coverage requirements

7. **Risk Assessment Process**
   • Identify all material risks to the business
   • Assess likelihood and potential impact
   • Prioritize risks (high/medium/low)
   • Develop mitigation strategies for high risks
   • Assign ownership and monitor regularly
   • Review risk register quarterly with management''';
    }

    // Default general advice
    return '''**Hello! I'm your ${role} advisor for ${industry} in ${country}.**

I can help you with:

**💰 Financial Management:**
• Cash flow analysis and improvement
• Budgeting and forecasting
• Profitability and margin analysis
• Working capital optimization

**📊 Reporting & Compliance:**
• Financial reporting standards
• Tax planning and obligations
• Audit preparation
• Regulatory requirements

**🎯 Strategic Finance:**
• Investment and funding advice
• Financial metrics and KPIs
• Risk management
• Pricing and cost strategies

**💡 Ask me a specific question:**
_"How do I improve cash flow?"_
_"What are my tax obligations?"_
_"Help me prepare financial reports"_
_"I need to raise funding - what do investors look for?"_

What would you like to know?''';
  }

  // Get industry tax note
  String _getIndustryTaxNote(String? industry) {
    switch (industry) {
      case 'Retail':
        return '• Don\'t forget to account for VAT on all sales\n• Inventory purchases are deductible when sold, not when bought';
      case 'Professional Services':
        return '• Service revenue is taxable when earned, not when paid\n• Professional fees and subscriptions are deductible';
      case 'Manufacturing':
        return '• Raw materials are deductible as used in production\n• Depreciation on equipment reduces taxable income';
      case 'Technology':
        return '• R&D costs may qualify for special tax credits\n• Software development costs may be capitalized';
      default:
        return '• All business expenses must be properly documented\n• Personal and business expenses must be separated';
    }
  }

  // Get industry margin benchmark
  String _getIndustryMarginBenchmark(String? industry) {
    switch (industry) {
      case 'Retail':
        return 'Typical gross margin: 30-50%, Net margin: 2-5%';
      case 'Manufacturing':
        return 'Typical gross margin: 25-40%, Net margin: 5-10%';
      case 'Technology':
        return 'Typical gross margin: 70-85%, Net margin: 15-25%';
      case 'Professional Services':
        return 'Typical gross margin: 50-70%, Net margin: 10-20%';
      case 'Hospitality':
        return 'Typical gross margin: 60-70%, Net margin: 10-15%';
      case 'Healthcare':
        return 'Typical gross margin: 40-60%, Net margin: 8-15%';
      default:
        return 'Varies by industry - track your trend over time';
    }
  }

  // Get industry budget note
  String _getIndustryBudgetNote(String? industry) {
    switch (industry) {
      case 'Retail':
        return '**Key consideration:** Seasonal peaks (holidays) and inventory cycles affect cash needs.';
      case 'Hospitality':
        return '**Key consideration:** High seasonality - budget conservatively for low seasons.';
      case 'Manufacturing':
        return '**Key consideration:** Raw material costs fluctuate - build in price flexibility.';
      case 'Technology':
        return '**Key consideration:** Customer acquisition cost and churn rate drive growth budget.';
      default:
        return '**Key consideration:** Build in 10% buffer for unexpected expenses.';
    }
  }

  // Get investor metrics for industry
  String _getInvestorMetrics(String? industry) {
    switch (industry) {
      case 'Technology':
        return '• Monthly Recurring Revenue (MRR) growth\n• Customer Acquisition Cost (CAC) vs Lifetime Value (LTV)\n• Churn rate <5% monthly\n• Gross margins >70%';
      case 'Retail':
        return '• Same-store sales growth\n• Inventory turnover ratio\n• Gross margins 30-50%\n• Customer retention rate';
      case 'Manufacturing':
        return '• Production efficiency and capacity utilization\n• Gross margins 25-40%\n• Order backlog and pipeline\n• Unit economics per product';
      case 'Professional Services':
        return '• Utilization rate (billable hours %)\n• Revenue per employee\n• Client retention and expansion\n• Gross margins 50-70%';
      default:
        return '• Revenue growth rate (MoM and YoY)\n• Gross and net profit margins\n• Cash burn rate and runway\n• Customer metrics (acquisition, retention)';
    }
  }

  // Check if query is too vague
  bool _isVagueQuery(String query) {
    final vaguePatterns = [
      'help',
      'advice',
      'guidance',
      'what should i do',
      'how do i',
      'tell me about',
    ];
    
    // If query is very short or contains vague words without specifics
    if (query.length < 15) return true;
    
    // Check if it's a general hello or greeting
    if (query.contains('hello') || query.contains('hi ') || query == 'hi') {
      return true;
    }
    
    return false;
  }

  // Ask clarifying questions
  String _askClarifyingQuestion(String query, String industry, String country) {
    return '''Hello! I'm your AI Financial Advisor specializing in **${industry}** businesses in **${country}**.

To give you the most relevant advice, I need a bit more context.

**📋 What would you like help with?**

**Common Topics:**
• **Financial Reporting** - Standards, statements, compliance
• **Tax Planning** - Obligations, optimization, deadlines
• **Cash Flow** - Management, forecasting, improvement
• **Profitability** - Margins, pricing, cost reduction
• **Budgeting** - Planning, forecasting, variance analysis
• **Investment** - Funding, investor prep, valuation
• **Payroll** - Compliance, calculations, optimization
• **Audit Prep** - Requirements, documentation, controls
• **Risk Management** - Currency, credit, liquidity risks
• **Financial Metrics** - KPIs, dashboards, tracking

**💬 Ask me a specific question like:**
_"What are my tax obligations in ${country}?"_
_"How do I improve cash flow?"_
_"What financial reports do I need?"_
_"Help me prepare for investors"_

What would you like to know?''';
  }

  // Get concise industry reporting note
  String _getIndustryReportingNote(String? industry) {
    switch (industry) {
      case 'Insurance':
        return 'Must report solvency margins, claims reserves, and premium revenue breakdowns.';
      case 'Healthcare':
        return 'Track patient revenue by payor, A/R aging, and regulatory compliance documentation.';
      case 'Manufacturing':
        return 'Report inventory by stage (raw/WIP/finished), COGS breakdown, and production metrics.';
      case 'Technology':
        return 'Focus on revenue recognition (subscriptions/licenses), deferred revenue, and R&D capitalization.';
      case 'Retail':
        return 'Track inventory turnover, same-store sales, shrinkage, and multi-channel breakdown.';
      case 'Hospitality':
        return 'Report RevPAR, occupancy rates, F&B costs, and seasonal performance.';
      default:
        return 'Standard financial statements with industry-appropriate breakdowns and disclosures.';
    }
  }

  // Get industry-specific reporting requirements
  String _getIndustryReportingRequirements() {
    switch (_config.industry) {
      case 'Insurance':
        return '''   • Solvency margin calculations and regulatory capital
   • Claims reserves (IBNR - Incurred But Not Reported)
   • Premium revenue recognition (earned vs. unearned)
   • Investment portfolio disclosure and fair value
   • Reinsurance arrangements and recoveries''';
      case 'Healthcare':
        return '''   • Patient revenue by payor type (insurance, self-pay)
   • Accounts receivable aging and collectibility
   • Pharmaceutical inventory controls
   • Grant and research funding tracking
   • Regulatory compliance with health authorities''';
      case 'Manufacturing':
        return '''   • Inventory valuation (raw materials, WIP, finished goods)
   • Cost of goods sold breakdown and variance analysis
   • Fixed asset depreciation schedules
   • Production volume and capacity utilization
   • Supplier concentration risks''';
      case 'Technology':
        return '''   • Revenue recognition (licenses, subscriptions, services)
   • Deferred revenue and contract liabilities
   • R&D capitalization vs. expense decisions
   • Stock-based compensation accounting
   • Customer concentration analysis''';
      case 'Retail':
        return '''   • Inventory turnover and shrinkage reporting
   • Same-store sales comparisons
   • Multi-channel revenue breakdown
   • Returns and refund provisions
   • Lease accounting for store locations''';
      default:
        return '''   • Revenue recognition policies specific to your business model
   • Asset valuations and depreciation methods
   • Provisions and contingent liabilities
   • Related party transactions
   • Segment reporting if multiple business lines''';
    }
  }

  // Get industry-specific KPIs
  String _getIndustryKPIs() {
    switch (_config.industry) {
      case 'Insurance':
        return '''   • Combined Ratio = (Loss Ratio + Expense Ratio)
   • Loss Ratio = Claims / Premium Revenue
   • Premium Growth Rate
   • Policy Retention Rate
   • Claims Settlement Time''';
      case 'Healthcare':
        return '''   • Revenue Per Patient Visit
   • Patient Satisfaction Scores
   • Bed Occupancy Rate (hospitals)
   • Average Length of Stay
   • Medical Supply Cost as % of Revenue''';
      case 'Manufacturing':
        return '''   • Manufacturing Efficiency (OEE - Overall Equipment Effectiveness)
   • Scrap/Waste Rate
   • Labor Cost per Unit
   • Capacity Utilization %
   • Order Fulfillment Time''';
      case 'Technology':
        return '''   • Monthly Recurring Revenue (MRR)
   • Customer Acquisition Cost (CAC)
   • Lifetime Value (LTV)
   • Churn Rate
   • Net Revenue Retention''';
      case 'Retail':
        return '''   • Sales Per Square Foot
   • Inventory Turnover Ratio
   • Gross Margin Return on Investment (GMROI)
   • Conversion Rate (visitors to buyers)
   • Average Transaction Value''';
      case 'Hospitality':
        return '''   • Revenue Per Available Room (RevPAR)
   • Average Daily Rate (ADR)
   • Occupancy Rate
   • Food & Beverage Cost %
   • Guest Satisfaction Score''';
      default:
        return '''   • Customer Lifetime Value
   • Customer Acquisition Cost
   • Revenue per Employee
   • Operating Expense Ratio
   • Net Promoter Score (NPS)''';
    }
  }

  // Clear chat history
  void clearChatHistory() {
    _chatHistory.clear();
    notifyListeners();
  }

  // Reset configuration
  Future<void> resetConfig() async {
    _config = BusinessConfig();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('business_config');
    _chatHistory.clear();
    notifyListeners();
  }
}
