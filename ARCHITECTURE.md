# Finance Advisor Pro - Architecture Documentation

## 🏗️ System Architecture

### High-Level Overview

```
┌─────────────────────────────────────────────────────────┐
│                     Flutter Web/Mobile                   │
├─────────────────────────────────────────────────────────┤
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌─────────┐ │
│  │Dashboard │  │ AI Chat  │  │Documents│  │Settings │ │
│  └────┬─────┘  └────┬─────┘  └────┬────┘  └────┬────┘ │
│       │             │              │             │      │
│  ┌────┴─────────────┴──────────────┴─────────────┴───┐ │
│  │           Business Provider (State)                │ │
│  └────┬─────────────┬──────────────┬─────────────┬───┘ │
│       │             │              │             │      │
│  ┌────┴────┐  ┌─────┴─────┐  ┌────┴────┐  ┌────┴────┐ │
│  │ Config  │  │AI Service │  │ Storage │  │Analytics│ │
│  │ Model   │  │  (TBD)    │  │SharedPrf│  │  (TBD)  │ │
│  └─────────┘  └───────────┘  └─────────┘  └─────────┘ │
└─────────────────────────────────────────────────────────┘
                          │
                          │ (Future Integration)
                          ▼
┌─────────────────────────────────────────────────────────┐
│                  Backend Services (Planned)              │
├─────────────────────────────────────────────────────────┤
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌─────────┐ │
│  │Firebase  │  │  OpenAI  │  │QuickBooks│  │Currency │ │
│  │Auth+DB   │  │   API    │  │   API    │  │   API   │ │
│  └──────────┘  └──────────┘  └──────────┘  └─────────┘ │
└─────────────────────────────────────────────────────────┘
```

---

## 📱 Frontend Architecture

### Layer Structure

```
┌─────────────────────────────────────┐
│         Presentation Layer          │
│  (Screens, Widgets, UI Components)  │
└────────────────┬────────────────────┘
                 │
┌────────────────▼────────────────────┐
│         Business Logic Layer        │
│    (Providers, State Management)    │
└────────────────┬────────────────────┘
                 │
┌────────────────▼────────────────────┐
│          Data Layer                 │
│  (Models, Storage, API Clients)     │
└─────────────────────────────────────┘
```

### State Management (Provider Pattern)

**BusinessProvider** - Central state container:
- Manages `BusinessConfig` (user configuration)
- Handles AI chat interactions
- Stores chat history
- Persists data to SharedPreferences

**Flow**:
1. User interacts with UI (Screen/Widget)
2. Widget calls Provider method
3. Provider updates state
4. Provider calls `notifyListeners()`
5. UI rebuilds with new data

---

## 📊 Data Flow

### Onboarding Flow

```
User Opens App
      │
      ▼
Check SharedPreferences
      │
      ├─── Has Config? ───► Navigate to Main App
      │
      └─── No Config ─────► Show Onboarding Wizard
                                    │
                            ┌───────┴────────┐
                            │  Step 1: Country
                            ├────────────────┤
                            │  Step 2: Industry
                            ├────────────────┤
                            │  Step 3: Size
                            ├────────────────┤
                            │  Step 4: Stage
                            ├────────────────┤
                            │  Step 5: Role
                            └───────┬────────┘
                                    │
                            Save to SharedPreferences
                                    │
                            Navigate to Main App
```

### AI Chat Flow

```
User Types Question
      │
      ▼
BusinessProvider.getAIResponse()
      │
      ├─── Keyword Detection
      │    (cash flow, tax, audit, etc.)
      │
      ├─── Context Building
      │    (country, industry, role)
      │
      ├─── Response Generation
      │    (Template + Variables)
      │
      └─── Add to Chat History
                │
                ▼
        Update UI via notifyListeners()
                │
                ▼
        Display Response in Chat
```

### Data Persistence Flow

```
BusinessProvider State
      │
      ├─── Configuration Changes
      │         │
      │         ▼
      │    Save to SharedPreferences
      │    (Key: 'business_config')
      │
      └─── Chat History
                │
                ▼
        Stored in Memory (Ephemeral)
        TODO: Persist to Firebase
```

---

## 🗂️ File Organization

### Directory Structure

```
lib/
├── main.dart                      # App entry point
├── models/                        # Data models
│   ├── business_config.dart       # User configuration
│   └── financial_metric.dart      # Metric data structure
├── providers/                     # State management
│   └── business_provider.dart     # Central state container
├── screens/                       # UI screens
│   ├── onboarding/
│   │   └── onboarding_wizard.dart # 5-step setup
│   ├── advisor/
│   │   └── ai_advisor_tab.dart    # AI chat interface
│   ├── dashboard/
│   │   └── dashboard_tab.dart     # Metrics display
│   ├── documents/
│   │   └── documents_tab.dart     # Document upload (stub)
│   └── settings/
│       └── settings_tab.dart      # Settings page
├── theme/
│   └── app_theme.dart             # Material Design theme
└── utils/                         # (Future) Helper functions
```

### Naming Conventions

**Files**: `snake_case.dart`
**Classes**: `PascalCase`
**Variables**: `camelCase`
**Constants**: `UPPER_SNAKE_CASE`
**Private**: `_leadingUnderscore`

---

## 🔧 Component Details

### 1. BusinessConfig Model

**Location**: `lib/models/business_config.dart`

**Properties**:
```dart
String country;        // User's country
String industry;       // Business industry
String companySize;    // Company size category
String businessStage;  // Current business stage
String financeRole;    // User's finance role
String currency;       // Local currency
```

**Methods**:
- `toJson()` - Serialize to JSON
- `fromJson()` - Deserialize from JSON
- `copyWith()` - Create copy with changes

**Persistence**: Stored in SharedPreferences as JSON string

---

### 2. BusinessProvider

**Location**: `lib/providers/business_provider.dart`

**Responsibilities**:
- Manage business configuration
- Handle AI chat interactions
- Store chat history
- Persist/load data

**Key Methods**:
```dart
// Configuration
Future<void> loadConfig()           # Load from storage
Future<void> saveConfig()           # Save to storage
void updateConfig()                 # Update config values
void resetConfig()                  # Reset to defaults

// AI Chat
Future<String> getAIResponse(String query)  # Generate AI response
void addChatMessage()               # Add message to history
void clearChatHistory()             # Clear all messages

// Private Helpers
String _generateContextualResponse()  # Build response based on context
String _getIndustryKPIs()           # Industry-specific KPIs
bool _isVagueQuery()                # Detect generic questions
```

**State Variables**:
```dart
BusinessConfig _config              # User configuration
List<Map<String, dynamic>> _chatHistory  # Chat messages
```

---

### 3. Onboarding Wizard

**Location**: `lib/screens/onboarding/onboarding_wizard.dart`

**Flow**:
1. **Country Selection**: 195+ countries with search
2. **Industry Selection**: 15+ industries
3. **Company Size**: 5 size categories
4. **Business Stage**: 4 lifecycle stages
5. **Finance Role**: 5 role types

**Features**:
- Step progress indicator
- Back/Next navigation
- Form validation
- Auto-save on completion

---

### 4. AI Advisor Tab

**Location**: `lib/screens/advisor/ai_advisor_tab.dart`

**Components**:
- Chat message list (ScrollView)
- Input field (TextField)
- Send button
- Loading indicator

**Message Types**:
- User messages (right-aligned, purple)
- AI responses (left-aligned, white/gray)

**Current Limitation**: Uses keyword matching, not real AI API

---

### 5. Dashboard Tab

**Location**: `lib/screens/dashboard/dashboard_tab.dart`

**Sections**:
- Welcome header with user context
- Financial metrics grid (4 cards)
- Key metrics list

**Metrics Displayed**:
- Total Revenue
- Profit Margin
- Cash Position
- Active Customers

**Current Limitation**: Shows demo data, not real financial data

---

## 🔐 Configuration Variables

### Country List

**Total**: 195+ countries
**Format**: `['United States', 'United Kingdom', 'Canada', ...]`
**Location**: `onboarding_wizard.dart` lines ~50-250

**Usage**: 
- Determines currency
- Affects tax/compliance guidance
- Influences regulatory advice

**Adding New Countries**:
1. Add to country list
2. Add currency mapping
3. Update AI response templates

---

### Industry List

**Total**: 15+ industries
**Format**: `['Technology', 'Healthcare', 'Manufacturing', ...]`
**Location**: `onboarding_wizard.dart` lines ~270-290

**Industries**:
1. Technology & Software
2. Healthcare & Life Sciences
3. Manufacturing & Industrial
4. Retail & E-commerce
5. Financial Services
6. Professional Services
7. Hospitality & Tourism
8. Real Estate & Construction
9. Transportation & Logistics
10. Energy & Utilities
11. Agriculture & Food
12. Education & Training
13. Media & Entertainment
14. Non-profit & Government
15. Insurance

**Adding New Industries**:
1. Add to industry list
2. Create industry-specific KPI template in `_getIndustryKPIs()`
3. Update AI response context

---

### Company Size Categories

**Options**:
1. Micro Business (1-10 employees)
2. Small Business (10-50 employees)
3. Medium Business (50-250 employees)
4. Large Business (250-1000 employees)
5. Enterprise (1000+ employees)

**Usage**: Tailors advice complexity and resource availability

---

### Business Stage Categories

**Options**:
1. Startup (Pre-revenue or early revenue)
2. Growth (Scaling operations)
3. Mature (Established, stable)
4. Transformation (Restructuring)

**Usage**: Determines strategic priorities

---

### Finance Role Types

**Options**:
1. CFO / Finance Director
2. Controller / Finance Manager
3. Finance Manager / Accountant
4. Accounting Clerk / Bookkeeper
5. Business Owner

**Usage**: Adjusts technical depth of advice

---

## 🎨 UI Theme Configuration

**Location**: `lib/theme/app_theme.dart`

**Color Palette**:
```dart
Primary: Purple (#9C27B0)
Secondary: Pink (#E91E63)
Background: White (#FFFFFF)
Surface: Light Gray (#F5F5F5)
Error: Red (#F44336)
```

**Typography**:
- Display: Large, bold headlines
- Headline: Medium, semi-bold
- Title: Small, medium weight
- Body: Regular text
- Label: Small labels/buttons

**Components**:
- Card: Elevated with rounded corners
- Button: Filled, outlined, text variants
- Input: Outlined with focus states
- AppBar: Gradient background

---

## 🚀 API Integration (Planned)

### OpenAI Integration

**Purpose**: Real AI-powered financial advice

**Implementation**:
```dart
// lib/services/openai_service.dart
class OpenAIService {
  static Future<String> getAdvice(String query, BusinessConfig config) async {
    final response = await http.post(
      Uri.parse('https://api.openai.com/v1/chat/completions'),
      headers: {
        'Authorization': 'Bearer ${Env.openAiApiKey}',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'model': 'gpt-4',
        'messages': [
          {'role': 'system', 'content': _buildSystemPrompt(config)},
          {'role': 'user', 'content': query}
        ],
      }),
    );
    
    return jsonDecode(response.body)['choices'][0]['message']['content'];
  }
  
  static String _buildSystemPrompt(BusinessConfig config) {
    return '''
You are an expert financial advisor for ${config.country}.
Industry: ${config.industry}
Company Size: ${config.companySize}
Business Stage: ${config.businessStage}
User Role: ${config.financeRole}

Provide detailed, actionable financial advice tailored to this context.
''';
  }
}
```

**Usage in BusinessProvider**:
```dart
Future<String> getAIResponse(String query) async {
  try {
    return await OpenAIService.getAdvice(query, _config);
  } catch (e) {
    return 'Sorry, I encountered an error. Please try again.';
  }
}
```

---

### Firebase Integration

**Services Needed**:
1. **Authentication**: User login/signup
2. **Firestore**: Cloud data storage
3. **Storage**: Document uploads
4. **Functions**: Backend processing

**Schema**:
```
users/
  {userId}/
    profile: { name, email, country, industry, ... }
    chats/
      {chatId}/
        messages: [ { role, content, timestamp }, ... ]
    documents/
      {docId}/
        name, url, uploadDate, analysis: { ... }
```

---

## 🧪 Testing Strategy

### Unit Tests

**Coverage Target**: 80%+

**Example**:
```dart
// test/providers/business_provider_test.dart
void main() {
  group('BusinessProvider', () {
    test('should load config from storage', () async {
      final provider = BusinessProvider();
      await provider.loadConfig();
      
      expect(provider.config, isNotNull);
    });
    
    test('should generate contextual response', () {
      final provider = BusinessProvider();
      final response = provider.getAIResponse('cash flow help');
      
      expect(response, contains('cash flow'));
    });
  });
}
```

### Widget Tests

**Coverage Target**: 70%+

**Example**:
```dart
// test/screens/dashboard_test.dart
void main() {
  testWidgets('Dashboard displays metrics', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider(
          create: (_) => BusinessProvider(),
          child: DashboardTab(),
        ),
      ),
    );
    
    expect(find.text('Financial Metrics'), findsOneWidget);
    expect(find.byType(Card), findsNWidgets(4));
  });
}
```

### Integration Tests

**Test Flows**:
1. Complete onboarding wizard
2. Ask AI question and get response
3. Navigate between tabs
4. Save and load configuration

---

## 📈 Performance Considerations

### Current Performance

**Metrics**:
- First paint: <1s (web)
- Time to interactive: <2s (web)
- Bundle size: ~2MB (web)
- Memory usage: ~50MB (mobile)

**Optimizations Applied**:
- Tree-shaken icons
- Lazy loading of screens
- Efficient state management
- Minimal rebuilds

### Future Optimizations

**TODO**:
- [ ] Implement pagination for chat history
- [ ] Cache API responses
- [ ] Optimize image assets
- [ ] Code splitting for web
- [ ] Implement service worker for PWA

---

## 🔍 Monitoring & Analytics

### Planned Analytics

**Events to Track**:
- User onboarding completion
- AI questions asked (by category)
- Feature usage (dashboard, documents, settings)
- Error occurrences
- Session duration
- User retention

**Tools**:
- Firebase Analytics
- Google Analytics 4
- Crashlytics for error tracking

---

## 🚨 Error Handling

### Current Strategy

**Pattern**:
```dart
try {
  // Operation
} catch (e) {
  // Log error
  if (kDebugMode) {
    debugPrint('Error: $e');
  }
  // Show user-friendly message
  return 'An error occurred. Please try again.';
}
```

### Future Improvements

**TODO**:
- [ ] Centralized error handling service
- [ ] User-facing error messages
- [ ] Error reporting to backend
- [ ] Retry mechanisms for failed operations
- [ ] Offline mode support

---

## 📝 Change Log

### Version 1.0.0-alpha (2026-01-01)

**Completed**:
- ✅ Project structure and setup
- ✅ UI/UX design (Colorful Vibrant style)
- ✅ Onboarding wizard (5 steps)
- ✅ AI advisor framework (keyword-based)
- ✅ Dashboard scaffold with demo data
- ✅ Settings page
- ✅ Local storage implementation
- ✅ Custom app icon

**In Progress**:
- 🔄 AI response improvement
- 🔄 Web preview testing

**Pending**:
- ❌ Real AI API integration
- ❌ Firebase backend
- ❌ Document processing
- ❌ Accounting system integration
- ❌ Production deployment

---

## 🗺️ Technical Roadmap

### Phase 1: MVP Foundation (CURRENT)
- [x] Core architecture
- [x] UI implementation
- [x] Configuration system
- [x] Basic AI framework

### Phase 2: Backend & AI (NEXT)
- [ ] Firebase setup
- [ ] OpenAI API integration
- [ ] User authentication
- [ ] Cloud data persistence

### Phase 3: Advanced Features
- [ ] Document OCR
- [ ] QuickBooks/Xero integration
- [ ] Real financial calculations
- [ ] Report generation

### Phase 4: Scale & Enterprise
- [ ] Multi-tenant support
- [ ] Team collaboration
- [ ] Advanced analytics
- [ ] White-label options

---

**Last Updated**: 2026-01-01
**Version**: 1.0.0-alpha
**Authors**: Finance Advisor Pro Team
