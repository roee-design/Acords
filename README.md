# Chord Trainer (Acords)

A Flutter app for practicing guitar chords with real-time feedback. It listens
through the microphone, runs an FFT on each audio frame, and checks the detected
notes (fundamentals plus harmonics) against the selected chord voicing. The UI
is in Hebrew (RTL).

## Features

- **Home**: guided chord practice by difficulty level, Chord Blitz (timed
  challenge with high scores), and a strumming learning path.
- **Free play**: detect whatever chord you are playing.
- **Chord library**: 30 chords across 5 difficulty levels, with fretboard
  diagrams (finger numbers, barre chords) and audio playback.
- **Songs**: play along with chords, BPM, a strumming pattern and lyrics.
  Lyrics are shown only for public-domain songs; other songs are
  instrumental (chord bars only).
- **Tuner**: chromatic tuner with a cents gauge.

## Requirements

- Flutter SDK with Dart `^3.12.0` (see `pubspec.yaml`)
- A physical device is recommended, since the app needs microphone input

## Getting started

```sh
flutter pub get
flutter run
```

Build a debug APK:

```sh
flutter build apk --debug
# -> build/app/outputs/flutter-apk/app-debug.apk
```

Run the tests:

```sh
flutter test
```

## Project layout

```
lib/
  main.dart            App bootstrap: loads the chord catalog, then MainShell
  audio/               Mic capture, FFT pipeline, pitch tuner, chord/strum
                       playback and sound effects
  chord/               Chord matching thresholds and feedback
  models/              Chord, song, strumming pattern and feedback models
  services/            Loaders for the JSON catalogs, Blitz preferences
  ui/                  Screens (home, practice, free play, library, songs,
                       song player, strumming, Chord Blitz, tuner)
    navigation/        Page route transitions
    widgets/           Fretboard chart, tuner gauge, strumming pattern,
                       lyric line, help sheets, confetti…
assets/
  chords.json          Chord catalog (voicings, difficulty, category, fingers)
  songs.json           Song catalog (chords per line, pattern, BPM, lyrics)
  strum_patterns.json  Strumming patterns for the learning path
  metronome_click.wav  Metronome sound
test/
  widget_test.dart     App smoke test
```

## Adding songs

Songs live in `assets/songs.json`. Only include lyrics for songs that are in
the public domain (`"publicDomain": true`). For anything else, set
`"instrumental": true` and leave every `lyrics` field empty; the player then
shows chord bars like `| C | G |` instead.

## Permissions

- **Android**: `RECORD_AUDIO` in `android/app/src/main/AndroidManifest.xml`
- **iOS**: `NSMicrophoneUsageDescription` in `ios/Runner/Info.plist`

## Development notes

`lib/ui/chord_transitions_screen.dart` is a frozen feature: it is kept in the
code but not reachable from the UI.

`HANDOFF.md` is the running development log (in Hebrew). `HANDOFF_2.md` is a
frozen snapshot of the v1.0.1 release and should not be edited.
