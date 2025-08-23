# 🚀 Flutter Smooth Page Transitions


> A beautiful Flutter application demonstrating smooth custom page transitions with directional slide animations.

## ✨ Features

- 🎯 **Custom Page Transitions** - Smooth slide transitions between pages
- 🔄 **Bidirectional Animation** - Different animations for forward and backward navigation
- 🎨 **Modern UI Design** - Clean interface with Flutter branding
- ⚡ **Smooth Performance** - 1-second transition duration with easing curves
- 📱 **Responsive Layout** - Works perfectly on different screen sizes

## 🎬 Demo

The app features two main screens with smooth slide transitions:
- **Main Screen** → **Screen 2**: Slides from right to left
- **Screen 2** → **Main Screen**: Slides from left to right (backward animation)

## 🛠️ Technical Implementation

### Core Transition Function
```dart
PageRouteBuilder<dynamic> _createTransition(Widget page, bool backward) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionDuration: Duration(seconds: 1),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final begin = backward ? const Offset(-1.0, 0.0) : const Offset(1.0, 0.0);
      const end = Offset.zero;
      const curve = Curves.ease;
      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
      return SlideTransition(
        position: animation.drive(tween),
        child: child,
      );
    }
  );
}
```

### Key Components
- **SlideTransition**: Provides smooth sliding animation
- **PageRouteBuilder**: Custom route builder for transitions
- **Offset Management**: Controls slide direction based on navigation type
- **Curve Animation**: Uses `Curves.ease` for natural motion

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=2.0.0)
- Dart SDK (>=2.12.0)
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/flutter-page-transitions.git
   cd flutter-page-transitions
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

## 📁 Project Structure

```
lib/
├── main.dart                 # Main application file
├── widgets/
│   ├── main_page.dart       # Main screen widget
│   └── page_2.dart          # Second screen widget
└── utils/
    └── transitions.dart     # Transition utility functions
```

## 🎨 Design Specifications

### Color Palette
- **Primary Orange**: `#FF9B00`
- **Background**: `#FFFFFF`
- **Text**: Default Flutter colors

### UI Elements
- **AppBar**: Orange background with centered title
- **FloatingActionButton**: Orange theme with navigation icons
- **Logo**: Flutter horizontal logo (200px)

## 📱 Screens Overview

| Screen | Description | Navigation |
|--------|-------------|------------|
| Main Screen | Landing page with Flutter logo | Forward FAB (→) |
| Screen 2 | Secondary page with Flutter logo | Backward FAB (←) |

## 🔧 Customization

### Modify Transition Duration
```dart
transitionDuration: Duration(milliseconds: 800), // Change from 1 second
```

### Change Animation Curve
```dart
const curve = Curves.bounceInOut; // Instead of Curves.ease
```

### Custom Slide Direction
```dart
final begin = const Offset(0.0, 1.0); // Slide from bottom
final begin = const Offset(0.0, -1.0); // Slide from top
```

## 📝 Code Quality Features

- ✅ Proper widget separation
- ✅ Consistent naming conventions
- ✅ Detailed code comments
- ✅ Reusable transition function
- ✅ Clean architecture

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request. For major changes:

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 🐛 Issues & Feature Requests

Found a bug or have a feature request? Please open an issue [here](https://github.com/yourusername/flutter-page-transitions/issues).

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👤 Author

**Saqib Cheema**
- GitHub: [@yourusername](https://github.com/saqibcheema)
- LinkedIn: [Your LinkedIn]([https://linkedin.com/in/yourprofile](https://www.linkedin.com/in/saqib-cheema-77bab0297/))

## 🌟 Show Your Support

Give a ⭐️ if this project helped you learn Flutter page transitions!

## 📚 Learn More

- [Flutter Documentation](https://docs.flutter.dev/)
- [PageRouteBuilder Class](https://api.flutter.dev/flutter/widgets/PageRouteBuilder-class.html)
- [Animation & Motion in Flutter](https://docs.flutter.dev/development/ui/animations)

---

<p align="center">
  Made with ❤️ using Flutter
</p>
