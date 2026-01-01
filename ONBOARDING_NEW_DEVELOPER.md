# New Developer Onboarding Guide

Welcome to the Finance Advisor Pro team! This guide will help you get up to speed quickly.

---

## 📅 Day 1: Environment Setup

### 1. Prerequisites Installation

**Required Software**:
```bash
# Flutter 3.35.4 (EXACT version)
flutter --version
# Should output: Flutter 3.35.4

# Dart 3.9.2
dart --version
# Should output: Dart SDK version: 3.9.2

# Java OpenJDK 17.0.2
java -version
# Should output: openjdk version "17.0.2"

# Git
git --version
```

**If versions don't match**:
- ⚠️ DO NOT proceed with mismatched versions
- Download exact versions from official sources
- Environment is locked for stability

### 2. Clone Repository

```bash
# Clone the repo
git clone <REPO_URL>
cd flutter_app

# Check you're on the right branch
git branch
# Should show: * main or * develop

# Install dependencies
flutter pub get

# Verify setup
flutter doctor -v
# Address any issues shown
```

### 3. Test Run

```bash
# Run on web
flutter run -d chrome

# Or build and serve
flutter build web --release
python3 -m http.server 5060 --directory build/web

# Access at http://localhost:5060
```

### 4. Explore Codebase

**Essential Files** (read in this order):
1. `README.md` - Project overview
2. `ARCHITECTURE.md` - Technical deep dive
3. `CONTRIBUTING.md` - Development guidelines
4. `lib/main.dart` - Entry point
5. `lib/providers/business_provider.dart` - Core logic

**Exercise**: Run the app, complete the onboarding wizard, ask the AI a question.

---

## 📅 Day 2: Understanding the Codebase

### Morning: Architecture Review

**Task**: Read `ARCHITECTURE.md` and answer these questions:
1. What state management pattern is used?
2. Where is user configuration stored?
3. How does the AI advisor currently work?
4. What are the 5 onboarding wizard steps?
5. Which features are complete vs. incomplete?

**Quiz Answers** (check with team lead):
- State Management: Provider pattern
- Storage: SharedPreferences (local)
- AI: Keyword matching + templates (not real AI)
- Onboarding: Country → Industry → Size → Stage → Role
- Complete: UI, config, basic AI; Incomplete: Real AI API, Firebase, documents

### Afternoon: Code Walkthrough

**Exercise 1**: Modify Theme
- Open `lib/theme/app_theme.dart`
- Change primary color to blue (`Colors.blue`)
- Run app and verify change
- Revert back to purple

**Exercise 2**: Add a Configuration Option
- Add a new industry to onboarding wizard
- Industry: "Telecommunications"
- Test the onboarding flow
- Verify it saves/loads correctly

**Exercise 3**: Trace an AI Response
- Set breakpoints in `business_provider.dart`
- Ask a question in AI chat
- Step through the response generation
- Understand how context is used

---

## 📅 Day 3: First Contribution

### Morning: Pick a Starter Task

**Good First Issues** (sorted by difficulty):

1. **Easy**: Documentation improvements
   - Add JSDoc comments to functions
   - Update README with new screenshots
   - Fix typos

2. **Medium**: UI enhancements
   - Add loading spinner to AI chat
   - Improve error messages
   - Add input validation

3. **Medium**: Testing
   - Write unit test for `BusinessConfig`
   - Create widget test for onboarding step
   - Add integration test for settings

4. **Challenging**: Feature additions
   - Add "Export Chat History" button
   - Implement dark mode support
   - Add currency conversion

**Choose ONE task and:**
1. Create feature branch
2. Implement the change
3. Write tests
4. Submit PR

### Afternoon: Code Review Practice

**Task**: Review a past PR (or create a dummy PR)
- Use the code review checklist
- Leave constructive comments
- Suggest improvements

---

## 📅 Day 4: Deep Dive Sessions

### Session 1: State Management (2 hours)

**Topics**:
- Provider pattern fundamentals
- When to use `notifyListeners()`
- Consumer vs. Provider.of()
- State persistence

**Hands-On**:
- Add a new state variable to BusinessProvider
- Create a UI component that uses it
- Implement persistence

### Session 2: AI Integration Strategy (2 hours)

**Topics**:
- Current keyword-based approach
- Limitations and issues
- OpenAI API integration plan
- Prompt engineering best practices

**Exercise**:
- Design the system prompt
- Plan context management
- Discuss error handling
- Estimate API costs

### Session 3: Firebase Architecture (2 hours)

**Topics**:
- Firebase services needed
- Firestore schema design
- Authentication flow
- Security rules

**Exercise**:
- Draft Firestore schema
- Design security rules
- Plan migration from local storage

---

## 📅 Day 5: Team Integration

### Morning: Team Standup

**Prepare to Share**:
- What you learned this week
- Your first contribution status
- Questions or blockers
- What you'll work on next week

### Afternoon: Q&A Session

**Bring Questions About**:
- Codebase unclear parts
- Development workflow
- Tools and processes
- Project roadmap

---

## 🎯 Week 2 Goals

### Technical Mastery

**By end of Week 2, you should be able to**:
- [ ] Navigate the entire codebase confidently
- [ ] Make changes without breaking tests
- [ ] Follow the contribution workflow
- [ ] Review others' pull requests
- [ ] Understand the system architecture

### Contributions

**Target**:
- 3-5 merged PRs (mix of docs, tests, features)
- 2-3 code reviews given
- 1 bug fix
- 1 feature addition (small)

### Knowledge Checks

**Self-Quiz**:
1. Explain the data flow from onboarding to AI chat
2. Where and how is configuration persisted?
3. What are the current limitations of the AI advisor?
4. How would you add a new metric to the dashboard?
5. What needs to happen before production deployment?

---

## 🛠️ Development Environment Setup

### Recommended IDE: VS Code

**Extensions**:
- Flutter (Dart Code)
- Dart
- GitLens
- Error Lens
- Prettier (for markdown)
- TODO Tree

**Settings** (`.vscode/settings.json`):
```json
{
  "dart.flutterSdkPath": "/path/to/flutter",
  "editor.formatOnSave": true,
  "dart.lineLength": 100,
  "editor.rulers": [80, 100],
  "files.trimTrailingWhitespace": true
}
```

### Git Configuration

```bash
# Set your identity
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# Helpful aliases
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.ci commit
git config --global alias.st status
git config --global alias.unstage 'reset HEAD --'
git config --global alias.last 'log -1 HEAD'
```

### Flutter Doctor Setup

```bash
# Run flutter doctor
flutter doctor -v

# Address any issues:
# - Android toolchain (if building Android)
# - Xcode (if building iOS)
# - Chrome (for web development)
# - VS Code (for IDE integration)
```

---

## 📚 Learning Resources

### Flutter Fundamentals

**Official Docs**:
- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Widget Catalog](https://docs.flutter.dev/ui/widgets)

**Video Courses**:
- Flutter YouTube Channel
- Flutter Widget of the Week series
- Flutter in Focus series

**Books**:
- "Flutter Apprentice" (Razeware)
- "Flutter Complete Reference" (Alberto Miola)

### State Management (Provider)

**Resources**:
- [Provider Package Docs](https://pub.dev/packages/provider)
- [Simple App State Management](https://docs.flutter.dev/data-and-backend/state-mgmt/simple)
- [Provider Architecture Tutorial](https://www.youtube.com/results?search_query=flutter+provider+tutorial)

### Testing

**Resources**:
- [Testing Flutter Apps](https://docs.flutter.dev/testing)
- [Widget Testing Guide](https://docs.flutter.dev/cookbook/testing/widget/introduction)
- [Integration Testing](https://docs.flutter.dev/testing/integration-tests)

### Financial Domain Knowledge

**Topics to Understand**:
- Basic accounting principles (P&L, Balance Sheet, Cash Flow)
- Financial metrics (margins, ratios, KPIs)
- Tax and compliance basics
- Industry-specific financial considerations

**Resources**:
- Investopedia (financial terms)
- Khan Academy (accounting courses)
- Industry-specific regulations (as needed)

---

## 🤝 Team Collaboration

### Communication Channels

**Daily Communication**:
- GitHub Issues: Bug reports, feature requests
- Pull Requests: Code discussions
- [Team Chat]: Quick questions
- [Email]: Formal communications

**Meetings**:
- Daily standup: 15 min (What did you do? What will you do? Any blockers?)
- Weekly planning: 1 hour (Review roadmap, assign tasks)
- Bi-weekly retro: 1 hour (What went well? What to improve?)

### Code Review Expectations

**When Reviewing**:
- Be constructive and kind
- Explain the "why" behind suggestions
- Ask questions to understand intent
- Approve when LGTM (Looks Good To Me)
- Request changes if issues found

**When Being Reviewed**:
- Respond to all comments
- Don't take feedback personally
- Ask for clarification if needed
- Make requested changes promptly
- Thank the reviewer

### Best Practices

**DO**:
- ✅ Ask questions when stuck
- ✅ Document your code
- ✅ Write tests for new features
- ✅ Keep PRs small and focused
- ✅ Follow coding standards
- ✅ Update documentation

**DON'T**:
- ❌ Commit without testing
- ❌ Push to main directly
- ❌ Leave TODOs without issues
- ❌ Skip code reviews
- ❌ Ignore linting errors
- ❌ Work in isolation too long

---

## 🎓 Mentorship Program

### Your Mentor

**Responsibilities**:
- Weekly 1-on-1 meetings
- Code review your PRs
- Answer technical questions
- Guide career development

**Your Responsibilities**:
- Come prepared to meetings
- Share progress and blockers
- Ask for help when needed
- Take feedback positively

### Mentorship Timeline

**Month 1**: Onboarding & basics
**Month 2**: Independent contributions
**Month 3**: Take ownership of features
**Month 6**: Mentor new developers

---

## 📊 Success Metrics

### Performance Indicators

**Technical**:
- Code quality (passes linting/analysis)
- Test coverage contribution
- Bug fix rate
- Feature completion rate

**Collaboration**:
- PR review participation
- Documentation contributions
- Team communication
- Knowledge sharing

### 30-60-90 Day Goals

**30 Days**:
- [ ] Complete onboarding
- [ ] Understand codebase
- [ ] 5+ merged PRs
- [ ] 5+ code reviews given

**60 Days**:
- [ ] Own a feature end-to-end
- [ ] Contribute to architecture decisions
- [ ] Help onboard new developer
- [ ] Improve documentation

**90 Days**:
- [ ] Lead a feature initiative
- [ ] Contribute to roadmap planning
- [ ] Present at team meeting
- [ ] Identified as subject matter expert in one area

---

## 🔧 Troubleshooting Common Issues

### Issue: Flutter version mismatch

**Error**: "Your Flutter version is X.X.X, but this project requires 3.35.4"

**Solution**:
```bash
# Use Flutter Version Manager (fvm) or download exact version
# DO NOT update the project to your Flutter version
```

### Issue: Build fails on first run

**Error**: Various dependency errors

**Solution**:
```bash
flutter clean
flutter pub get
flutter pub upgrade --major-versions
flutter run
```

### Issue: Hot reload not working

**Error**: Changes don't reflect

**Solution**:
```bash
# Press 'r' for hot reload
# Press 'R' for hot restart
# Or stop and re-run the app
```

### Issue: Tests failing

**Error**: Test suite errors

**Solution**:
```bash
# Run tests to see specific failures
flutter test

# Fix one test at a time
flutter test test/specific_test.dart

# Ensure all tests pass before PR
```

---

## 🎉 Welcome to the Team!

You're now ready to contribute to Finance Advisor Pro. Remember:

- **Ask questions** - No question is too small
- **Break things** - That's how you learn (but on branches!)
- **Collaborate** - We're a team, help each other
- **Have fun** - We're building something great together!

---

## 📞 Key Contacts

**Project Lead**: [Name/Email]
**Tech Lead**: [Name/Email]
**Your Mentor**: [Name/Email]
**HR Contact**: [Name/Email]

---

**Last Updated**: 2026-01-01

Welcome aboard! 🚀
