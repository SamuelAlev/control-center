import 'package:control_center/features/auth/presentation/screens/onboarding_chrome.dart';
import 'package:control_center/l10n/app_localizations.dart';

/// One first-run step. The flow is a LIST of these rather than a fixed count,
/// because several steps do not apply to everyone: an invited member already
/// has a workspace, and only the server owner chooses the sign-in apps.
enum OnboardingStepId {
  /// Choose a username and display name (anyone who has not finished
  /// onboarding).
  you,

  /// Choose whose provider apps sign people in (server owner only).
  signIn,

  /// Connect a code-hosting forge.
  connect,

  /// Name the first workspace.
  workspace,

  /// Choose where the new workspace's tickets live (and sign in to Linear).
  tickets,

  /// Turn on sandboxed agent execution.
  sandbox,

  /// Install the on-device speech model for dictation.
  voice;

  /// The progress-bar label. Every step is named, not just the current one:
  /// the bar has to read as a map of the whole flow.
  String label(AppLocalizations l10n) => switch (this) {
    you => l10n.onboardingStepYou,
    signIn => l10n.onboardingStepSignIn,
    connect => l10n.onboardingStepConnect,
    workspace => l10n.onboardingStepWorkspace,
    tickets => l10n.onboardingStepTickets,
    sandbox => l10n.onboardingStepSandbox,
    voice => l10n.onboardingStepVoice,
  };

  /// The step's heading and lead.
  OnboardingStepCopy copy(AppLocalizations l10n) => switch (this) {
    you => OnboardingStepCopy(
      title: l10n.onboardingYouTitle,
      subtitle: l10n.onboardingYouSubtitle,
    ),
    signIn => OnboardingStepCopy(
      title: l10n.onboardingConnectTitle,
      subtitle: l10n.onboardingConnectSubtitle,
    ),
    connect => OnboardingStepCopy(
      title: l10n.letsPluginTools,
      subtitle: l10n.connectGitHubAndTicketing,
    ),
    workspace => OnboardingStepCopy(
      title: l10n.giveYourWorkAHome,
      subtitle: l10n.onboardingWorkspaceSubtitle,
    ),
    tickets => OnboardingStepCopy(
      title: l10n.onboardingTicketsTitle,
      subtitle: l10n.onboardingTicketsSubtitle,
    ),
    sandbox => OnboardingStepCopy(
      title: l10n.isolateAgentExecution,
      subtitle: l10n.onboardingSandboxSubtitle,
    ),
    voice => OnboardingStepCopy(
      title: l10n.talkToControlCenter,
      subtitle: l10n.onboardingVoiceSubtitle,
    ),
  };
}
