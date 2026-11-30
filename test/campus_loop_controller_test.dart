import 'package:campusloop/domain/models.dart';
import 'package:campusloop/ui/features/demo/view_models/campus_loop_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CampusLoopController', () {
    late CampusLoopController controller;

    setUp(() {
      controller = CampusLoopController(
        invitationReplyDelay: const Duration(days: 1),
        walkingUpdateDelay: const Duration(days: 1),
      );
    });

    tearDown(() {
      controller.dispose();
    });

    test('starts on the introduction with no slot or invitation', () {
      expect(controller.screen, AppScreen.intro);
      expect(controller.hasFreeSlot, isFalse);
      expect(controller.invitationStatus, InvitationStatus.none);
      expect(controller.meetingPoint, 'Campus cafeteria');
    });

    test('saves the sample 10:00–10:25 slot and shows Alex', () {
      controller.getStarted();
      controller.startAddSlot();
      controller.saveFreeSlot();

      expect(controller.hasFreeSlot, isTrue);
      expect(controller.sampleSlot.rangeLabel, '10:00–10:25');
      expect(controller.screen, AppScreen.findClassmate);
      expect(controller.classmate.name, 'Alex');
    });

    test('sends a pending coffee invitation', () {
      controller.getStarted();
      controller.saveFreeSlot();
      controller.sendInvitation();

      expect(controller.invitationStatus, InvitationStatus.pending);
      expect(controller.screen, AppScreen.invitationSent);
    });

    test('Alex accepting confirms time and cafeteria', () {
      controller
        ..getStarted()
        ..saveFreeSlot()
        ..sendInvitation()
        ..acceptInvitation();

      expect(controller.invitationStatus, InvitationStatus.confirmed);
      expect(controller.screen, AppScreen.meetupDetails);
      expect(controller.todayTimeLabel, 'Today, 10:00–10:25');
      expect(controller.meetingPoint, 'Campus cafeteria');
    });

    test('walking can update the meeting point to the library entrance', () {
      controller
        ..getStarted()
        ..saveFreeSlot()
        ..sendInvitation()
        ..acceptInvitation()
        ..setAudioUpdatesEnabled(true)
        ..startWalking()
        ..changeMeetingPoint();

      expect(controller.screen, AppScreen.meetupUpdate);
      expect(controller.meetingPoint, 'Library entrance');
      expect(controller.audioUpdatesEnabled, isTrue);

      controller.reviewUpdatedDetails();

      expect(controller.screen, AppScreen.meetupDetails);
      expect(controller.hasReviewedUpdate, isTrue);
      expect(controller.meetingPoint, 'Library entrance');
    });

    test('failed scan can be retried and a successful scan checks Alex in', () {
      controller
        ..getStarted()
        ..saveFreeSlot()
        ..sendInvitation()
        ..acceptInvitation()
        ..openCheckIn()
        ..attemptScan();

      expect(controller.checkInStatus, CheckInStatus.failed);

      controller.retryScan();
      expect(controller.checkInStatus, CheckInStatus.waiting);

      controller.attemptScan();
      expect(controller.checkInStatus, CheckInStatus.success);
    });
  });
}
