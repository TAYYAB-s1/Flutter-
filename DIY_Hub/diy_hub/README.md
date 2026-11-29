# 🛠️ DIYHub

**DIYHub** is a retro-arcade styled mobile app that turns learning practical DIY skills into a game. Built with Flutter for a university semester project and presented in an Innovation & Entrepreneurship course, it helps young people in Pakistan (and beyond) pick up hands-on skills across electronics, home repair, woodcraft, cooking, robotics and gardening.

Instead of scattered tutorials, DIYHub frames everything as **Missions** made of ordered **Episodes**, with **XP rewards**, **Rank progression** (Novice → Cadet → Master) and age-tailored **Hero Tiers**.

---

## 📱 About the Project

- **Platform:** Flutter (Android + iOS)
- **University:** UMT (University of Management & Technology), Lahore
- **Department:** Artificial Intelligence
- **Semester:** Spring 2026
- **Courses:** Mobile application project / Innovation & Entrepreneurship (business idea prototype)
- **Project Type:** Personal Project

---

## 🎯 Product Vision

**Problem:** Young people in Pakistan want hands-on skills, but online tutorials are scattered. There is no clear path, no progress tracking and no reward to keep learners going.

**Solution:** Structured missions with step-by-step instructions, a tools checklist, XP and ranks, and content matched to the learner's age group.

**Target audience:** Pakistani students and teenagers (core), plus younger kids and adults.

**What makes it different:** Structured lessons + game rewards + age-based safety + local-first design (steps, tools and XP work without an account or backend).

**Business model (concept, not implemented):** Free with ads, an optional premium plan, licences for schools and academies, and possible parts-kit partnerships with local sellers. Cost and revenue figures in the project presentation are estimates and assumptions.

**Known risks:** low willingness to pay for apps, payment friction (few credit cards, so JazzCash/Easypaisa would be needed), strong free competition from YouTube, the need for Urdu content, and safety of tool and electricity projects (addressed with age tiers and safety tips).

---

## ✨ Core Features

- **Hero Tier Onboarding**: pick your age group once (Rookie Builders 5–12, Maker Cadets 13–17, Master Artisans 18+); it can be changed later in settings
- **Mission Browsing**: search, random mission, lab tiles, featured mission of the day, continue and start-here rows
- **6 Labs, 14 Missions**: Electronics & Gadget Lab, Home Repair, Woodcraft, Cooking Lab, Robotics, Gardening & Eco
- **Mission Detail**: specs, **Hero Gear** materials checklist, and an episode list showing done / current / locked states
- **Mission Player**: a dark step-by-step player; the last step completes the episode
- **XP & Ranks**: XP is awarded only when a whole mission is finished, with a Mission Complete dialog and a rank-up banner
- **Stats**: rank card, in-progress missions and a trophy case of finished missions
- **Saved**: bookmark missions and find them again
- **Config**: change Hero Tier, see app version, reset data
- **Local-first**: all content and progress live on the device; no account, no tracking, no special permissions

---

## 🎨 Design

Neo-brutalist retro-arcade style, inspired by wasmarcade.com:

- Cream background, thick black borders, hard offset shadows with no blur, square corners
- Flat color blocks with halftone dots, and a hazard-tape strip accent
- Yellow reserved for action buttons
- Fixed black accents: header, bottom navigation and the Mission Player
- Light mode only
- Fonts: **Archivo Black** (headings), **JetBrains Mono** (tags), **Press Start 2P** (optional big numbers)

<!-- CONFIRM: the original README described a comic-book style with light and dark themes. This version follows the later neo-brutalist, light-only redesign. -->

---

## 🧱 Tech Stack

| Layer             | Choice                                      |
| ----------------- | ------------------------------------------- |
| Framework         | Flutter (Dart)                              |
| State Management  | `setState` only (no Provider/Riverpod/Bloc) |
| Local Persistence | `shared_preferences`                        |
| Data Source       | Static local dataset (`skills_data.dart`)   |
| Dev tooling       | `flutter_launcher_icons` for the app icon   |

---

## 📂 Project Structure

```
lib/
├── main.dart                        # App entry, theme + onboarding loading, routing
│
├── screens/
│   ├── onboarding_screen.dart       # Hero Tier selection (first launch only)
│   ├── home_screen.dart             # Discovery, featured mission, bottom navigation
│   ├── category_screen.dart         # Labs and lab detail with sorting
│   ├── skill_detail_screen.dart     # Mission detail, Hero Gear, episode list
│   ├── lesson_screen.dart           # Mission Player (step-by-step episode content)
│   ├── progress_screen.dart         # Stats: XP, rank, trophy case
│   ├── favorites_screen.dart        # Saved missions
│   └── settings_screen.dart         # Config: tier, version, reset data
│
├── models/
│   ├── skill_model.dart             # Mission model + DifficultyRank / HeroTier enums
│   ├── lesson_model.dart            # Episode / step model
│   ├── progress_model.dart          # Per-mission progress
│   └── user_stats_model.dart        # Total XP, Hero Tier, computed rank
│
├── services/
│   └── progress_service.dart        # shared_preferences persistence layer
│
├── widgets/
│   ├── mission_card.dart
│   ├── hero_tier_card.dart
│   ├── category_tile.dart
│   ├── xp_rank_badge.dart
│   ├── hero_gear_checklist.dart
│   ├── episode_list_item.dart
│   ├── comic_burst_badge.dart
│   ├── power_meter_bar.dart
│   └── halftone_background.dart
│
└── constants/
    ├── app_colors.dart
    ├── app_theme.dart
    └── skills_data.dart             # Seeded mission content
```

<!-- CONFIRM: file names are from the original plan; the redesign may have added, renamed or removed files. Update the tree from the real project. -->

Internal code names stay simple (`SkillModel`, `LessonModel`); the game words (Mission, Episode, Hero Gear) appear only in the UI.

---

## 🎮 How Progression Works

- Every mission has an **XP reward**, granted once **all** of its episodes are completed.
- Total XP determines your **Rank**:

| Rank   | XP Range    |
| ------ | ----------- |
| Novice | 0 – 499     |
| Cadet  | 500 – 1,499 |
| Master | 1,500+      |

- Progress, favorites, XP, and Hero Tier are saved locally and persist between launches.

---

## 🧰 Mission Content

| Lab                      | Missions                                                                                            |
| ------------------------ | --------------------------------------------------------------------------------------------------- |
| Electronics & Gadget Lab | Electric Lemon Battery Clock, Mini Solar Bug Bot, DIY Sensor Nightlight, Wireless Bluetooth Boombox |
| Home Repair              | Fix a Leaky Faucet, Patch a Drywall Hole                                                            |
| Woodcraft                | Build a Simple Bookshelf, Carve a Wooden Coaster Set                                                |
| Cooking Lab              | Pizza Box Solar Oven, No-Bake Energy Bites                                                          |
| Robotics                 | Cardboard Claw Machine, Solar Mini Rover                                                            |
| Gardening & Eco          | Grow a Mini Herb Garden, Build a Compost Bin                                                        |

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.3.0 or higher)
- Android Studio or VS Code with the Flutter extension
- An emulator, a physical device, or Chrome

### Setup

```bash
# Clone the repository
git clone <your-repo-url>
cd diy_hub

# Install dependencies
flutter pub get

# (Optional) Regenerate the launcher icon
flutter pub run flutter_launcher_icons

# Run the app
flutter run

# Or run in Chrome
flutter run -d chrome
```

The app icon source lives at `assets/icon/icon.png` (1024×1024), generated from `assets/icon/icon_source.svg`.

### Permissions

DIYHub needs **no special device permissions** in its current form. All content is bundled locally and progress is saved on-device. If in-app video is added (see roadmap), internet access will be required for the video player only.

---

## 🗺️ Development Roadmap

### Done

- [x] **Phase 1**: Project setup, theming, data models, local persistence, seeded content
- [x] **Phase 2**: Home and Labs screens
- [x] **Phase 3**: Mission Detail, Mission Player, Mission Complete dialog, rank-up banner
- [x] **Phase 4**: Stats and Saved screens
- [x] **Phase 5**: Config screen (change tier, version, reset data)
- [x] **Phase 6**: Polish (app icon, empty/loading states, permissions review)
- [x] **Class demo**: prototype and presentation for Innovation & Entrepreneurship

### Planned

- [ ] **Video-guided missions**: one video per mission, each episode mapped to a start and end time; tapping an episode jumps the player to that part and pauses at the end time. Fallback: a "Watch this part" button that opens the video at that timestamp.
- [ ] **Pakistan-focused missions**: emergency LED lamp from a power bank, unclog a sink drain, one-pot daal chawal, battery testing with a multimeter, sewing a button and hem, building a monthly budget, and more
- [ ] **Plainer wording** (optional): Project/Parts, Beginner/Skilled/Expert, Kids/Teens/Adults
- [ ] **Urdu language support**
- [ ] **School pilots** and optional accounts for syncing and classes
- [ ] **Ads and a premium plan** (premium would require Google Play billing)
- [ ] **Backup code** to move progress to a new phone

<!-- CONFIRM: tick or remove roadmap items according to what has actually been built since 23 Nov 2026 (especially video). Phase 6 status was reported differently in earlier notes. -->

---

## 🔒 Privacy

No account, no tracking and no personal data collected. Progress is stored only on the user's device, so it is lost if the app is uninstalled (Android Auto Backup may restore it).

---

## 📄 License

This project was built for academic purposes as part of a university semester project.
