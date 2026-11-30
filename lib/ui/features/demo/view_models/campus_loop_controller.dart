import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../../data/sample_meetup_repository.dart';
import '../../../../domain/models.dart';

/// Drives the single local demo scenario for Campus Loop.
class CampusLoopController extends ChangeNotifier {
  /// Creates a controller. [repository] supplies the Fontys sample data.
  CampusLoopController({
    SampleMeetupRepository? repository,
    this.invitationReplyDelay = const Duration(milliseconds: 1400),
    this.walkingUpdateDelay = const Duration(milliseconds: 1600),
  }) : _repository = repository ?? const SampleMeetupRepository();

  final SampleMeetupRepository _repository;

  /// How long to wait after sending an invitation before Alex accepts.
  final Duration invitationReplyDelay;

  /// How long to wait after "I'm walking" before the meeting point changes.
  final Duration walkingUpdateDelay;

  Timer? _invitationTimer;
  Timer? _walkingTimer;
  int _scanAttempts = 0;

  /// Current visible screen.
  AppScreen screen = AppScreen.intro;

  /// Whether the student has saved today's free slot.
  bool hasFreeSlot = false;

  /// Invitation lifecycle for the coffee meetup.
  InvitationStatus invitationStatus = InvitationStatus.none;

  /// Whether optional spoken trip updates are enabled.
  bool audioUpdatesEnabled = false;

  /// Whether the student has tapped "I'm walking".
  bool isWalking = false;

  /// Whether Alex has changed the meeting point in this demo.
  bool meetingPointChanged = false;

  /// Whether the student has reviewed the updated meeting point.
  bool hasReviewedUpdate = false;

  /// Simulated NFC check-in state.
  CheckInStatus checkInStatus = CheckInStatus.waiting;

  /// Active meeting point, starting at the cafeteria.
  late String meetingPoint = _repository.suggestion.location;

  /// Sample classmate (Alex).
  Classmate get classmate => _repository.classmate;

  /// Sample free slot (10:00–10:25).
  FreeSlot get sampleSlot => _repository.sampleSlot;

  /// Suggested coffee meetup.
  MeetupSuggestion get suggestion => _repository.suggestion;

  /// Title used on meetup cards, for example `Coffee with Alex`.
  String get meetupTitle => '${suggestion.activity} with ${classmate.name}';

  /// Compact time label for today.
  String get todayTimeLabel => 'Today, ${sampleSlot.rangeLabel}';

  /// Whether the system back gesture should leave the app.
  bool get isAtRoot => screen == AppScreen.intro;

  /// Leaves the introduction and opens Home.
  void getStarted() {
    screen = AppScreen.home;
    notifyListeners();
  }

  /// Opens the add-slot screen from Home.
  void startAddSlot() {
    screen = AppScreen.addSlot;
    notifyListeners();
  }

  /// Saves the sample 10:00–10:25 slot and shows Alex.
  void saveFreeSlot() {
    hasFreeSlot = true;
    screen = AppScreen.findClassmate;
    notifyListeners();
  }

  /// Shows the classmate match when a slot already exists.
  void openFindClassmate() {
    if (!hasFreeSlot) return;
    screen = AppScreen.findClassmate;
    notifyListeners();
  }

  /// Returns to Home.
  void goHome() {
    screen = AppScreen.home;
    notifyListeners();
  }

  /// Sends the coffee invitation and shows the pending state.
  ///
  /// Alex accepts automatically after [invitationReplyDelay].
  void sendInvitation() {
    invitationStatus = InvitationStatus.pending;
    screen = AppScreen.invitationSent;
    notifyListeners();
    _invitationTimer?.cancel();
    _invitationTimer = Timer(invitationReplyDelay, acceptInvitation);
  }

  /// Marks the invitation as confirmed and opens meetup details.
  void acceptInvitation() {
    if (invitationStatus != InvitationStatus.pending) return;
    invitationStatus = InvitationStatus.confirmed;
    if (screen == AppScreen.invitationSent) {
      screen = AppScreen.meetupDetails;
    }
    notifyListeners();
  }

  /// Opens the confirmed meetup from Home.
  void openMeetup() {
    if (invitationStatus == InvitationStatus.pending) {
      screen = AppScreen.invitationSent;
    } else if (invitationStatus == InvitationStatus.confirmed) {
      screen = AppScreen.meetupDetails;
    }
    notifyListeners();
  }

  /// Turns optional audio updates on or off.
  void setAudioUpdatesEnabled(bool enabled) {
    audioUpdatesEnabled = enabled;
    notifyListeners();
  }

  /// Marks that the student is walking to the meeting point.
  ///
  /// After [walkingUpdateDelay], Alex moves the meetup to the library entrance.
  void startWalking() {
    isWalking = true;
    notifyListeners();
    if (meetingPointChanged) return;
    _walkingTimer?.cancel();
    _walkingTimer = Timer(walkingUpdateDelay, changeMeetingPoint);
  }

  /// Moves the meetup to the library entrance and asks the student to stop.
  void changeMeetingPoint() {
    if (meetingPointChanged) return;
    if (screen == AppScreen.checkIn) return;
    meetingPointChanged = true;
    hasReviewedUpdate = false;
    meetingPoint = _repository.updatedMeetingPoint;
    screen = AppScreen.meetupUpdate;
    notifyListeners();
  }

  /// Shows the updated meeting point after the student stops safely.
  void reviewUpdatedDetails() {
    hasReviewedUpdate = true;
    screen = AppScreen.meetupDetails;
    notifyListeners();
  }

  /// Opens the check-in screen.
  void openCheckIn() {
    if (checkInStatus != CheckInStatus.success) {
      checkInStatus = CheckInStatus.waiting;
    }
    screen = AppScreen.checkIn;
    notifyListeners();
  }

  /// Returns to confirmed meetup details.
  void goToMeetupDetails() {
    screen = AppScreen.meetupDetails;
    notifyListeners();
  }

  /// Attempts a simulated wristband scan.
  ///
  /// The first attempt fails so the student can retry. A later attempt succeeds.
  void attemptScan() {
    if (checkInStatus != CheckInStatus.waiting) return;
    _scanAttempts += 1;
    checkInStatus = _scanAttempts == 1
        ? CheckInStatus.failed
        : CheckInStatus.success;
    notifyListeners();
  }

  /// Returns to the waiting state after a failed scan.
  void retryScan() {
    checkInStatus = CheckInStatus.waiting;
    notifyListeners();
  }

  /// Handles the Android system back gesture.
  void pop() {
    switch (screen) {
      case AppScreen.intro:
        return;
      case AppScreen.home:
        screen = AppScreen.intro;
      case AppScreen.addSlot:
      case AppScreen.findClassmate:
      case AppScreen.invitationSent:
      case AppScreen.meetupDetails:
        screen = AppScreen.home;
      case AppScreen.meetupUpdate:
        hasReviewedUpdate = true;
        screen = AppScreen.meetupDetails;
      case AppScreen.checkIn:
        screen = AppScreen.meetupDetails;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _invitationTimer?.cancel();
    _walkingTimer?.cancel();
    super.dispose();
  }
}
