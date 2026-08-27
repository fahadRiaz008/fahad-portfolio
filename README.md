# Fahad Riaz — Flutter Developer & Software Engineer Portfolio

A premium, cinematic, 60fps animation-heavy personal portfolio built with **Flutter**, **Dart**, and **GetX**. Designed to compile seamlessly as both a **Flutter Web application** and a **Mobile / Desktop app** from a single codebase.

---

## 🚀 Live Preview & Running Locally

### 1. Run in Web Browser
```bash
flutter run -d chrome
```

### 2. Build for Production Web
```bash
flutter build web --release
```
The production bundle will be generated in `build/web/`, ready to deploy on **Firebase Hosting**, **Vercel**, **GitHub Pages**, or **Netlify**.

### 3. Run on Android / iOS / Desktop
```bash
# Android emulator / physical device
flutter run -d android

# Windows desktop
flutter run -d windows
```

---

## 🎨 Key Features & Architecture

- **Single Codebase for Web, Mobile, and Desktop**: Adaptive responsive breakpoints (Mobile `<600px`, Tablet `600–1024px`, Desktop `>1024px`).
- **High-Performance 60fps Canvas Animations**:
  - Interactive connected node particle mesh (`CustomPainter`).
  - 3D perspective card tilt on hover (`Matrix4` transforms).
  - Dynamic typewriter subtitle cycling through developer specialties.
  - Count-up statistics counters triggered on viewport entry.
  - Shine-sweep badge effect on government PSDI certification.
- **State Management**: **GetX** reactive controllers (`PortfolioController`, `ThemeController`, `ContactController`).
- **Dark & Light Mode Switcher**: Instant theme switching with curated Obsidian dark palette and crisp Light mode.
- **Top Scroll Progress Indicator**: Visual progress bar tracking scroll depth.
- **7 Showcase Project Cards**:
  1. **Hostel Mess Management System** (FYP with 89% roll-call time reduction)
  2. **ChatFlow** (Real-Time Messenger with GetX & Firebase)
  3. **Flutter Quiz App** (Hive local storage & animated micro-interactions)
  4. **Personal Portfolio App** (go_router deep linking)
  5. **E-Commerce Web Platform** (5-page responsive architecture)
  6. **Cloud Commerce / Booking App** (Ready placeholder for future builds)
  7. **Open Source Flutter UI Kit** (Ready placeholder for future UI challenges)
- **Interactive Resume Modal & PDF Download**: Direct opening / downloading of resume document.
- **Validated Contact Form**: Form validation with GetX with direct email launch.

---

## 📁 Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_colors.dart         # Dark & Light palettes, brand gradients
│   │   ├── app_strings.dart        # Personal bio, links, and text copy
│   │   ├── app_assets.dart         # Asset paths & fallbacks
│   │   └── portfolio_data.dart     # Projects, skills, education, and stats
│   ├── theme/
│   │   ├── app_theme.dart          # Google Fonts (Space Grotesk & Inter)
│   │   └── theme_controller.dart   # GetX Theme state
│   └── utils/
│       ├── responsive_layout.dart  # Mobile/Tablet/Desktop breakpoints
│       └── url_helper.dart         # Safe URL launcher (tel, mailto, https)
├── models/
│   └── portfolio_models.dart       # Strong types for projects, skills, education
├── controllers/
│   ├── portfolio_controller.dart   # Scroll tracking, section navigation
│   └── contact_controller.dart     # Form validation & submission
├── widgets/
│   ├── animations/                 # ParticleBackground, TiltCard, TypewriterText, CountUpText
│   ├── common/                     # GlassContainer, CustomButtons, SectionHeader
│   ├── navigation/                 # DesktopNavbar, MobileDrawer, MobileBottomBar, ScrollProgressBar
│   └── resume_modal.dart           # Interactive resume preview & download dialog
├── sections/
│   ├── hero/                       # Hero section with rotating avatar frame & CTAs
│   ├── about/                      # Bio, count-up stats, education timeline
│   ├── skills/                     # Categorized skills & proficiency bars
│   ├── experience/                 # DevEx Flutter Developer Intern card
│   ├── projects/                   # 7 project cards with filters & modal details
│   ├── certifications/             # PSDI Flutter certificate with shine animation
│   ├── resume/                     # Resume banner & quick highlights
│   └── contact/                    # Contact channels, validated form & footer
└── views/
    └── portfolio_home_page.dart    # Main screen assembling all sections
```

---

## 🖼️ How to Customize Your Personal Assets

1. **Profile Picture**:
   - Drop your photo into `assets/images/profile.jpg` (or `.png`).
   - If not provided, it automatically renders a stylized neon monogram with glowing rings.
2. **Resume PDF**:
   - Place your official PDF resume file in `assets/docs/Fahad_Riaz_Resume.pdf`.
   - Update `AppStrings.resumePdfUrl` in `lib/core/constants/app_strings.dart` if you want to link to a Google Drive or cloud-hosted PDF.
3. **Projects 6 & 7**:
   - Edit the entries in `lib/core/constants/portfolio_data.dart` to add your screenshots, links, and detailed metrics.
