# Joi - Mental Health & Wellness App

Joi (pronounced "Joy") is an iOS app designed to help users improve their mental health, reduce stress, and bring joy back into their lives through mood tracking, breathing exercises, journaling, and progress monitoring. Built with modern SwiftUI and featuring beautiful animated mesh gradients, Joi creates a calming, therapeutic experience for mental wellness.

## 🌟 Features

### Core Wellness Tools

- **Mood Tracking**: Monitor your daily emotional state with detailed mood records and insights
- **Breathing Exercises**: Guided breathing sessions for stress relief and relaxation
- **Journaling**: Express your thoughts and feelings with mood-aware journal entries
- **Progress Monitoring**: Track your wellness journey with comprehensive insights and statistics

### User Experience

- **Beautiful UI**: Modern, calming interface with translucent glass-morphism design
- **Animated Backgrounds**: Soothing mesh gradients powered by ColorfulX for therapeutic visual experience
- **Onboarding Flow**: Welcoming introduction for new users
- **Responsive Design**: Adapts seamlessly to different device sizes and orientations

## 🏗️ Architecture

Joi follows the **MVVM (Model-View-ViewModel)** architecture pattern with clean separation of concerns and modern iOS development practices:

### Project Structure

```
Joi/
├── Models/                 # Data models and entities
│   ├── Mood.swift         # Mood enum and related functionality
│   ├── JournalEntry.swift # Journal entry data structure
│   ├── BreathingSession.swift # Breathing session data
│   └── MoodRecord.swift   # Mood tracking records
├── Views/                  # SwiftUI views
│   ├── ContentView.swift  # Main tab-based interface with home dashboard
│   ├── MoodTrackingView.swift # Mood history, insights, and emotional distribution
│   ├── BreathingView.swift # Breathing techniques and session management
│   ├── JournalView.swift  # Journal writing and management interface
│   ├── WellnessProgressView.swift # Progress tracking and achievements
│   ├── OnboardingView.swift # User onboarding experience
│   └── ColorfulXMeshGradient.swift # Beautiful animated background gradients
├── ViewModels/            # Business logic and state management
│   ├── MoodViewModel.swift # Mood tracking and analysis logic
│   ├── JournalViewModel.swift # Journal management and mood correlation
│   ├── BreathingViewModel.swift # Breathing session logic and timing
│   └── ProgressViewModel.swift # Progress tracking and statistics
├── Services/              # Data and external services
│   └── DataManager.swift # Data persistence and management
├── Extensions/            # Swift extensions and utilities
│   └── Color+Extensions.swift # Custom mental health color palette and glass effects
└── Utils/                 # Utility functions and helpers
    └── SharedTypes.swift # Common types and constants
```

### Architecture Principles

- **Separation of Concerns**: Each layer has a specific responsibility
- **Dependency Injection**: ViewModels are injected via environment objects
- **Protocol-Oriented**: Services use protocols for testability
- **Reactive Programming**: Uses Combine framework for data binding
- **Async/Await**: Modern concurrency for data operations
- **State Management**: Efficient state handling with @StateObject and @Published

## 🚀 Getting Started

### Prerequisites

- Xcode 15.0+
- iOS 17.0+
- Swift 5.9+

### Dependencies

- **ColorfulX**: High-performance animated mesh gradients for beautiful backgrounds
  - Added via Swift Package Manager: `https://github.com/Lakr233/ColorfulX.git`

### Installation

1. Clone the repository
2. Open `Joi.xcodeproj` in Xcode
3. Build and run the project

### First Launch Experience

1. **Onboarding**: Beautiful introduction to the app's features
2. **Welcome Dashboard**: Overview of your wellness journey and quick actions
3. **Quick Start**: Begin tracking your mood and wellness immediately

## 🎨 Design System

### Visual Aesthetics

- **Glass-Morphism**: Translucent, frosted glass cards with subtle borders and shadows
- **Animated Backgrounds**: Flowing mesh gradients that create a calming, therapeutic atmosphere
- **Mental Health Colors**: Carefully chosen palette designed to promote calm and positivity

### Color Palette

```swift
// Primary Colors
joyPrimary: Soft lavender (#8B7EC8)
joySecondary: Soft pink (#E8B4CB)
joyBackground: Warm cream (#F7F3E9)

// Mental Health Specific
mentalHealthPrimary: Deep lavender (#6B5B95)
mentalHealthSecondary: Soft blue-grey (#B8D4E3)
mentalHealthAccent: Warm coral (#E8A87C)

// Glass Effects
glassBackground: Translucent white with opacity
glassBorder: Subtle border with transparency
glassShadow: Soft, diffused shadows
```

### Typography & Components

- **Cards**: Rounded translucent containers with subtle shadows
- **Buttons**: Clear call-to-action elements with glass effects
- **Icons**: SF Symbols for consistent iconography
- **Spacing**: Consistent 8pt grid system for harmonious layouts

## 🔧 Technical Details

### Background Animation System

- **ColorfulX Integration**: High-performance mesh gradients using Metal acceleration
- **Custom Presets**: Mental health-focused color combinations
- **Performance Optimized**: 60fps animations with minimal battery impact
- **Adaptive**: Different gradient styles for each main view

### Data Management

- **UserDefaults**: Local data persistence with Codable support
- **State Management**: Efficient state handling with SwiftUI and Combine
- **Memory Management**: Proper use of weak references and lifecycle management

### Performance Features

- **Hardware Acceleration**: Metal-powered background animations
- **Lazy Loading**: Efficient data loading and rendering
- **Smooth Animations**: 60fps performance across all interactions
- **Battery Optimization**: Power-efficient background rendering

## 🧪 Testing & Quality

The app includes:

- **Mock Data Managers**: For testing without real data
- **Sample Data**: Pre-populated content for demonstration
- **Protocol-Based Services**: Easy to mock for unit tests
- **Error Handling**: Graceful fallbacks and user-friendly error messages

## 🔮 Future Enhancements

### Planned Features

- **Cloud Sync**: iCloud integration for data backup and cross-device sync
- **Smart Notifications**: Gentle reminders based on user patterns
- **Community Features**: Anonymous community support and sharing
- **AI Insights**: Machine learning for personalized wellness recommendations
- **Health Integration**: Apple HealthKit integration for comprehensive wellness tracking
- **Widgets**: iOS home screen widgets for quick mood checks and breathing reminders

### Technical Improvements

- **Offline Support**: Enhanced offline functionality
- **Accessibility**: VoiceOver and accessibility improvements
- **Localization**: Multi-language support
- **Dark Mode**: Enhanced dark mode experience

## 🤝 Contributing

We welcome contributions to make Joi even better:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Add tests if applicable
5. Ensure the app builds and runs correctly
6. Submit a pull request

### Development Guidelines

- Follow SwiftUI best practices
- Maintain the calming, therapeutic aesthetic
- Ensure accessibility compliance
- Add appropriate documentation
- Test on multiple device sizes

## 📱 Screenshots

_Add screenshots of the app here showing the beautiful mesh gradients and glass-morphism design_

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **ColorfulX**: Beautiful mesh gradients by [Lakr233](https://github.com/Lakr233/ColorfulX.git)
- **SwiftUI Community**: For continuous framework improvements
- **Mental Health Advocates**: For inspiration and guidance
- **Open Source Community**: For tools and libraries that make development possible

---

## 🌟 **Mental Health Support**

**Important**: Joi is designed to support your mental health journey, but it's not a substitute for professional medical advice. If you're experiencing severe mental health issues, please seek help from a qualified healthcare provider.

**Crisis Resources**:

- **National Suicide Prevention Lifeline**: 988 (US)
- **Crisis Text Line**: Text HOME to 741741
- **Emergency Services**: 911 (US)

---

**Built with ❤️ for mental wellness and joy**
