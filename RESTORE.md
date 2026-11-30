# Nour English app - source snapshot (2026-11-23)
Flutter 3.50.1, JDK 17, Android SDK 35/36.
Key deps: flutter_tts, speech_to_text, shared_preferences, url_launcher,
webview_flutter, http, flutter_secure_storage; dev: golden_toolkit.
Assets: NotoNaskhArabic-Regular.ttf + Roboto-Regular.ttf in assets/fonts.
Run: flutter pub get && flutter test (goldens regenerate with --update-goldens).
Release build needs >2GB RAM: gradle daemon OOM-killed at ~77s on a 1.9GB box
even with -Xmx768m, workers=1, in-process Kotlin, daemon=false.
AI chat: user enters his own free-tier Gemini key in the setup screen;
key stored in flutter_secure_storage, sent only as x-goog-api-key header
to generativelanguage.googleapis.com; android:allowBackup=false.
