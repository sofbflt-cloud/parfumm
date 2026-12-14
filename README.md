# PARFUMM — Fragrance Discovery for Android

PARFUMM is an Arabic-first Flutter application for exploring fragrances. It combines an explainable, preference-based recommendation engine with a scent-family wheel, a guided scent quiz, fragrance details, dry-down exploration and side-by-side comparison.

> **Scope:** this is a discovery and education app, not an online shop. As requested, there are no Store, Cart, Wishlist or My Collection sections.

## Features

- **Discover:** searchable fragrance catalogue, family filters and editorial discovery cards.
- **Scent quiz:** choose the scent moments you like, then tune warmth, projection and day/night preference.
- **Personal recommendations:** an offline, explainable matching engine ranks fragrances by scent-profile similarity (70%), requested intensity (20%) and occasion/time fit (10%). Each result includes reasons.
- **Scent wheel:** explore eight fragrance families and the notes associated with each.
- **Fragrance details:** top, heart and base notes, intensity, estimated longevity and an interactive dry-down timeline.
- **Compare:** compare up to three fragrances, including shared notes and profile differences.
- **Arabic RTL interface:** the UI is designed RTL-first and runs without API keys or a remote backend.

## Important product decisions

The upstream AI Perfume Recommender describes facial-photo/personality inference. PARFUMM deliberately does **not** infer personality or fragrance preference from a person's face. Fragrance suggestions are based on explicit scent preferences selected by the user. This is more transparent, privacy-preserving and appropriate for a fragrance recommendation product.

The included catalogue is fictional demonstration content. Replace it with verified product data and properly licensed images before commercial launch. Longevity and intensity values are illustrative estimates, not guarantees.

## Run locally

Install the current stable Flutter SDK and Android Studio / Android SDK.

```bash
git clone https://github.com/sofbflt-cloud/parfumm.git
cd parfumm
git submodule update --init --recursive

# Generate the Android platform scaffolding once (the app source is already here).
flutter create . --platforms=android --org com.sofbflt

flutter pub get
flutter analyze
flutter test
flutter run
```

Build a Google Play Android App Bundle:

```bash
flutter build appbundle --release
```

The output is generated at `build/app/outputs/bundle/release/app-release.aab`.

## Project structure

```
lib/
  data/         demo fragrances and fragrance-family knowledge
  models/       typed fragrance model
  screens/      Discover, Quiz, Scent Wheel, Compare and Detail
  services/     explainable recommendation engine
  state/        shared comparison and recommendation state
  widgets/      reusable fragrance artwork and cards
test/           recommendation-engine tests
upstream/       pinned upstream repositories (Git submodules)
```

## Upstream projects

Two upstream projects are pinned as Git submodules under `upstream/` to preserve their provenance without mixing incompatible application stacks:

- `upstream/ai-perfume-recommender` — Flutter reference project. The upstream repository currently has no root `LICENSE` file at the pinned revision; its README mentions MIT, but that statement alone is not a substitute for a license file. It is included as a reference only, and its source is not copied into the PARFUMM app.
- `upstream/haze` — React/Vite fragrance-discovery reference, pinned at an MIT-licensed revision. Its interaction ideas (scent quiz, scent wheel, dry-down and comparison) have been reimplemented in Dart/Flutter for Android. Haze's photographs remain subject to their separate Unsplash license and are not bundled in this app.

See [UPSTREAMS.md](UPSTREAMS.md) for exact revisions and license notes.

## Before publishing on Google Play

1. Replace the fictional demonstration catalogue with verified data and image rights.
2. Add a privacy policy and complete the Play Console Data safety form based on the final app behaviour.
3. Set your permanent Android application ID, app name, launcher icon and signing configuration.
4. Test on physical Android devices, including small screens and Android accessibility settings.
5. If a hosted AI service is added later, call it through a secure backend; never embed a private API key in the APK.

## Continuous integration

The GitHub Actions workflow runs Flutter analysis and tests, generates Android platform scaffolding in the runner, and builds a release App Bundle. It does not publish to Google Play automatically.
