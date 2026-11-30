import 'package:material_ui/material_ui.dart';

import '../../../domain/models.dart';
import '../../core/campus_theme.dart';
import '../../core/widgets/campus_page.dart';
import '../../core/widgets/info_card.dart';
import '../demo/campus_loop_scope.dart';

/// Simulated NFC check-in with Alex's wristband.
class CheckInScreen extends StatelessWidget {
  /// Creates the check-in screen.
  const CheckInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CampusLoopScope.of(context);
    final status = controller.checkInStatus;

    return CampusPage(
      title: 'Check in',
      onBack: controller.goToMeetupDetails,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
        child: switch (status) {
          CheckInStatus.waiting => _WaitingState(
            onScan: controller.attemptScan,
          ),
          CheckInStatus.failed => _FailedState(onRetry: controller.retryScan),
          CheckInStatus.success => _SuccessState(onHome: controller.goHome),
        },
      ),
    );
  }
}

class _WaitingState extends StatelessWidget {
  const _WaitingState({required this.onScan});

  final VoidCallback onScan;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Text('Check in with Alex', style: textTheme.headlineSmall),
        const SizedBox(height: 12),
        Text(
          "Hold the back of your phone close to Alex's NFC wristband.",
          style: textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          'Keep your phone unlocked and hold still for a moment.',
          style: textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
        const Spacer(),
        _NfcPulse(onScan: onScan),
        const SizedBox(height: 20),
        Text(
          'Waiting for the wristband…',
          style: textTheme.titleMedium?.copyWith(color: CampusColors.muted),
        ),
        const Spacer(),
      ],
    );
  }
}

class _FailedState extends StatelessWidget {
  const _FailedState({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InfoCard(
          color: const Color(0xFFFFF0F0),
          child: Column(
            children: [
              const Icon(Icons.nfc_rounded, size: 40, color: Color(0xFFB42318)),
              const SizedBox(height: 12),
              Text(
                "We couldn't read the wristband",
                style: textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                "Hold the back of your phone close to Alex's NFC wristband and try again.",
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const Spacer(),
        FilledButton(
          key: CampusLoopKeys.retryScan,
          onPressed: onRetry,
          child: const Text('Try again'),
        ),
      ],
    );
  }
}

class _SuccessState extends StatelessWidget {
  const _SuccessState({required this.onHome});

  final VoidCallback onHome;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InfoCard(
          color: CampusColors.teal.withValues(alpha: 0.1),
          child: Column(
            children: [
              const Icon(
                Icons.check_circle_rounded,
                size: 56,
                color: CampusColors.teal,
              ),
              const SizedBox(height: 16),
              Text(
                'Alex has checked in',
                style: textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                "You're both here. Enjoy the coffee.",
                style: textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const Spacer(),
        FilledButton(onPressed: onHome, child: const Text('Back to Home')),
      ],
    );
  }
}

class _NfcPulse extends StatefulWidget {
  const _NfcPulse({required this.onScan});

  final VoidCallback onScan;

  @override
  State<_NfcPulse> createState() => _NfcPulseState();
}

class _NfcPulseState extends State<_NfcPulse>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Scan wristband',
      child: GestureDetector(
        key: CampusLoopKeys.scanWristband,
        onTap: widget.onScan,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.94, end: 1.06).animate(
            CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
          ),
          child: Container(
            width: 112,
            height: 112,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: CampusColors.lavender,
              border: Border.all(color: CampusColors.accent, width: 2),
            ),
            child: const Icon(
              Icons.nfc_rounded,
              size: 48,
              color: CampusColors.brand,
            ),
          ),
        ),
      ),
    );
  }
}
