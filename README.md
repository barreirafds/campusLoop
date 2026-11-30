# Campus Loop

Campus Loop helps Fontys students find classmates who are free at the same time and arrange a short campus meetup. This repository is the first runnable Android Flutter build of that flow.

The app uses **local sample data only**. There is no backend.

**NFC scans and trip updates are simulated in this build.** Alex accepts the invitation after a short wait. Walking to the meetup then updates the meeting point. On check-in, the first scan attempt fails so you can retry; the next attempt succeeds.

## Sample scenario

The demo follows one Fontys student through a shared break with Alex:

1. First launch shows a short introduction. Tap **Get started**, then **Add a free slot**.
2. Save the sample availability: **10:00–10:25**.
3. Alex appears as an available classmate. Send a coffee invitation for the **campus cafeteria**.
4. Wait for Alex to accept. The app shows the confirmed time and location.
5. Optionally enable **Audio updates for this trip**, then tap **I'm walking**. The meeting point changes to the **library entrance**. Tap **I've stopped · Review details**.
6. Open **Check in** and hold the phone to the wristband target. The first scan fails; tap **Try again**, then scan once more. A successful scan shows that **Alex has checked in**.

## Run the Android app

From the project root:

```sh
flutter pub get
flutter run
```

To target a specific Android device:

```sh
flutter devices
flutter run -d <deviceId>
```

A connected Android phone or an Android emulator is enough for this prototype. Grant no special NFC permission: scans are simulated.

## Checks

```sh
dart format .
flutter analyze
flutter test
```

## Still to test on a physical device

This first version does not talk to real hardware. On a physical Android phone you should still confirm:

- Layout, status bar colour, and system back on a real screen
- That the simulated NFC check-in instructions feel clear while holding a phone
- Future work: a real NFC wristband read, and real spoken trip updates (both are simulated here)
