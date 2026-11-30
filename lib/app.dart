import 'package:material_ui/material_ui.dart';

import 'domain/models.dart';
import 'ui/core/campus_theme.dart';
import 'ui/features/availability/add_slot_screen.dart';
import 'ui/features/check_in/check_in_screen.dart';
import 'ui/features/demo/campus_loop_scope.dart';
import 'ui/features/demo/view_models/campus_loop_controller.dart';
import 'ui/features/home/home_screen.dart';
import 'ui/features/intro/intro_screen.dart';
import 'ui/features/invitation/invitation_sent_screen.dart';
import 'ui/features/match/find_classmate_screen.dart';
import 'ui/features/meetup/meetup_details_screen.dart';
import 'ui/features/meetup/meetup_update_screen.dart';

/// Root widget for the Campus Loop demo.
class CampusLoopApp extends StatefulWidget {
  /// Creates the app. Tests may pass a [controller].
  const CampusLoopApp({super.key, this.controller});

  /// Optional controller so widget tests can inspect demo state.
  final CampusLoopController? controller;

  @override
  State<CampusLoopApp> createState() => _CampusLoopAppState();
}

class _CampusLoopAppState extends State<CampusLoopApp> {
  late final CampusLoopController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? CampusLoopController();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CampusLoopScope(
      controller: _controller,
      child: MaterialApp(
        title: 'Campus Loop',
        debugShowCheckedModeBanner: false,
        theme: CampusTheme.light(),
        builder: (context, child) {
          return LayoutBuilder(
            builder: (context, constraints) {
              final content = child ?? const SizedBox.shrink();
              if (constraints.maxWidth <= 480) {
                return content;
              }
              return ColoredBox(
                color: const Color(0xFF1A0B16),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 390),
                    child: content,
                  ),
                ),
              );
            },
          );
        },
        home: const _DemoShell(),
      ),
    );
  }
}

class _DemoShell extends StatelessWidget {
  const _DemoShell();

  @override
  Widget build(BuildContext context) {
    final controller = CampusLoopScope.of(context);
    return PopScope(
      canPop: controller.isAtRoot,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          controller.pop();
        }
      },
      child: switch (controller.screen) {
        AppScreen.intro => const IntroScreen(),
        AppScreen.home => const HomeScreen(),
        AppScreen.addSlot => const AddSlotScreen(),
        AppScreen.findClassmate => const FindClassmateScreen(),
        AppScreen.invitationSent => const InvitationSentScreen(),
        AppScreen.meetupDetails => const MeetupDetailsScreen(),
        AppScreen.meetupUpdate => const MeetupUpdateScreen(),
        AppScreen.checkIn => const CheckInScreen(),
      },
    );
  }
}
