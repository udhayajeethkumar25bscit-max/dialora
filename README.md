# Dialora

A responsive Flutter app celebrating **regional dialects**, **living culture**, **oral storytelling**, and **interactive language learning**.

> **Download Android APK:** [`apk/dialora-release.apk`](apk/dialora-release.apk) (45.98 MB)

---

## Features

| Section | What's Included |
| :--- | :--- |
| **Top Navigation Bar** | Switch between **Home**, **Explore**, **Learn**, **Activities**, and **My Record** (inline navbar on desktop, scrollable pills on tablet & mobile) |
| **Hero & Dialect Map** | Gradient hero banner with a colorful illustrated regional dialect map, dotted cultural routes, and clickable pins |
| **Search & Regions** | Live search bar filtering by **region**, **language**, **state**, or **language family**, plus category cards for **North**, **South**, **East**, **West**, and **Northeast** |
| **Dialect Archive & India Map** | Filterable archive cards showing name, region, language, family, and description — paired with an interactive, clickable **India Regional Dialect Map** |
| **Dialect Detail Page** | Heading, region, language/family badges, **Audio Pronunciation** controls (`1x Normal` / `0.75x Slow`), description, key characteristics, common words, and **Save Dialect** bookmark toggle |
| **Listen & Learn** | Sample dialect pronunciation cards with **Play / Stop** buttons, animated sound waves, speed toggle, dialect filter chips, and listening progress tracking |
| **Comparison & Common Words** | Visual **3-region phrase comparison** (*"How are you?"*, *"Thank you"*, *"Welcome / Hello"*) and a **Common Words** grid pairing regional words with English meanings |
| **Interactive Activities** | **Flashcards** (tap to flip & mark learned), **Dialect & Region Quiz** (5 multiple-choice questions with explanations), and **Match Words & Meanings** |
| **My Record & Results Summary** | Saved dialects, completed activities, topic completion progress bars, quiz score history, and a dedicated **Results Summary** screen with circular score progress and achievement badge |
| **Cultural Enrichment** | **Did You Know?** facts, **How Dialects Evolved** visual timeline, **Regional Cultural Galleries** (*Clothing, Festivals, Foods, Symbols*), **Regional Stories & Folklore** with toggleable translations, and custom visual guides for **Tone**, **Pronunciation**, and **Vocabulary** |
| **Theme & Responsiveness** | Warm earth-toned Material 3 palette (terracotta, deep indigo, parchment, clay), readable typography, accessible `48×48` touch targets, and adaptive mobile/tablet/desktop layouts |

---

## Featured Dialects

- **Kongu Tamil** (*Dravidian*) — South • Western Tamil Nadu
- **Bhojpuri** (*Indo-Aryan*) — North • Bihar & Eastern UP
- **Konkani** (*Indo-Aryan*) — West • Goa & Coastal Karnataka
- **Awadhi** (*Indo-Aryan*) — North • Awadh, Uttar Pradesh
- **Bengali (Rarh)** (*Indo-Aryan*) — East • Western Bengal
- **Varhadi Marathi** (*Indo-Aryan*) — West • Vidarbha, Maharashtra
- **Assamese (Kamrupi)** (*Indo-Aryan*) — Northeast • Lower Assam
- **Scots** (*Germanic*) — Lowland Scotland, UK

---

## Project Structure

```text
dialora/
├── .github/workflows/
│   └── build-apk.yml        # Automated Android release APK build
├── apk/
│   └── dialora-release.apk  # Compiled Android release APK
├── lib/
│   └── main.dart            # Full Dialora Flutter application
├── test/
│   └── widget_test.dart     # Widget tests covering navigation, search, quiz & responsiveness
├── analysis_options.yaml    # Dart/Flutter lint configuration
├── pubspec.yaml             # Project metadata & dependencies
└── README.md
```

---

## Getting Started

### Prerequisites
- **Flutter SDK** `3.x` (built with Flutter `3.50.4` / Dart `3.14.4`)
- **Android Studio / JDK 17** (optional, for local Android builds)

### Run Locally
```bash
flutter pub get
flutter run
```

### Run Tests
```bash
flutter test
```

### Build Release APK
```bash
flutter create . --platforms=android --project-name dialora --org com.dialora
flutter build apk --release
```

The release APK is also built automatically in GitHub Actions via [`.github/workflows/build-apk.yml`](.github/workflows/build-apk.yml) on every push to `main`.

---

## Install the APK on Android
1. Download [`apk/dialora-release.apk`](apk/dialora-release.apk) on your Android device.
2. Open the file and enable **Install unknown apps** if prompted.
3. Launch **Dialora** and explore regional dialects and culture!

---

## Repository
- **GitHub:** [udhayajeethkumar25bscit-max/dialora](https://github.com/udhayajeethkumar25bscit-max/dialora)
