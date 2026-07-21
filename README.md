# Pocket Arcade

A small Flutter app with a dashboard, player-vs-computer Tic-Tac-Toe, and a
12-card Memory Match game. Both games loop background music while open and play
a short sound for win/lose outcomes.

## Run it

This workspace did not have Flutter installed, so the app could not be launched
here. A web runner is included; with Flutter 3.27 or newer installed, run:

```sh
cd flutter_arcade
flutter pub get
flutter run -d chrome
```

To run on Android, iOS, or desktop, first generate those runner files with
`flutter create .`; it does not overwrite the app source. Then verify with:

```sh
flutter analyze
flutter test
```

The WAV files in `assets/audio` are lightweight synthesized placeholders and
can be replaced with files of the same names.
