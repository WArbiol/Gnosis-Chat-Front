# 🏛️ Gnosis Chat — Frontend Client (Flutter Multiplatform)

> Elegant, cross-platform conversational interface built with **Flutter (Dart 3.x)** for **iOS, Android, and Web**, connecting to the Agentic RAG backend at [Gnosis-Chat-Backend](https://github.com/WArbiol/Gnosis-Chat-Backend) and live in production at [gnosischat.com](https://gnosischat.com).

The application delivers a sacred, scholarly, and immersive study experience over a closed corpus of 90+ esoteric PDFs, featuring real-time Server-Sent Events (SSE) streaming, live agent activity indicators, interactive citation reading with page-accurate PDF navigation, and role-based access control.

---

## 📑 Table of Contents

- [Key Features & UI Innovations](#-key-features--ui-innovations)
- [Client Architecture](#-client-architecture)
- [Project Structure](#-project-structure)
- [Tech Stack](#-tech-stack)
- [Quick Start](#-quick-start)
- [Environment Configuration (.env)](#-environment-configuration-env)
- [Subscriptions & Monetization](#-subscriptions--monetization)
- [Code Quality & Testing](#-code-quality--testing)
- [Production Deployment](#-production-deployment)
- [Related Repositories](#-related-repositories)

---

## ✨ Key Features & UI Innovations

### 1. Real-Time Agent Feedback & Streaming
- **Live Agent Status Ticker:** Real-time visual feedback tracking the LangGraph multi-agent pipeline (`Orchestrator` ➔ `Researcher` ➔ `Critique` ➔ `Writer`).
- **Resilient SSE Streaming:** Real-time token delivery via Server-Sent Events with automatic reconnection and smooth markdown rendering without UI flickering.

### 2. Scholarly Citations & Embedded PDF Reader
- **Inline Academic References:** Citations are rendered as interactive cards formatted as `[Book Title, p. X]`.
- **In-App PDF Reader:** Tapping any citation opens an on-demand embedded viewer powered by `syncfusion_flutter_pdfviewer` using temporary signed URLs, jumping directly to the referenced page.

### 3. Cosmic Ticker (`CosmicTicker`)
- Dual horizontal sliding ribbons of curated philosophical inquiries moving continuously in opposite directions.
- Styled with subtle glassmorphic containers, golden luminescence, and smooth touch-to-pause interactions.

### 4. Second Chamber Access (`Segunda Câmara`)
- Role-gated esoteric access: 30 restricted, advanced doctrinal works remain hidden until the user unlocks `chamber_level = 2`.
- Secure credential verification dialog and visual confirmation celebration.

### 5. Ergonomic Multiplatform Layouts
- **Responsive Desktop Web:** Intelligent max-width constraints prevent stretched, awkward layouts on large displays (`850px` for chat stream, `440px` for authentication cards, `420-460px` for dialogs).
- **Mobile-First Gestures:** Native touch ergonomics on iOS and Android with smooth sheets and haptic feedback.

### 6. Accessibility & Utility
- **Text-to-Speech (TTS):** Integrated speech playback (`flutter_tts`) allows users to listen to long scholarly answers.
- **Human-in-the-Loop Clarification:** Visual disambiguation banners when the backend AI requests query clarification.
- **LaTeX Math Support:** Native mathematical and symbolic rendering using `flutter_markdown_latex`.

---

## 📐 Client Architecture

The frontend follows **Feature-First Clean Architecture**, separating business logic, state management, and UI rendering cleanly:

```mermaid
flowchart TD
    UI["Flutter Presentation Layer<br/>Widgets, Screens, CosmicTicker"] --> Riverpod["Riverpod State Providers<br/>ChatProvider, ConversationProvider"]
    
    Riverpod --> Backend["FastAPI Backend<br/>SSE Stream & Agent Graph"]
    Riverpod --> Supabase["Supabase SDK<br/>Auth, PostgreSQL & Storage"]
    Riverpod --> Cache["Local Cache<br/>Hive & SecureStorage"]
```

### Data Flow
1. **User Authentication & Conversations:** The Flutter client interfaces directly with **Supabase Auth** and **PostgreSQL** via Row-Level Security (RLS) for instantaneous conversation loading and history management.
2. **Agentic RAG Streaming:** Prompts are sent to the FastAPI backend (`POST /api/v1/chat/ask`), opening an SSE connection that streams agent statuses, tokens, and structured metadata.
3. **On-Demand PDF Streaming:** Citations fetch temporary signed URLs from Supabase Storage and stream directly into the embedded PDF viewer.

---

## 📂 Project Structure

```
gnosis-chat-front/
├── android/                   # Native Android platform project
├── ios/                       # Native iOS platform project
├── web/                       # Web platform configuration
├── assets/                    # Static assets, branding, and icons
├── lib/
│   ├── main.dart              # Application entrypoint & initialization
│   ├── app.dart               # MaterialApp with GoRouter and theme configuration
│   ├── core/                  # Core constants, themes, and network clients
│   │   ├── config/            # App environment settings and URL definitions
│   │   ├── theme/             # Esoteric dark/light theme tokens and typography
│   │   └── network/           # Dio / HTTP SSE client adapters
│   ├── features/              # Feature-first modules
│   │   ├── auth/              # Login, registration, passwordless auth, and Apple/Google sign-in
│   │   │   ├── data/          # Supabase auth repositories
│   │   │   └── presentation/  # Auth screens and dialogs
│   │   ├── chat/              # Chat stream, conversations, and PDF viewer
│   │   │   ├── data/          # SSE stream parsers and chat repository
│   │   │   ├── domain/        # Message, Citation, and Conversation models (Freezed)
│   │   │   └── presentation/  # ChatScreen, CosmicTicker, MessageBubble, and PDFViewerScreen
│   │   ├── subscription/      # RevenueCat (mobile) & Stripe (web) subscription handling
│   │   └── legal/             # Terms of service and privacy policy
│   ├── services/              # Global singleton services (TTS, Analytics, Storage)
│   └── shared/                # Reusable design system widgets (glassmorphism, buttons)
└── pubspec.yaml               # Flutter package dependencies
```

---

## 🛠️ Tech Stack

| Layer | Technology | Purpose |
|---|---|---|
| **Framework** | Flutter 3.x / Dart 3.11+ | Multiplatform engine targeting Web, iOS, and Android |
| **State Management** | Flutter Riverpod 2.6+ | Reactive, compile-safe dependency injection and state |
| **Navigation & Routing** | GoRouter 14.8+ | Declarative routing with deep-linking support |
| **Authentication & Database** | Supabase Flutter 2.8+ | JWT authentication, PostgreSQL queries via RLS, and Storage |
| **Streaming & Network** | Dio + Fetch Client | Low-latency Server-Sent Events (SSE) streaming |
| **PDF Rendering** | Syncfusion Flutter PDF Viewer | Smooth, on-demand document rendering with page jumping |
| **Subscriptions (Mobile)** | RevenueCat (`purchases_flutter`) | In-app purchases on the Apple App Store and Google Play |
| **Subscriptions (Web)** | Stripe | Web checkout sessions and billing portal |
| **Local Storage & Cache** | Hive + Flutter Secure Storage | Fast local caching of user settings and secure tokens |
| **Styling & Effects** | Liquid Glass Easy + Google Fonts | Contemporary glassmorphism, golden accents, and typography |

---

## 🚀 Quick Start

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (`^3.11.0` or higher)
- Google Chrome (for web testing)
- Xcode (for iOS development, macOS only)
- Android Studio / Android SDK (for Android development)

### 1. Clone & Fetch Dependencies

```bash
cd gnosis-chat-front

# Get Dart packages
flutter pub get
```

### 2. Configure Environment Variables

Copy `.env.example` to `.env` in the root of `gnosis-chat-front/`:

```properties
# Supabase (public publishable credentials)
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=sb_publishable_...

# Google Sign-In (public OAuth client IDs)
GOOGLE_WEB_CLIENT_ID=your-web-client-id.apps.googleusercontent.com
# GOOGLE_IOS_CLIENT_ID=your-ios-client-id.apps.googleusercontent.com

# RevenueCat (public SDK keys for Mobile Subscriptions)
REVENUECAT_APPLE_KEY=appl_...
REVENUECAT_GOOGLE_KEY=goog_...

# Stripe (public Price IDs for Web Subscriptions)
STRIPE_PRICE_BASIC=price_...
STRIPE_PRICE_PREMIUM=price_...
```

> [!CAUTION]
> `.env` is bundled in Flutter assets (`pubspec.yaml`). **ONLY public/client-safe keys** may be placed here — NEVER commit `.env` or add backend secrets (`GOOGLE_API_KEY`, `STRIPE_SECRET_KEY`, `SUPABASE_SERVICE_ROLE_KEY`, etc.). Override the backend URL at build time with `--dart-define=API_URL=https://...`.

### 3. Generate Freezed / Riverpod Code

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Run the Application

```bash
# Web (Development)
flutter run -d chrome

# iOS Simulator
flutter run -d iPhone

# Android Emulator
flutter run -d android
```

---

## 🔐 Environment Configuration (.env)

| Variable | Description |
|---|---|
| `SUPABASE_URL` | Supabase instance URL (HTTPS) |
| `SUPABASE_ANON_KEY` | Public publishable key for client-side queries protected by RLS |
| `GOOGLE_WEB_CLIENT_ID` | Public Google OAuth Web Client ID for Sign-In |
| `GOOGLE_IOS_CLIENT_ID` | Public Google OAuth iOS Client ID (optional, for native iOS Sign-In) |
| `REVENUECAT_APPLE_KEY` | Apple App Store public SDK key for in-app purchases |
| `REVENUECAT_GOOGLE_KEY` | Google Play Store public SDK key for in-app purchases |
| `STRIPE_PRICE_BASIC` | Public Stripe Price ID for Basic web plan |
| `STRIPE_PRICE_PREMIUM` | Public Stripe Price ID for Premium web plan |
| `API_URL` (`--dart-define`) | Optional compile-time override for the FastAPI backend base URL |

---

## 💳 Subscriptions & Monetization

The application operates a unified multiplatform subscription model:

| Plan | Price (BRL) | Features |
|---|---|---|
| **Free** | R$ 0,00 | 3 questions / account |
| **Basic** | R$ 9,90 / month | 100 questions / month + Full First Chamber Access |
| **Premium** | R$ 29,90 / month | 1,000 questions / month + Second Chamber Unlock + Priority Streaming |

- **iOS & Android:** Managed natively through **RevenueCat** with automatic entitlement sync to Supabase.
- **Web:** Managed through **Stripe Checkout**, automatically updating quotas via backend webhooks.

---

## 🧪 Code Quality & Testing

```bash
# Run static analysis
flutter analyze

# Execute unit and widget tests
flutter test

# Format code
dart format lib test
```

---

## ☁️ Production Deployment

### Web (Cloudflare Pages)
```bash
# Build optimized release bundle for Web
flutter build web --release --pwa-strategy=none --web-renderer canvaskit
```

Deploy the generated `build/web` directory to Cloudflare Pages or your static hosting provider.

### Mobile (App Store & Google Play)
```bash
# Android App Bundle (AAB)
flutter build appbundle --release

# iOS Archive
flutter build ipa --release
```

---

## 🔗 Related Repositories

- **Backend API:** [Gnosis-Chat-Backend](https://github.com/WArbiol/Gnosis-Chat-Backend) — FastAPI, LangGraph, Qdrant, Vertex AI Ranking API, and Google Gemini models.
- **Production Web:** [gnosischat.com](https://gnosischat.com)

---

## 📄 License

Proprietary. All rights reserved by [Gnosis Chat](https://gnosischat.com).
