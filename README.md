# Track It

A simple, effective app for tracking your gym progress. Log each exercise with its weight and reps, and see how every lift has improved over time.

## Screenshots

<p>
  <img src="docs/screenshots/home.png" width="200" alt="Home screen with training categories">
  <img src="docs/screenshots/category.png" width="200" alt="Exercises in the Chest category">
  <img src="docs/screenshots/history.png" width="200" alt="Weight and reps history for one exercise">
  <img src="docs/screenshots/bmr.png" width="200" alt="BMR calculator with daily calories by activity level">
</p>

<p>
  <img src="docs/screenshots/profile.png" width="200" alt="Profile screen">
  <img src="docs/screenshots/settings.png" width="200" alt="Settings: appearance, accent colour and weight unit">
  <img src="docs/screenshots/home-light.png" width="200" alt="Home screen in light mode">
</p>

The screenshots show sample data.

## Features

- Organise exercises into categories that you can add and reorder.
- Log weight and reps for each exercise, in kilograms or pounds per entry.
- See the full history of every exercise, set by set.
- BMR calculator with daily calorie needs for each activity level.
- Works offline: data is cached on the device and synced to the cloud when you sign in.
- Light, dark and AMOLED modes with a choice of accent colours.

## Tech stack

| Area | Tools |
| --- | --- |
| Framework | Flutter, Dart |
| State management | GetX |
| Local storage | SharedPreferences |
| Backend | Firebase Authentication, Cloud Firestore, Firebase Storage |

## Getting started

1. Install [Flutter](https://docs.flutter.dev/get-started/install).
2. Clone the repository and fetch the packages:

   ```
   git clone https://github.com/AhmedNassarFR/track_it.git
   cd track_it
   flutter pub get
   ```

3. Run the app:

   ```
   flutter run
   ```
