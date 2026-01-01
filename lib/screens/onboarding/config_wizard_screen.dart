import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/business_config.dart';
import '../../providers/business_provider.dart';
import '../../constants/business_data.dart';
import '../../theme/app_theme.dart';
import '../home/home_screen.dart';

class ConfigWizardScreen extends StatefulWidget {
  const ConfigWizardScreen({super.key});

  @override
  State<ConfigWizardScreen> createState() => _ConfigWizardScreenState();
}

class _ConfigWizardScreenState extends State<ConfigWizardScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  
  String? _selectedCountry;
  String? _selectedIndustry;
  String? _selectedCompanySize;
  String? _selectedBusinessStage;
  String? _selectedFinanceRole;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 4) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeSetup();
    }
  }

  void _previousPage() {
    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _completeSetup() async {
    if (_selectedCountry == null ||
        _selectedIndustry == null ||
        _selectedCompanySize == null ||
        _selectedBusinessStage == null ||
        _selectedFinanceRole == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please complete all configuration steps')),
      );
      return;
    }

    final countryData = BusinessData.countries[_selectedCountry]!;
    final config = BusinessConfig(
      country: _selectedCountry,
      countryCode: countryData['code'],
      currency: countryData['currency'],
      industry: _selectedIndustry,
      companySize: _selectedCompanySize,
      businessStage: _selectedBusinessStage,
      financeRole: _selectedFinanceRole,
      isConfigured: true,
    );

    await context.read<BusinessProvider>().updateConfig(config);

    if (!mounted) return;
    
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Business Setup'),
        leading: _currentPage > 0
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: _previousPage,
              )
            : null,
      ),
      body: Column(
        children: [
          // Progress indicator
          LinearProgressIndicator(
            value: (_currentPage + 1) / 5,
            backgroundColor: AppTheme.divider,
            valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
          ),
          
          // Pages
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (page) {
                setState(() {
                  _currentPage = page;
                });
              },
              children: [
                _buildCountryPage(),
                _buildIndustryPage(),
                _buildCompanySizePage(),
                _buildBusinessStagePage(),
                _buildFinanceRolePage(),
              ],
            ),
          ),
          
          // Navigation buttons
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                if (_currentPage > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _previousPage,
                      child: const Text('Back'),
                    ),
                  ),
                if (_currentPage > 0) const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _canProceed() ? _nextPage : null,
                    child: Text(_currentPage == 4 ? 'Complete Setup' : 'Continue'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  bool _canProceed() {
    switch (_currentPage) {
      case 0:
        return _selectedCountry != null;
      case 1:
        return _selectedIndustry != null;
      case 2:
        return _selectedCompanySize != null;
      case 3:
        return _selectedBusinessStage != null;
      case 4:
        return _selectedFinanceRole != null;
      default:
        return false;
    }
  }

  Widget _buildCountryPage() {
    return _buildSelectionPage(
      title: 'Select Your Country',
      subtitle: 'Where is your business located?',
      icon: Icons.public,
      items: BusinessData.countries.keys.toList(),
      selectedValue: _selectedCountry,
      onSelect: (value) {
        setState(() {
          _selectedCountry = value;
        });
      },
      getSubtitle: (country) {
        final data = BusinessData.countries[country]!;
        return '${data['code']} • ${data['currency']}';
      },
    );
  }

  Widget _buildIndustryPage() {
    return _buildSelectionPage(
      title: 'Select Your Industry',
      subtitle: 'What sector does your business operate in?',
      icon: Icons.business,
      items: BusinessData.industries.keys.toList(),
      selectedValue: _selectedIndustry,
      onSelect: (value) {
        setState(() {
          _selectedIndustry = value;
        });
      },
      getSubtitle: (industry) => BusinessData.industries[industry]!,
    );
  }

  Widget _buildCompanySizePage() {
    return _buildSelectionPage(
      title: 'Company Size',
      subtitle: 'How large is your organization?',
      icon: Icons.groups,
      items: BusinessData.companySizes.keys.toList(),
      selectedValue: _selectedCompanySize,
      onSelect: (value) {
        setState(() {
          _selectedCompanySize = value;
        });
      },
      getSubtitle: (size) => BusinessData.companySizes[size]!,
    );
  }

  Widget _buildBusinessStagePage() {
    return _buildSelectionPage(
      title: 'Business Stage',
      subtitle: 'What stage is your business at?',
      icon: Icons.trending_up,
      items: BusinessData.businessStages.keys.toList(),
      selectedValue: _selectedBusinessStage,
      onSelect: (value) {
        setState(() {
          _selectedBusinessStage = value;
        });
      },
      getSubtitle: (stage) => BusinessData.businessStages[stage]!,
    );
  }

  Widget _buildFinanceRolePage() {
    return _buildSelectionPage(
      title: 'Finance Role Needed',
      subtitle: 'What level of financial expertise do you need?',
      icon: Icons.psychology,
      items: BusinessData.getAllFinanceRoles(),
      selectedValue: _selectedFinanceRole,
      onSelect: (value) {
        setState(() {
          _selectedFinanceRole = value;
        });
      },
      getSubtitle: (role) => BusinessData.getRoleDescription(role),
    );
  }

  Widget _buildSelectionPage({
    required String title,
    required String subtitle,
    required IconData icon,
    required List<String> items,
    required String? selectedValue,
    required Function(String) onSelect,
    required String Function(String) getSubtitle,
  }) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppTheme.primaryBlue, size: 32),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Selection list
          ...items.map((item) {
            final isSelected = selectedValue == item;
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              elevation: isSelected ? 4 : 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: isSelected ? AppTheme.primaryBlue : Colors.transparent,
                  width: 2,
                ),
              ),
              child: InkWell(
                onTap: () => onSelect(item),
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: isSelected ? AppTheme.primaryBlue : AppTheme.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              getSubtitle(item),
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check_circle,
                          color: AppTheme.primaryBlue,
                          size: 24,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
