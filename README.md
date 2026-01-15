# Flutter AI Assistant App (Test Assignment)

This project is a Flutter application consisting of an Onboarding flow, a Paywall screen, and a Main Dashboard, designed with a premium "Glassmorphism" aesthetic.

## Architecture & Structure

The project follows a simple clean structure:

- `lib/main.dart`: Entry point, sets up the Dark Theme and routing based on subscription state.
- `lib/screens/`: Contains the UI screens.
  - `onboarding_screen.dart`: Introduction slides with animations.
  - `paywall_screen.dart`: Subscription options (Monthly/Yearly) with purchase emulation.
  - `main_screen.dart`: Dashboard showing "AI generated" content.
- `lib/services/`: contains `storage_service.dart` for managing `SharedPreferences`.
- `lib/widgets/`: Reusable UI components.
  - `glass_card.dart`: Implementation of Frosted Glass effect.
  - `gradient_button.dart`: Reusable gradient button with shadow.

## AI Usage

As an AI Assistant myself (Google Deepmind's model), I generated the code for this project.
- **Code Generation**: I wrote the logic for the screens and custom widgets.
- **Design**: I selected the color palette (Neon Purple/Blue) and the Glassmorphism style to meet the "Premium" requirement.
- **Optimization**: I ensured that `StorageService` is initialized before `runApp` to prevent async issues requiring a splash screen.

## Improvements (if more time)

- **State Management**: Replace `setState` with `Bloc` or `Riverpod` for better scalability.
- **Localization**: Add `flutter_localizations` support.
- **Animations**: Use `Rive` for more complex interactive animations (e.g., the robot icon waving).
- **Backend**: Connect to a real backend for validation using Firebase or a custom API.
