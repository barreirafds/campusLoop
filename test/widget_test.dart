import 'package:campusloop/app.dart';
import 'package:campusloop/ui/core/campus_theme.dart';
import 'package:campusloop/ui/features/demo/view_models/campus_loop_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pumpApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = CampusLoopController(
      invitationReplyDelay: Duration.zero,
      walkingUpdateDelay: Duration.zero,
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(CampusLoopApp(controller: controller));
    await tester.pump();
  }

  testWidgets('shows the introduction on first launch', (tester) async {
    await pumpApp(tester);

    expect(find.text('Better breaks.\nReal connections.'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);
    expect(find.text('Add a free slot'), findsNothing);
  });

  testWidgets('completes the local demo scenario', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.byKey(CampusLoopKeys.getStarted));
    await tester.pump();

    expect(find.text('Make time for a classmate.'), findsOneWidget);
    expect(find.text('No free slots added yet.'), findsOneWidget);

    await tester.tap(find.byKey(CampusLoopKeys.addFreeSlot));
    await tester.pump();

    expect(find.text('10:00–10:25'), findsOneWidget);
    await tester.tap(find.byKey(CampusLoopKeys.saveFreeSlot));
    await tester.pump();

    expect(find.text('Alex'), findsOneWidget);
    expect(find.text('Free today, 10:00–10:25'), findsOneWidget);
    expect(find.text('Coffee · Campus cafeteria'), findsOneWidget);

    await tester.tap(find.byKey(CampusLoopKeys.sendInvitation));
    await tester.pump();

    expect(find.text('Waiting for Alex to reply.'), findsOneWidget);
    expect(find.text('Campus cafeteria'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1));
    await tester.pump();

    expect(find.text('Confirmed'), findsOneWidget);
    expect(find.text('Today, 10:00–10:25'), findsOneWidget);
    expect(find.text('Campus cafeteria'), findsOneWidget);
    expect(find.text('DEMO CONTROLS'), findsNothing);

    await tester.tap(find.byKey(CampusLoopKeys.audioUpdates));
    await tester.pump();
    expect(
      find.text('Spoken updates are simulated in this build.'),
      findsOneWidget,
    );

    await tester.tap(find.byKey(CampusLoopKeys.imWalking));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pump();

    expect(find.text('Alex changed the meeting point'), findsOneWidget);
    expect(
      find.text('A spoken update was played (simulated).'),
      findsOneWidget,
    );

    await tester.tap(find.byKey(CampusLoopKeys.reviewDetails));
    await tester.pump();

    expect(find.text('Library entrance'), findsOneWidget);
    expect(find.text('Updated'), findsOneWidget);

    await tester.ensureVisible(find.byKey(CampusLoopKeys.checkIn));
    await tester.tap(find.byKey(CampusLoopKeys.checkIn));
    await tester.pump();

    expect(
      find.text("Hold the back of your phone close to Alex's NFC wristband."),
      findsOneWidget,
    );
    expect(find.text('Waiting for the wristband…'), findsOneWidget);

    await tester.tap(find.byKey(CampusLoopKeys.scanWristband));
    await tester.pump();

    expect(find.text("We couldn't read the wristband"), findsOneWidget);

    await tester.tap(find.byKey(CampusLoopKeys.retryScan));
    await tester.pump();

    expect(find.text('Waiting for the wristband…'), findsOneWidget);

    await tester.tap(find.byKey(CampusLoopKeys.scanWristband));
    await tester.pump();

    expect(find.text('Alex has checked in'), findsOneWidget);
    expect(find.text("You're both here. Enjoy the coffee."), findsOneWidget);
  });
}
