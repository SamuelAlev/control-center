/// Lifecycle policy for paired remote-control devices: how long an approved
/// credential stays valid.
///
/// Centralizes the duration so the create path (`pairing.mint` + the QR's
/// `PairingPayload`), the confirm path and the server connect gates agree on
/// one policy. The point is finding #3: a pairing must not be a *permanent*
/// backdoor — every credential is time-boxed. Idle sessions are bounded by the
/// install's session policy, enforced at the connect gate.
class RemotePairingLifecycle {
  RemotePairingLifecycle._();

  /// Absolute lifetime of an approved credential, measured from confirmation.
  /// After this the phone must re-pair (the desktop fails it closed).
  static const Duration credentialLifetime = Duration(days: 30);

  /// The expiry instant for a newly-confirmed credential, given [now].
  static DateTime credentialExpiry(DateTime now) => now.add(credentialLifetime);

  /// Whether [expiresAt] is in the past relative to [now]. A credential with
  /// no recorded expiry is expired: every writer stamps one, so its absence
  /// fails closed.
  static bool isExpired(DateTime? expiresAt, DateTime now) =>
      expiresAt == null || now.isAfter(expiresAt);
}
