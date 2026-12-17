# Petriks — Social Connection App

**A social connection app built with Flutter & GetX, with real-time messaging powered by Socket.IO.**

<p>
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/GetX-8E24AA?style=for-the-badge&logo=flutter&logoColor=white" alt="GetX" />
  <img src="https://img.shields.io/badge/Socket.IO-010101?style=for-the-badge&logo=socketdotio&logoColor=white" alt="Socket.IO" />
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" alt="MIT License" />
</p>

## Overview

Petriks is a social connection platform that helps people discover each other, find events and hangout spots, and connect in real time. It combines a REST API (Dio) for core data with Socket.IO for live messaging and updates, wrapped in a GetX-based Flutter architecture.

## Key Features

- **People & place discovery** — browse profiles, events, and hangout locations
- **Real-time messaging** — live chat and updates powered by Socket.IO
- **Events & offers** — discover local events, parties, and promotional offers
- **Location-aware content** — map-based browsing of nearby people and places
- **Rich media profiles** — photo uploads, banners, and visual feeds with shimmer loading states
- **Auth flows** — sign-up, login, and verification with persistent sessions

## Tech Stack

| Area | Technology |
| :--- | :--- |
| Framework | Flutter (Dart) |
| State management | GetX |
| Networking | Dio (REST APIs), pretty_dio_logger |
| Realtime | Socket.IO client |
| Storage | SharedPreferences |
| UI | ScreenUtil, Google Fonts, SVG assets, shimmer placeholders, image picker |

## Project Structure

```
lib/
  screens/     App screens (discovery, chat, profile, events, …)
  service/     API and socket service layer
  routes/      GetX route definitions
  widget/      Shared widgets
  constant/    App constants
  utils/       Helpers and shared utilities
  initializer.dart   App bootstrap / dependency setup
```

## Getting Started

### Prerequisites

- Flutter SDK (stable channel) and Dart
- Xcode (for iOS) / Android Studio (for Android)
- A running backend API + Socket.IO server (configure the base URLs in the service layer)

### Setup

```bash
git clone https://github.com/erfanworks/petriks-social-app.git
cd petriks-social-app
flutter pub get
flutter run
```

## License

This project is licensed under the MIT License — see [LICENSE](LICENSE) for details.

## Developer

Built by [Md. Erfan Hasnat](https://github.com/erfanworks) — Flutter Developer | iOS & Android Apps | Full-Cycle Product Dev.
Portfolio: https://shawon-flutter.vercel.app · LinkedIn: https://www.linkedin.com/in/erfan-hasnat-shawon-6471b238a
