# ArvyaX Flutter Assignment

## Overview

This is a mini immersive ambience session app built using Flutter. The app allows users to browse different ambiences, start a session with audio playback, and reflect through journaling.

## Features

* Ambience Library with search and filter
* Ambience Details screen
* Session Player with audio playback and timer
* Progress indicator synced with session
* Mini player for background playback
* Reflection journal with mood selection
* Journal history with detail view
* Local persistence using Hive

## Architecture

The app follows a clean and modular architecture:

* data/ → models and repositories
* features/ → ambience, player, journal
* shared/ → reusable widgets and theme

State management:

* ValueNotifier for mini player state
* Stateful widgets for UI updates

Audio handling:

* Shared AudioPlayer instance for seamless playback across screens

## Packages Used

* audioplayers → audio playback
* hive → local storage
* provider → state management (optional extension)

## How to Run

1. Clone the repository
2. Run `flutter pub get`
3. Run `flutter run`

## Tradeoffs

* Mini player is a simplified implementation
* UI can be further enhanced with more animations
* No background audio service implemented

## Improvements (Future Scope)

* Background audio support
* Notifications with controls
* Better animations and transitions
* Cloud sync for journal entries
