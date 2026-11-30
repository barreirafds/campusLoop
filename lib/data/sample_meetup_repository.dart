import '../domain/models.dart';

/// Local sample data for the Fontys Campus Loop demo.
///
/// This build has no backend. NFC scans and trip updates are simulated.
class SampleMeetupRepository {
  /// Creates the sample-data repository.
  const SampleMeetupRepository();

  /// Classmate used in the single demo scenario.
  Classmate get classmate =>
      const Classmate(name: 'Alex', detail: 'Your classmate · Physics · ICT');

  /// Sample availability the student can add.
  FreeSlot get sampleSlot => const FreeSlot(
    dateLabel: 'Tuesday, 14 October',
    startTime: '10:00',
    endTime: '10:25',
  );

  /// Suggested coffee meetup at the campus cafeteria.
  MeetupSuggestion get suggestion => const MeetupSuggestion(
    activity: 'Coffee',
    location: 'Campus cafeteria',
    description: 'A quiet 25-minute catch-up.',
  );

  /// Meeting point used after the simulated location change.
  String get updatedMeetingPoint => 'Library entrance';
}
