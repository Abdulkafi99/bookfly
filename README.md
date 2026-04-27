# 🌍 BookFly — All-in-One Travel & Booking App

<p align="center">
  <strong>A Flutter-based booking platform for hotels, hospitals, sports venues, academies, and tourist destinations</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black" />
  <img src="https://img.shields.io/badge/Bloc-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Google_Maps-4285F4?style=for-the-badge&logo=google-maps&logoColor=white" />
</p>

---

## 📖 Overview

**BookFly** is a comprehensive Flutter mobile application that consolidates multiple booking and discovery services into a single, user-friendly platform. The app allows users to explore and book a wide range of services including hotels, hospitals, sports facilities, academic institutions, and tourist attractions.

Built with a modular **Bloc/Cubit architecture**, the app demonstrates clean separation of concerns and scalable feature organization.

## ✨ Features

### 🏨 Hotels
- Browse and search hotel listings
- View detailed hotel information
- Book stays directly from the app
- View "hotels with management" (sport-related accommodations)

### 🏥 Hospitals
- Discover hospitals and medical facilities
- Make hospital reservations
- View hospital details and services

### ⚽ Sports & Matches
- Browse upcoming sports matches
- Explore sports academies
- Sport-related accommodations

### 🎓 Academies
- Discover academic institutions
- Browse educational programs

### 🗺️ Tourist Destinations
- Explore tourist places and attractions
- Multi-country support (Syria, Germany, Russia, and more)

### 👤 User Features
- 🔐 Secure authentication (login & signup)
- 👤 Profile management & editing
- 📋 View personal reservations
- ⚙️ Customizable settings
- 📍 Location-based services with Google Maps
- 🔔 Push notifications via Firebase

## 🏗️ Architecture

The project follows a clean **Bloc/Cubit pattern** with feature-based modular structure:

```
lib/
├── main.dart                          # Entry point
└── src/
    ├── core/                          # Core services & DI
    │   ├── locator.dart               # Service locator (get_it)
    │   └── shared_prefrence_repository.dart
    │
    ├── shared/                        # Shared components
    │   ├── styles/colors.dart
    │   ├── components/components.dart
    │   ├── bloc_observer.dart
    │   └── end_points.dart            # API endpoints
    │
    ├── models/                        # Data models
    │   ├── user.dart
    │   ├── hotel.dart
    │   ├── hospital.dart
    │   └── data_model.dart
    │
    ├── layout/                        # Main app layout
    │   ├── app_layout.dart
    │   └── cubit/
    │       ├── BookFlyCubit.dart
    │       └── BookFlyStates.dart
    │
    └── modules/                       # Feature modules
        ├── splash/                    # Animated splash screen
        ├── login/                     # Authentication
        ├── home/                      # Main dashboard
        ├── profile/                   # User profile
        └── settings/                  # App settings
```

## 🛠️ Tech Stack

### Core
- **Flutter** — Cross-platform mobile framework
- **Dart 3.0+** — Type-safe modern language

### State Management & DI
- **flutter_bloc** + **bloc** — Predictable state management with Cubit pattern
- **get_it** + **injectable** — Service locator & dependency injection

### Backend & Cloud
- **Firebase Core** — App initialization
- **Firebase Messaging** — Push notifications
- **Firebase Analytics** — User behavior tracking
- **HTTP** — REST API communication

### Maps & Location
- **google_maps_flutter** — Interactive Google Maps integration

### UI & Animations
- **google_fonts** — Custom typography
- **font_awesome_flutter** — Icon library
- **flutter_animate** — Modern animations
- **animated_splash_screen** — Splash transitions
- **carousel_slider** — Image carousels for featured content
- **smooth_page_indicator** — Page indicators
- **animated_fab_button_menu** — Animated floating action buttons
- **settings_ui** — Pre-built settings screens

### Storage & Utilities
- **shared_preferences** — Local key-value storage
- **path_provider** — File system paths
- **image_picker** — Camera & gallery integration
- **fluttertoast** — Toast notifications
- **date_utils** — Date manipulation helpers

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0+
- Dart SDK 3.0+
- A Firebase project (for notifications & analytics)
- Google Maps API key

### Installation

```bash
# Clone the repository
git clone https://github.com/Abdulkafi99/bookfly.git
cd bookfly

# Install dependencies
flutter pub get

# Configure Firebase
dart pub global activate flutterfire_cli
flutterfire configure

# Run the app
flutter run
```

> ⚠️ **Note:** You'll need to set up your own Firebase project and Google Maps API key to run the app locally.

## 🌐 API Integration

The app integrates with a custom REST API backend providing endpoints for:

- 🔐 Authentication: `/login`, `/signup`
- 🏨 Hotels: `/get_hotels`, `/bookHotel`
- 🏥 Hospitals: `/get_hospitals`, `/bookHospital`
- ⚽ Sports: `/get_matches`, `/get_hotels_with_mang`
- 🎓 Academies: `/get_academies`
- 🗺️ Tourism: `/get_places`
- 📋 Bookings: `/my_reservations`
- 👤 Profile: `/edit_profile`

## 📱 Languages Supported

- 🇸🇾 Multi-country browsing (Syria, Germany, Russia, and more)
- 🌐 Designed for Arabic-speaking users with international travel options

## 👨‍💻 Author

**Abdulkafi Albrejawi** — Software Engineer & Flutter Developer

- 🌐 Portfolio: [Abdulkafi99.github.io](https://Abdulkafi99.github.io)
- 💼 LinkedIn: [@abdulkafibr](https://linkedin.com/in/abdulkafibr)
- 📧 Email: kafi.brejawi@gmail.com
- 🏢 Co-Founder @ [Tech Titans Digital](https://techtitansdigital.com)

## 📄 License

This project's source code is published for **portfolio and educational purposes**.

---

<p align="center">
  Built with ❤️ in Dubai 🇦🇪
</p>
