/// Screen shown in the linear Campus Loop demo.
enum AppScreen {
  /// First-launch introduction.
  intro,

  /// Home with availability and upcoming meetup.
  home,

  /// Confirm the sample free slot.
  addSlot,

  /// Matched classmate and suggested meetup.
  findClassmate,

  /// Invitation waiting for a reply.
  invitationSent,

  /// Confirmed meetup details.
  meetupDetails,

  /// Safety stop after a meeting-point change.
  meetupUpdate,

  /// NFC check-in with Alex.
  checkIn,
}

/// Status of the coffee invitation.
enum InvitationStatus {
  /// No invitation has been sent.
  none,

  /// Waiting for Alex to reply.
  pending,

  /// Alex accepted the invitation.
  confirmed,
}

/// Status of the simulated wristband scan.
enum CheckInStatus {
  /// Waiting for a scan.
  waiting,

  /// The last simulated scan failed.
  failed,

  /// Alex has checked in.
  success,
}

/// A classmate who shares a break.
class Classmate {
  /// Creates a classmate.
  const Classmate({required this.name, required this.detail});

  /// Display name.
  final String name;

  /// Short relation and study line, for example `Your classmate · Physics · ICT`.
  final String detail;
}

/// A short window when the student is free.
class FreeSlot {
  /// Creates a free slot.
  const FreeSlot({
    required this.dateLabel,
    required this.startTime,
    required this.endTime,
  });

  /// Human-readable date, for example `Tuesday, 14 October`.
  final String dateLabel;

  /// Start time in `HH:mm`.
  final String startTime;

  /// End time in `HH:mm`.
  final String endTime;

  /// Combined range such as `10:00–10:25`.
  String get rangeLabel => '$startTime–$endTime';
}

/// Suggested short meetup for a shared break.
class MeetupSuggestion {
  /// Creates a meetup suggestion.
  const MeetupSuggestion({
    required this.activity,
    required this.location,
    required this.description,
  });

  /// Activity label, for example `Coffee`.
  final String activity;

  /// Default meeting point.
  final String location;

  /// One-line description of the meetup.
  final String description;
}
