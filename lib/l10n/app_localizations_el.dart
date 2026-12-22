// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Δεν ήταν δυνατή η αποστολή τώρα: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'Η απάντησή σας δεν παραδόθηκε. Μπορεί να έχει ήδη απαντηθεί ή ο πράκτορας σταμάτησε να περιμένει.';

  @override
  String get succeeded => 'Επιτυχής';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Επανάληψη #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'Εκκίνηση · $time';
  }

  @override
  String get agentActivityFollowingLive =>
      'Παρακολούθηση ζωντανής δραστηριότητας';

  @override
  String get agentActivityJumpToLatest => 'Μετάβαση στα πιο πρόσφατα';

  @override
  String get agentActivityLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση της δραστηριότητας αυτής της εκτέλεσης';

  @override
  String get agentActivityNotRecorded =>
      'Δεν καταγράφηκε δραστηριότητα για αυτή την εκτέλεση';

  @override
  String get agentActivityNotRecordedHint =>
      'Οι εκτελέσεις που ολοκληρώθηκαν πριν ενεργοποιηθεί η καταγραφή δραστηριότητας δεν έχουν χρονολόγιο.';

  @override
  String get agentActivityRunUnavailable =>
      'Αυτή η εκτέλεση δεν είναι πλέον διαθέσιμη';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'Υποπράκτορας του $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'Η καταγραφή δραστηριότητας δεν είναι διαθέσιμη στον συνδεδεμένο διακομιστή';

  @override
  String get agentActivityUnsupportedHint =>
      'Επανεκκινήστε την εφαρμογή ώστε να φορτώσει την τελευταία έκδοση του διακομιστή.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Ενημερώστε τον συνδεδεμένο διακομιστή και επανεκκινήστε τη διεργασία cc_server του.';

  @override
  String get agentActivityWaiting => 'Αναμονή δραστηριότητας…';

  @override
  String get created => 'Δημιουργήθηκε';

  @override
  String dictationStart(String shortcut) {
    return 'Έναρξη υπαγόρευσης ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Διακοπή υπαγόρευσης ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Κρατήστε για ομιλία ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Αφήστε για διακοπή';

  @override
  String get dictationFinalizing => 'Ολοκλήρωση…';

  @override
  String get dictationListening => 'Ακρόαση…';

  @override
  String get dictationUnavailable =>
      'Η υπαγόρευση χρειάζεται μοντέλο φωνής στον υπολογιστή του διακομιστή. Ρυθμίστε το στις ρυθμίσεις φωνής.';

  @override
  String get dictationFailedToStart =>
      'Δεν ήταν δυνατή η έναρξη της υπαγόρευσης';

  @override
  String get dictationHoldToTalkTitle => 'Κρατήστε για ομιλία';

  @override
  String get dictationHoldToTalkDescription =>
      'Κρατήστε το κουμπί μικροφώνου ή τη συντόμευση για υπαγόρευση και αφήστε για διακοπή. Όταν είναι απενεργοποιημένο, πατήστε μία φορά για έναρξη και ξανά για διακοπή.';

  @override
  String get focusConversation => 'Εστίαση στη συνομιλία';

  @override
  String get ideAgentActivity => 'Δραστηριότητα πράκτορα';

  @override
  String get keybindingPushToTalk => 'Πιέστε για ομιλία';

  @override
  String get agentPermissions => 'Δικαιώματα πρακτόρων';

  @override
  String get agentPermissionsSettingsDescription =>
      'Αποφασίστε τι μπορούν να κάνουν οι πράκτορες μόνοι τους, τι πρέπει να ρωτήσουν πρώτα και τι δεν επιτρέπεται ποτέ — ανά χώρο εργασίας ή χώρο.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Ορίστε απόφαση για κάθε είδος ενέργειας. Οι κανόνες διαδέχονται: ο χώρος υπερκαλύπτει τον χώρο εργασίας, ο χώρος εργασίας το προκαθορισμένο της λειτουργίας. Ισχύει ο πιο συγκεκριμένος κανόνας.';

  @override
  String get guardrailLoading => 'Φόρτωση κανόνων…';

  @override
  String get guardrailRulesLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση των κανόνων δικαιωμάτων.';

  @override
  String get guardrailScopeWorkspace => 'Χώρος εργασίας';

  @override
  String get guardrailScopeSpace => 'Χώρος';

  @override
  String get guardrailSelectSpace => 'Επιλέξτε χώρο';

  @override
  String get guardrailNoSpaces =>
      'Δεν υπάρχουν ακόμη χώροι σε αυτόν τον χώρο εργασίας.';

  @override
  String get guardrailClassFileDelete => 'Διαγραφή αρχείου';

  @override
  String get guardrailClassFileWriteOutsideWorktree =>
      'Εγγραφή εκτός του worktree';

  @override
  String get guardrailClassGitCommit => 'Δημιουργία commit';

  @override
  String get guardrailClassGitPush => 'Push σε απομακρυσμένο';

  @override
  String get guardrailClassPrCreate => 'Άνοιγμα pull request';

  @override
  String get guardrailClassPrPublish => 'Ενημέρωση ή συγχώνευση pull request';

  @override
  String get guardrailClassVendorSyncWrite => 'Εγγραφή σε εξωτερικό tracker';

  @override
  String get guardrailClassNetworkEgress => 'Πρόσβαση στο δίκτυο';

  @override
  String get guardrailClassSecretAccess => 'Ανάγνωση μυστικού';

  @override
  String get guardrailClassPackageInstall => 'Εγκατάσταση πακέτου';

  @override
  String get guardrailClassProcessSpawn => 'Εκτέλεση διεργασίας';

  @override
  String get guardrailClassWorkspaceMutation => 'Αλλαγή δομής χώρου εργασίας';

  @override
  String get guardrailClassEnclosureControl =>
      'Έλεγχος απομονωμένου περιβάλλοντος (σταθμός)';

  @override
  String get navRigs => 'Σταθμοί';

  @override
  String get rigsUnsupportedServer =>
      'Αυτός ο διακομιστής δεν μπορεί να φιλοξενήσει επιφάνειες rig. Ελέγξτε τις απαιτήσεις κεντρικού υπολογιστή για το μηχάνημα που θέλετε να χρησιμοποιήσετε.';

  @override
  String get rigSurfaceComputer => 'Υπολογιστής';

  @override
  String get rigSurfaceBrowser => 'Περιηγητής';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'Προσομοιωτής iOS';

  @override
  String get rigSurfaceAppWindow => 'Παράθυρο εφαρμογής';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'Ένα προσωρινό ⁨$engine⁩, απομονωμένο από το μηχάνημά σας. Ανοίξτε άλλη μηχανή για να συγκρίνετε την ίδια σελίδα δίπλα-δίπλα.';
  }

  @override
  String get rigPhaseReady => 'Έτοιμο';

  @override
  String get rigPhaseStarting => 'Εκκίνηση';

  @override
  String get rigPhaseParked => 'Σε παύση';

  @override
  String get rigPhaseClosing => 'Κλείσιμο';

  @override
  String get rigPhaseClosed => 'Κλειστό';

  @override
  String get rigPhaseFailed => 'Αποτυχία';

  @override
  String get rigPhaseUnknown => 'Άγνωστο';

  @override
  String get rigNotAccelerated => 'Εξομοιωμένο';

  @override
  String get rigAudioListen => 'Ακρόαση της μηχανής';

  @override
  String get rigAudioMute => 'Σίγαση της μηχανής';

  @override
  String get rigYouHaveControl => 'Έχετε τον έλεγχο';

  @override
  String get rigBackendAvailable => 'Διαθέσιμο';

  @override
  String get rigBackendUnavailable => 'Μη διαθέσιμο';

  @override
  String get rigEgressNotEnforced =>
      'Το δίκτυο δεν είναι απομονωμένο σε αυτό το backend — διαχειρίζεται μόνο του τη συνδεσιμότητα.';

  @override
  String get rigStartMachine => 'Εκκίνηση της μηχανής';

  @override
  String get rigStartHint =>
      'Εκκινεί ένα προσωρινό VM που μοιράζεστε με τους πράκτορες σε αυτή τη συνομιλία. Καταστρέφεται όταν κλείσει και τίποτα μέσα του δεν αγγίζει τον υπολογιστή σας.';

  @override
  String get rigStartAndroidHint =>
      'Συνδέεται σε έναν εξομοιωτή Android που εκτελείται ήδη στον διακομιστή. Η πρόσβαση στο δίκτυο δεν είναι απομονωμένη.';

  @override
  String get rigStartIosHint =>
      'Δημιουργεί έναν προσωρινό προσομοιωτή iOS σε διακομιστή macOS. Διαγράφεται όταν κλείσει το περιβάλλον δοκιμών· η πρόσβαση στο δίκτυο δεν είναι απομονωμένη.';

  @override
  String get rigTechnicalDetails => 'Τεχνικές λεπτομέρειες';

  @override
  String get rigStopMachine => 'Διακοπή της μηχανής';

  @override
  String get rigHomeButton => 'Αρχική';

  @override
  String get rigRotateClockwise => 'Περιστροφή δεξιόστροφα';

  @override
  String get rigRotateCounterclockwise => 'Περιστροφή αριστερόστροφα';

  @override
  String get rigTakeScreenshot => 'Λήψη στιγμιότυπου';

  @override
  String get rigScreenshotSaved => 'Το στιγμιότυπο αποθηκεύτηκε';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'Δεν ήταν δυνατή η αποθήκευση του στιγμιότυπου: ⁨$error⁩';
  }

  @override
  String get rigSurfaceUnavailable =>
      'Αυτός ο διακομιστής δεν μπορεί να φιλοξενήσει αυτό το είδος μηχανής.';

  @override
  String get rigTabNeedsConversation =>
      'Ανοίξτε πρώτα μια συνομιλία — μια μηχανή ανήκει σε μία, ώστε εσείς και οι πράκτορες να βλέπετε την ίδια οθόνη.';

  @override
  String get ideMenuSectionTools => 'Εργαλεία';

  @override
  String get ideMenuSectionMachines => 'Μηχανήματα';

  @override
  String get ideMenuSectionReopen => 'Επανάνοιγμα';

  @override
  String get ideMenuSearchHint => 'Αναζήτηση';

  @override
  String get ideMenuNoMatches => 'Κανένα αποτέλεσμα';

  @override
  String get rigMenuComputer => 'Υπολογιστής';

  @override
  String get rigMenuBrowser => 'Περιηγητής';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'Προσομοιωτής iOS';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return 'Κλείσιμο του $name;';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'Η μηχανή συνεχίζει στο παρασκήνιο — ανοίξτε την ξανά οποτεδήποτε από την πλαϊνή γραμμή. Τερματίστε την αν θέλετε να ελευθερώσετε τη μνήμη τώρα.';

  @override
  String get ideCloseKeepBodyShell =>
      'Η εντολή συνεχίζει στο παρασκήνιο — ανοίξτε ξανά το κέλυφος οποτεδήποτε από την πλαϊνή γραμμή. Τερματίστε την αν θέλετε να σταματήσει αυτό που κάνει τώρα.';

  @override
  String get ideCloseKeepBodyAgent =>
      'Ο πράκτορας συνεχίζει στο παρασκήνιο — ανοίξτε ξανά τη συνομιλία οποτεδήποτε από την πλαϊνή γραμμή. Διακόψτε τον αν θέλετε να τελειώσει η εκτέλεση τώρα.';

  @override
  String get ideCloseKeepRunning => 'Συνέχεια εκτέλεσης';

  @override
  String get ideCloseShutDownMachine => 'Τερματισμός';

  @override
  String get ideCloseEndShell => 'Τερματισμός κελύφους';

  @override
  String get ideCloseStopAgent => 'Διακοπή πράκτορα';

  @override
  String get rigsSettingsSubtitle =>
      'Τι μπορεί να εκκινήσει αυτός ο διακομιστής, τις βασικές εικόνες που χρειάζεται και τις μηχανές που τρέχουν τώρα';

  @override
  String get rigsCapabilitiesTitle => 'Αυτός ο διακομιστής';

  @override
  String get rigInstallIosAutomation =>
      'Εγκατάσταση γέφυρας αυτοματοποίησης iOS';

  @override
  String get rigInstallingIosAutomation =>
      'Εγκατάσταση γέφυρας αυτοματοποίησης iOS…';

  @override
  String get rigIosAutomationInstalled =>
      'Η γέφυρα αυτοματοποίησης iOS εγκαταστάθηκε';

  @override
  String get rigsImagesTitle => 'Βασικές εικόνες';

  @override
  String get rigsImagesHint =>
      'Κάθε σταθμός εκκινεί μία από αυτές τις εικόνες μόνο για ανάγνωση. Κάθε συνεδρία γράφει σε προσωρινό overlay, ώστε ένας σταθμός να μην αλλάζει ποτέ το σημείο εκκίνησης του επόμενου.';

  @override
  String get rigsRunningTitle => 'Σε λειτουργία τώρα';

  @override
  String get rigsNoneRunning => 'Δεν εκτελείται καμία μηχανή.';

  @override
  String get rigsCustomImagesTitle =>
      'Προσαρμοσμένες εικόνες (αυτός ο χώρος εργασίας)';

  @override
  String get rigsCustomImagesHint =>
      'Δείξτε το τερματικό (VM) ή τον περιηγητή (VM) στη δική σας εικόνα — επεκτείνετε τις προεπιλογές με τα εργαλεία του έργου σας ή χρησιμοποιήστε οποιαδήποτε συμβατή από registry. Οι νέες μηχανές τη χρησιμοποιούν· οι τρέχουσες κρατούν τη δική τους. Δείτε τον οδηγό σταθμών για το τι πρέπει να παρέχει μια εικόνα.';

  @override
  String get rigsCustomTerminalImageLabel => 'Εικόνα τερματικού (VM)';

  @override
  String get rigsCustomBrowserImageLabel => 'Εικόνα περιηγητή (VM)';

  @override
  String get rigsCustomImagePlaceholder =>
      'π.χ. ⁨ghcr.io/acme/dev-shell:1.2⁩ — αφήστε κενό για την προεπιλογή';

  @override
  String get rigsCustomImageInvalid =>
      'Εισαγάγετε αναφορά registry όπως ⁨repo/name:tag⁩. Τοπικές διαδρομές και αρχεία αρχείου δεν επιτρέπονται.';

  @override
  String get rigsCustomImageSaved =>
      'Αποθηκεύτηκε. Οι νέες μηχανές εκκινούν αυτή την εικόνα· οι τρέχουσες κρατούν τη δική τους.';

  @override
  String get rigsEgressTitle => 'Έξοδος περιηγητή (αυτός ο χώρος εργασίας)';

  @override
  String get rigsEgressHint =>
      'Επιπλέον κεντρικοί υπολογιστές που μπορεί να φτάσει ο απομονωμένος περιηγητής — ένας ανά γραμμή: ακριβής κεντρικός (⁨api.example.com⁩) ή μπαλαντέρ για υποτομείς (⁨*.example.com⁩). Ο ιστότοπος του προϊόντος επιτρέπεται και στις δύο περιπτώσεις. Οι νέες μηχανές παίρνουν τη λίστα· οι τρέχουσες κρατούν ό,τι είχαν στην εκκίνηση.';

  @override
  String rigsEgressInvalid(String host) {
    return 'Το «⁨$host⁩» δεν είναι έγκυρη καταχώριση κεντρικού υπολογιστή.';
  }

  @override
  String get rigsEgressSaved =>
      'Αποθηκεύτηκε. Οι νέες μηχανές περιηγητή επιτρέπουν αυτούς τους κεντρικούς· οι τρέχουσες κρατούν τους δικούς τους.';

  @override
  String get rigImageInstalled => 'Εγκατεστημένη';

  @override
  String get rigImageNotDownloaded => 'Δεν έχει ληφθεί';

  @override
  String get rigImageNotPublished => 'Δεν έχει δημοσιευτεί';

  @override
  String get rigImageNotPublishedHint =>
      'Δεν έχει δημοσιευτεί ακόμη εικόνα, επομένως δεν υπάρχει τίποτα για λήψη. Εισαγάγετε συμβατή εικόνα δίσκου για να την ενεργοποιήσετε.';

  @override
  String get rigImageDownload => 'Λήψη';

  @override
  String get rigImageDownloading => 'Λήψη…';

  @override
  String get rigImageImport => 'Εισαγωγή';

  @override
  String get rigImageImportMessage =>
      'Διαδρομή προς εικόνα δίσκου qcow2 στο σύστημα αρχείων του διακομιστή. Αντιγράφεται στην αποθήκη εικόνων, ώστε το αρχείο να μπορεί να μετακινηθεί μετά.';

  @override
  String get rigConnectingStream => 'Σύνδεση στον σταθμό';

  @override
  String get rigStreamNotAllowed => 'Δεν έχετε πρόσβαση σε αυτόν τον σταθμό.';

  @override
  String get rigStreamNotRunning => 'Αυτός ο σταθμός δεν εκτελείται πλέον.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'Η ζωντανή προβολή χρειάζεται ⁨ffmpeg⁩ σε αυτόν τον κεντρικό. Εγκαταστήστε το ⁨ffmpeg⁩ και ανοίξτε ξανά την καρτέλα.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'Η ζωντανή προβολή χρειάζεται Εγγραφή οθόνης. Παραχωρήστε την στο Control Center από τις Ρυθμίσεις συστήματος και ανοίξτε ξανά την καρτέλα.';

  @override
  String get rigStreamEnded => 'Η ζωντανή προβολή τερματίστηκε.';

  @override
  String get rigStreamFailed =>
      'Δεν ήταν δυνατό το άνοιγμα της ζωντανής προβολής.';

  @override
  String get rigStreamDisconnected => 'Δεν υπάρχει σύνδεση με διακομιστή.';

  @override
  String rigDropSendingOne(String name) {
    return 'Αντιγραφή του «⁨$name⁩» στη μηχανή…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'Αντιγραφή $count αρχείων στη μηχανή…';
  }

  @override
  String get rigTerminalDropSending => 'Αντιγραφή στη μηχανή…';

  @override
  String get rigTerminalPasteImage =>
      'Η επικολλημένη εικόνα αποθηκεύτηκε στη μηχανή';

  @override
  String get rigPortsTitle => 'Προωθημένες θύρες';

  @override
  String get rigPortsTooltip => 'Θύρες ανοιχτές μέσα σε αυτή τη μηχανή';

  @override
  String get rigPortsEmpty =>
      'Δεν ακούει τίποτα ακόμη. Ξεκινήστε έναν διακομιστή στο τερματικό — ένας διακομιστής ανάπτυξης στη θύρα 3000 εμφανίζεται εδώ.';

  @override
  String get rigPortsAdd => 'Προσθήκη θύρας';

  @override
  String get rigPortsAddHint => 'Θύρα επισκέπτη προς προώθηση (π.χ. 3000)';

  @override
  String get rigPortsAutoForward => 'Αυτόματη προώθηση θυρών';

  @override
  String get rigPortsCopyUrl => 'Αντιγραφή τοπικού URL';

  @override
  String rigPortsCopiedUrl(String url) {
    return 'Αντιγράφηκε ⁨$url⁩';
  }

  @override
  String get rigPortsStopForward => 'Διακοπή προώθησης';

  @override
  String get rigPortsExposeLan => 'Κοινή χρήση στο τοπικό δίκτυο';

  @override
  String get rigPortsLanPrivate => 'Μόνο τοπικά';

  @override
  String get rigPortsLanShared => 'Στο δίκτυο';

  @override
  String get rigPortsSetDomain => 'Ορισμός τομέα περιηγητή (.test)';

  @override
  String get rigPortsDomainHint =>
      'Τομέας για τον περιηγητή (VM), π.χ. ⁨myapp.test⁩ — προσβάσιμος εκεί, όχι στον κεντρικό';

  @override
  String get rigPortsProcessUnknown => 'άγνωστη διεργασία';

  @override
  String get rigPortsInactive => 'δεν ακούει';

  @override
  String get rigPortsTooltipHost => 'Θύρες ανοιχτές σε αυτό το τερματικό';

  @override
  String get rigPortsEmptyHost =>
      'Τίποτα δεν ακούει ακόμα σε αυτό το τερματικό. Ξεκίνα έναν διακομιστή και εμφανίζεται εδώ.';

  @override
  String get rigPortsAddHintHost => 'Θύρα για αντιστοίχιση (π.χ. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Τοπική θύρα (προαιρετικό)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port στο πρόγραμμα περιήγησης (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable =>
      'πρόγραμμα περιήγησης (VM) μη συνδεδεμένο';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port στο Android';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android μη συνδεδεμένο';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count βασικές εικόνες ακόμη προς λήψη',
      one: '1 βασική εικόνα ακόμη προς λήψη',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'Αποδοχή';

  @override
  String get guardrailDecisionPrompt => 'Ερώτηση πρώτα';

  @override
  String get guardrailDecisionDeny => 'Απόρριψη';

  @override
  String get guardrailSourceThisScope => 'Αυτό το πεδίο';

  @override
  String get guardrailSourceDefault => 'Ενσωματωμένη προεπιλογή';

  @override
  String get guardrailSourcePreset => 'Προκαθορισμένο λειτουργίας';

  @override
  String get guardrailSourceInherited => 'Κληρονομημένο';

  @override
  String get guardrailClearToInherited => 'Επαναφορά στο κληρονομημένο';

  @override
  String get guardrailWhatIf => 'Τι θα γίνει;';

  @override
  String get guardrailWhatIfDescription =>
      'Δείτε πώς οι τρέχοντες κανόνες θα επιλύσουν μια ενέργεια, με την ίδια λογική που εφαρμόζουν οι πράκτορες.';

  @override
  String get guardrailProbeActionLabel => 'Ενέργεια';

  @override
  String get guardrailProbeCommandLabel => 'Εντολή (προαιρετικά)';

  @override
  String get guardrailProbeCommandHint => 'π.χ. ⁨git push origin main⁩';

  @override
  String get guardrailProbeSpaceLabel => 'Χώρος (προαιρετικά)';

  @override
  String get guardrailProbeNone => 'Κανένα';

  @override
  String get guardrailProbeModeLabel => 'Λειτουργία';

  @override
  String get guardrailProbeResult => 'Αποτέλεσμα';

  @override
  String get guardrailProbeSource => 'Πηγή:';

  @override
  String get guardrailAdapterHarness => 'Ενσωματωμένο harness';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'κόστος';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount ανατεθειμένο';
  }

  @override
  String get obsStatDuration => 'διάρκεια';

  @override
  String get obsStatTokens => 'tokens';

  @override
  String get obsStatTools => 'εργαλεία';

  @override
  String get openAgentActivity => 'Άνοιγμα δραστηριότητας';

  @override
  String get navCalendar => 'Ημερολόγιο';

  @override
  String get serverConnection => 'Σύνδεση διακομιστή';

  @override
  String get serverModeLocal => 'Εκτέλεση σε αυτή την εφαρμογή';

  @override
  String get serverModeLocalDescription =>
      'Το Control Center εκτελεί τον δικό του διακομιστή σε αυτό το μηχάνημα και διατηρεί τα δεδομένα σας τοπικά.';

  @override
  String get serverRemoteUrl => 'URL διακομιστή';

  @override
  String get serverRemoteDeviceId => 'ID συσκευής';

  @override
  String get serverRemotePairingKey => 'Κλειδί σύζευξης';

  @override
  String get serverRemotePairingKeyHint =>
      'Επικολλήστε το κλειδί σύζευξης από τον απομακρυσμένο διακομιστή';

  @override
  String get serverSetupInviteCode => 'Κωδικός πρόσκλησης';

  @override
  String get serverSetupInviteCodeHint =>
      'Επικολλήστε κωδικό πρόσκλησης μιας χρήσης (αφήστε κενό για κλειδί σύζευξης)';

  @override
  String get serverDiscoveryTooltip => 'Εύρεση διακομιστών στο δίκτυό σας';

  @override
  String get serverDiscoveryTitle => 'Διακομιστές στο δίκτυό σας';

  @override
  String get serverDiscoverySearching => 'Αναζήτηση διακομιστών…';

  @override
  String get serverDiscoveryEmpty =>
      'Δεν βρέθηκαν διακομιστές. Ελέγξτε ότι ο διακομιστής εκτελείται και ότι αυτή η συσκευή μπορεί να τον φτάσει, και αναζητήστε ξανά.';

  @override
  String get serverDiscoveryRefresh => 'Αναζήτηση ξανά';

  @override
  String get serverListActive => 'Ενεργός';

  @override
  String get serverListSwitch => 'Εναλλαγή';

  @override
  String get serverListAddTitle => 'Προσθήκη διακομιστή';

  @override
  String get serverListRemoveActiveHint =>
      'Μεταβείτε σε άλλον διακομιστή πριν αφαιρέσετε αυτόν.';

  @override
  String get serverSwitchFailedTitle => 'Δεν ήταν δυνατή η εναλλαγή διακομιστή';

  @override
  String get serverListInsecureBadge => 'Μη ασφαλές';

  @override
  String get connectionPathLocal => 'Τοπικό';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Τερματισμός';

  @override
  String get shutdownSubtitle => 'Κλείσιμο του τοπικού διακομιστή';

  @override
  String get shutdownServiceApprovals => 'Εγκρίσεις';

  @override
  String get shutdownServiceBackgroundJobs => 'Εργασίες παρασκηνίου';

  @override
  String get shutdownServiceScheduler => 'Χρονοπρογραμματιστής εργασιών';

  @override
  String get shutdownServiceCalendar => 'Συγχρονισμός ημερολογίου';

  @override
  String get shutdownServiceWeather => 'Καιρός';

  @override
  String get shutdownServiceSoundscape => 'Ηχητικό περιβάλλον';

  @override
  String get shutdownServiceMeetings => 'Συσκέψεις';

  @override
  String get shutdownServiceVoiceModels => 'Μοντέλα φωνής';

  @override
  String get shutdownServiceNetworking => 'Δικτύωση';

  @override
  String get shutdownServicePresence => 'Παρουσία';

  @override
  String get shutdownServiceDataSync => 'Συγχρονισμός δεδομένων';

  @override
  String get shutdownServiceDeviceRelay => 'Αναμετάδοση συσκευής';

  @override
  String get shutdownServiceMcpConnections => 'Συνδέσεις MCP';

  @override
  String get shutdownServiceCodeEditors => 'Επεξεργαστές κώδικα';

  @override
  String get serverSharingTitle => 'Κοινή χρήση αυτού του διακομιστή';

  @override
  String get serverSharingDescription =>
      'Κάντε αυτόν τον διακομιστή προσβάσιμο από τις άλλες συσκευές σας. Τίποτα δεν εκτίθεται δημόσια εκτός αν ενεργοποιήσετε σήραγγα παρακάτω. Οι προσκλήσεις σύζευξης ενσωματώνουν αυτόματα τις τρέχουσες διευθύνσεις του διακομιστή — δημιουργήστε τις στις ρυθμίσεις χώρου εργασίας.';

  @override
  String get serverSharingUnavailable =>
      'Τα στοιχεία κοινής χρήσης δεν είναι διαθέσιμα σε αυτόν τον διακομιστή.';

  @override
  String get serverSharingMdnsLabel => 'Ανακάλυψη LAN';

  @override
  String get serverSharingMdnsOn =>
      'Αυτός ο διακομιστής διαφημίζεται στο τοπικό δίκτυο (mDNS)';

  @override
  String get serverSharingMdnsOff =>
      'Δεν διαφημίζεται στο τοπικό δίκτυο (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Σήραγγα';

  @override
  String get serverSharingTunnelHelper =>
      'Η ενεργοποίηση σήραγγας καθιστά αυτόν τον διακομιστή προσβάσιμο από το διαδίκτυο. Η δημόσια έκθεση είναι προαιρετική και απενεργοποιημένη από προεπιλογή.';

  @override
  String get serverSharingProviderOff => 'Ανενεργή';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'Δημόσιο URL';

  @override
  String get serverSharingTunnelStarting => 'Εκκίνηση σήραγγας…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Σφάλμα σήραγγας: ⁨$error⁩';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'Η σήραγγα είναι ενεργή. Φτάστε την στο ρυθμισμένο όνομα DNS.';

  @override
  String get serverSharingRelayLabel => 'Αναμετάδοση';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Αναμετάδοση αυτόν τον μήνα: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Ενεργές συνεδρίες αναμετάδοσης: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle =>
      'Δεν ήταν δυνατή η ενημέρωση της κοινής χρήσης';

  @override
  String get pairNewClient => 'Σύζευξη νέου πελάτη';

  @override
  String get pairClientNameHint =>
      'Ονομάστε αυτόν τον πελάτη (π.χ. φορητός εργασίας)';

  @override
  String get pairClientTypeWeb => 'Πρόγραμμα περιήγησης';

  @override
  String get pairClientTypeDesktop => 'Εφαρμογή υπολογιστή';

  @override
  String get pairClientTypePhone => 'Τηλέφωνο';

  @override
  String get pairAction => 'Σύζευξη';

  @override
  String get revoke => 'Ανάκληση';

  @override
  String get pairCredentialsIntro =>
      'Συνδέστε τον νέο πελάτη με αυτά τα στοιχεία ή ανοίξτε τον σύνδεσμο σε αυτόν.';

  @override
  String get pairLinkLabel => 'Σύνδεσμος';

  @override
  String get pairScanQr =>
      'Σαρώστε αυτόν τον κωδικό QR με την κάμερα του τηλεφώνου σας για σύζευξη.';

  @override
  String get pairServerUnreachableTitle => 'Μη προσβάσιμο';

  @override
  String get pairServerUnreachable =>
      'Άλλες συσκευές δεν μπορούν να φτάσουν αυτόν τον διακομιστή απευθείας, επομένως ένας νέος πελάτης δεν μπορεί να συνδεθεί. Ορίστε το δημόσιο URL του διακομιστή για σύζευξη περισσότερων πελατών.';

  @override
  String get serverSetupRunLocal => 'Εκτέλεση σε αυτή την εφαρμογή';

  @override
  String get serverSetupConnect => 'Σύνδεση';

  @override
  String get serverSetupInvalidUrl =>
      'Εισαγάγετε έγκυρο URL διακομιστή ⁨ws://⁩ ή ⁨wss://⁩.';

  @override
  String get serverSetupCouldNotConnect => 'Δεν ήταν δυνατή η σύνδεση';

  @override
  String get serverSetupErrorUnreachable =>
      'Δεν ήταν δυνατή η επικοινωνία με τον διακομιστή. Ελέγξτε ότι εκτελείται και ότι αυτή η συσκευή μπορεί να τον φτάσει (ίδιο δίκτυο ή αναμετάδοση).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'Η ταυτότητα του διακομιστή δεν ταιριάζει με αυτή που είναι αποθηκευμένη σε αυτή τη συσκευή. Αν ο διακομιστής επανεγκαταστάθηκε ή επαναφέρθηκε, αφαιρέστε τον αποθηκευμένο διακομιστή και κάντε σύζευξη ξανά.';

  @override
  String get serverSetupErrorAuthRejected =>
      'Ο διακομιστής απέρριψε αυτή τη συσκευή. Ελέγξτε ότι το κλειδί σύζευξης και το ID συσκευής ταιριάζουν με όσα εξέδωσε ο διακομιστής.';

  @override
  String get serverSetupErrorInviteRejected =>
      'Αυτός ο κωδικός πρόσκλησης είναι άκυρος ή έχει λήξει. Ζητήστε έναν νέο.';

  @override
  String get serverSetupErrorGeneric =>
      'Κάτι πήγε στραβά κατά τη σύνδεση. Αναπτύξτε τις τεχνικές λεπτομέρειες παρακάτω για περισσότερες πληροφορίες.';

  @override
  String get serverSetupErrorDetails => 'Τεχνικές λεπτομέρειες';

  @override
  String get serverActivityTitle => 'Δραστηριότητα διακομιστή';

  @override
  String get serverActivityStarting => 'Εκκίνηση τοπικού διακομιστή…';

  @override
  String get serverActivityConnecting => 'Σύνδεση με τον διακομιστή…';

  @override
  String get serverActivityStartFailed =>
      'Δεν ήταν δυνατή η εκκίνηση του διακομιστή';

  @override
  String get serverActivityDownloadFailed => 'Η λήψη απέτυχε';

  @override
  String get serverActivityStatusUnavailable =>
      'Δεν ήταν δυνατή η ανάγνωση της κατάστασης του μοντέλου';

  @override
  String get serverActivityPreparingModel => 'Προετοιμασία μοντέλου…';

  @override
  String get serverActivityPortInUse =>
      'Η θύρα του διακομιστή χρησιμοποιείται ήδη. Σταματήστε την άλλη διεργασία ή επιλέξτε διαφορετική θύρα στον διακομιστή.';

  @override
  String get serverActivityStartFailedHint =>
      'Ελέγξτε τις τεχνικές λεπτομέρειες και δοκιμάστε ξανά από τη ρύθμιση του διακομιστή.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ακόμη',
      one: '1 ακόμη',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count γεγονότα',
      one: '1 γεγονός',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'Σύμπτυξη ολοήμερων γεγονότων';

  @override
  String get calendarExpandAllDay => 'Ανάπτυξη ολοήμερων γεγονότων';

  @override
  String get calendarViewMonth => 'Μήνας';

  @override
  String get calendarViewWeek => 'Εβδομάδα';

  @override
  String get calendarViewAgenda => 'Ατζέντα';

  @override
  String get calendarConnectGoogle => 'Σύνδεση Google Calendar';

  @override
  String get calendarConnectDescription =>
      'Συγχρονίστε το Google Calendar για να βλέπετε γεγονότα εδώ και να λαμβάνετε ειδοποιήσεις πριν ξεκινήσουν οι συσκέψεις.';

  @override
  String get calendarDisconnect => 'Αποσύνδεση';

  @override
  String get calendarReconnect => 'Επανασύνδεση';

  @override
  String get calendarEmptyNoEvents => 'Δεν υπάρχουν γεγονότα σε αυτό το εύρος';

  @override
  String get calendarJoinMeet => 'Συμμετοχή στη σύσκεψη';

  @override
  String get calendarJoinAndRecord => 'Συμμετοχή και εγγραφή';

  @override
  String get calendarRecordFailed => 'Δεν ήταν δυνατή η έναρξη της εγγραφής';

  @override
  String get calendarFromCalendar => 'Από το ημερολόγιο';

  @override
  String get calendarLinkedMeeting => 'Συνδεδεμένη σύσκεψη';

  @override
  String get calendarToday => 'Σήμερα';

  @override
  String get calendarAllDay => 'Ολοήμερο';

  @override
  String calendarWeekNumber(int number) {
    return 'Εβδομάδα $number';
  }

  @override
  String get calendarPreviousPeriod => 'Προηγούμενο';

  @override
  String get calendarNextPeriod => 'Επόμενο';

  @override
  String calendarLastSynced(String time) {
    return 'Συγχρονίστηκε $time';
  }

  @override
  String get calendarNeverSynced => 'Δεν έχει συγχρονιστεί ακόμη';

  @override
  String get calendarSyncing => 'Συγχρονισμός…';

  @override
  String get calendarViewDay => 'Ημέρα';

  @override
  String get calendarShow => 'Εμφάνιση';

  @override
  String get calendarHide => 'Απόκρυψη';

  @override
  String get calendarRsvpGoing => 'Θα πάτε;';

  @override
  String get calendarRsvpYes => 'Ναι';

  @override
  String get calendarRsvpNo => 'Όχι';

  @override
  String get calendarRsvpMaybe => 'Ίσως';

  @override
  String get calendarRsvpFailed =>
      'Δεν ήταν δυνατή η ενημέρωση της απάντησής σας';

  @override
  String get calendarNewEvent => 'Νέο γεγονός';

  @override
  String get calendarComposerTitleHint => 'Προσθήκη τίτλου';

  @override
  String get calendarComposerStarts => 'Έναρξη';

  @override
  String get calendarComposerEnds => 'Λήξη';

  @override
  String get calendarComposerDate => 'Ημερομηνία';

  @override
  String get calendarComposerEndDate => 'Τελευταία μέρα';

  @override
  String get calendarComposerGuestsHint => 'Προσθήκη καλεσμένων με email';

  @override
  String get calendarComposerMeet => 'Προσθήκη συνδέσμου Google Meet';

  @override
  String get calendarComposerLocationHint => 'Προσθήκη τοποθεσίας';

  @override
  String get calendarComposerDescriptionHint => 'Προσθήκη περιγραφής';

  @override
  String get calendarComposerCalendar => 'Ημερολόγιο';

  @override
  String get calendarComposerTitleRequired =>
      'Προσθέστε τίτλο για να αποθηκευτεί το γεγονός';

  @override
  String get calendarComposerInvalidGuests =>
      'Μία από τις διευθύνσεις email των καλεσμένων δεν είναι έγκυρη';

  @override
  String get calendarComposerEndBeforeStart =>
      'Το γεγονός πρέπει να λήγει μετά την έναρξή του';

  @override
  String get calendarComposerSaveFailed =>
      'Δεν ήταν δυνατή η δημιουργία του γεγονότος. Δοκιμάστε ξανά.';

  @override
  String get calendarComposerGuestsNotified =>
      'Οι καλεσμένοι λαμβάνουν πρόσκληση με email από την Google.';

  @override
  String get calendarDeleteEvent => 'Διαγραφή γεγονότος';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'Διαγραφή του «$title»;';
  }

  @override
  String get calendarDeleteConfirmBody => 'Αφαιρείται από το Google Calendar.';

  @override
  String get calendarDeleteConfirmGuests =>
      'Αφαιρείται από το Google Calendar, και όλοι οι καλεσμένοι ενημερώνονται ότι ακυρώθηκε.';

  @override
  String get calendarDeleteConfirmInvite =>
      'Αφαιρείται μόνο από το ημερολόγιό σας. Ο διοργανωτής και οι άλλοι καλεσμένοι το διατηρούν.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Διαγράφεται μόνο αυτή η εμφάνιση· η υπόλοιπη σειρά παραμένει.';

  @override
  String get calendarDeleteFailed =>
      'Δεν ήταν δυνατή η διαγραφή του γεγονότος. Δοκιμάστε ξανά.';

  @override
  String get calendarMoveFailed =>
      'Δεν ήταν δυνατή η μετακίνηση του γεγονότος. Επανήλθε στην αρχική του θέση.';

  @override
  String get activityCreatedCalendarEvent =>
      'Δημιούργησε ένα γεγονός ημερολογίου';

  @override
  String get activityMovedCalendarEvent => 'Μετακίνησε ένα γεγονός ημερολογίου';

  @override
  String get activityDeletedCalendarEvent => 'Διέγραψε ένα γεγονός ημερολογίου';

  @override
  String get calendarAddAccount => 'Προσθήκη λογαριασμού ημερολογίου';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Συνδέστε λογαριασμό Google για συγχρονισμό εκδηλώσεων σε αυτόν τον χώρο. Αυτά τα ημερολόγια είναι δικά σας εδώ.';

  @override
  String get calendarSyncNow => 'Συγχρονισμός τώρα';

  @override
  String get calendarNoWorkspace =>
      'Επιλέξτε χώρο εργασίας για να δείτε το ημερολόγιό του';

  @override
  String get notificationMeetingStartsSoon => 'Η σύσκεψη ξεκινά σύντομα';

  @override
  String get notifyMeetingStartsSoon =>
      'Όταν μια σύσκεψη ημερολογίου πρόκειται να ξεκινήσει';

  @override
  String get notificationCalendarAuthExpiredTitle =>
      'Το ημερολόγιο αποσυνδέθηκε';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Επανασυνδέστε το ⁨$email⁩ για να συνεχιστεί ο συγχρονισμός';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Επανασυνδέστε το ημερολόγιό σας για να συνεχιστεί ο συγχρονισμός';

  @override
  String get notifyCalendarAuthExpired =>
      'Όταν ένας λογαριασμός ημερολογίου χρειάζεται επανασύνδεση';

  @override
  String get notificationRigStatusChanged =>
      'Ενημερώσεις απομονωμένου περιβάλλοντος';

  @override
  String get notifyRigStatusChanged =>
      'Όταν ένα απομονωμένο περιβάλλον αναλαμβάνεται, ανακτάται ή αποτυγχάνει';

  @override
  String get notificationRigTakenOver => 'Ανάληψη απομονωμένου περιβάλλοντος';

  @override
  String get notificationRigTakenOverBody =>
      'Ένα άτομο οδηγεί τη μηχανή· ο πράκτορας μπορεί να παρακολουθεί αλλά όχι να ενεργεί.';

  @override
  String get notificationRigReleased =>
      'Απελευθερώθηκε ο έλεγχος του απομονωμένου περιβάλλοντος';

  @override
  String get notificationRigReleasedBody => 'Ο πράκτορας έχει ξανά τη μηχανή.';

  @override
  String get notificationRigReclaimed => 'Ανάκτηση απομονωμένου περιβάλλοντος';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'Έμεινε αδρανές, οπότε η μηχανή έκλεισε για να ελευθερωθεί μνήμη.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'Έφτασε στο χρονικό όριο και έκλεισε.';

  @override
  String get notificationRigFailed => 'Αποτυχία απομονωμένου περιβάλλοντος';

  @override
  String get notificationRigFailedBody =>
      'Ο hypervisor σταμάτησε από κάτω. Ανοίξτε ξανά τη μηχανή για να συνεχίσετε.';

  @override
  String get calendarAlertLeadTime => 'Προειδοποίηση πριν';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'Πόσο πριν από μια σύσκεψη να ειδοποιηθείτε';

  @override
  String calendarConnectedAs(String email) {
    return 'Συνδεδεμένο ως ⁨$email⁩';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count παρευρισκόμενοι';
  }

  @override
  String get calendarEventLabel => 'Γεγονός';

  @override
  String get calendarRecurring => 'Επαναλαμβανόμενο γεγονός';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Διοργανωτής';

  @override
  String get calendarYou => 'Εσείς';

  @override
  String get calendarShowFewer => 'Εμφάνιση λιγότερων';

  @override
  String get calendarRsvpAwaiting => 'Αναμονή';

  @override
  String calendarParticipantsCount(int count) {
    return '$count συμμετέχοντες';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'Προβολή και των $count συμμετεχόντων';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count ναι';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count όχι';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count ίσως';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count σε αναμονή';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count λεπτά';
  }

  @override
  String get openInEditorPrompt => 'Άνοιγμα σε ποιον επεξεργαστή;';

  @override
  String openInIde(String editor) {
    return 'Άνοιγμα στο $editor';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'Δεν ήταν δυνατό το άνοιγμα του $editor: ⁨$error⁩';
  }

  @override
  String get profileSearchHint => 'Αναζήτηση pull requests…';

  @override
  String get stopAgentRun => 'Διακοπή εκτέλεσης';

  @override
  String get stopAgentRunConfirm =>
      'Διακοπή αυτής της εκτέλεσης; Η εργασία σε εξέλιξη χάνεται.';

  @override
  String get inProgress => 'Σε εξέλιξη';

  @override
  String get drafts => 'Πρόχειρα';

  @override
  String get sortOldest => 'Παλαιότερα';

  @override
  String get sortLargest => 'Μεγαλύτερα';

  @override
  String get prFilterTooltip => 'Φίλτρο';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ενεργά φίλτρα',
      one: '1 ενεργό φίλτρο',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Προσθήκη φίλτρου…';

  @override
  String get prFilterFieldHint => 'Φίλτρο…';

  @override
  String get prFilterCategoryStatus => 'Κατάσταση';

  @override
  String get prFilterCategoryAuthor => 'Συντάκτης';

  @override
  String get prFilterCategoryReviewer => 'Κριτές';

  @override
  String get prFilterCategoryContent => 'Περιεχόμενο';

  @override
  String get prFilterCategoryRepoOwner => 'Ιδιοκτήτης αποθετηρίου';

  @override
  String get prFilterCategoryRepoName => 'Όνομα αποθετηρίου';

  @override
  String get prFilterCategoryOpenedDate => 'Ημερομηνία ανοίγματος';

  @override
  String get prFilterCategoryUpdatedDate => 'Ημερομηνία ενημέρωσης';

  @override
  String get prFilterQuickToReview => 'Γρήγορη ανασκόπηση';

  @override
  String get prFilterClearAll => 'Καθαρισμός φίλτρων';

  @override
  String prFilterMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests',
      one: '1 pull request',
    );
    return '$_temp0';
  }

  @override
  String prFilterHiddenOptions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count επιλογές χωρίς αντιστοιχία σε pull requests',
      one: '1 επιλογή χωρίς αντιστοιχία σε pull requests',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'Ο τίτλος ή το σώμα περιέχει…';

  @override
  String get prFilterNoOptions => 'Καμία αντίστοιχη επιλογή';

  @override
  String get prFilterChipIs => 'είναι';

  @override
  String get prFilterChipIsAnyOf => 'είναι ένα από';

  @override
  String get prFilterChipContains => 'περιέχει';

  @override
  String get prFilterChipSince => 'από';

  @override
  String get prFilterAddFilterButton => 'Προσθήκη φίλτρου';

  @override
  String prFilterClearCategory(String category) {
    return 'Καθαρισμός φίλτρου $category';
  }

  @override
  String get prFilterCurrentUser => 'Τρέχων χρήστης';

  @override
  String get prStatusDraft => 'Πρόχειρο';

  @override
  String get prStatusOpen => 'Ανοιχτό';

  @override
  String get prStatusInReview => 'Σε ανασκόπηση';

  @override
  String get prStatusChangesRequested => 'Ζητήθηκαν αλλαγές';

  @override
  String get prStatusApproved => 'Εγκρίθηκε';

  @override
  String get prStatusMerged => 'Συγχωνεύθηκε';

  @override
  String get prStatusClosed => 'Κλειστό';

  @override
  String get prDateWindowDay => 'Πριν από 1 ημέρα';

  @override
  String get prDateWindowThreeDays => 'Πριν από 3 ημέρες';

  @override
  String get prDateWindowWeek => 'Πριν από 1 εβδομάδα';

  @override
  String get prDateWindowMonth => 'Πριν από 1 μήνα';

  @override
  String get prDateWindowThreeMonths => 'Πριν από 3 μήνες';

  @override
  String get prDateWindowSixMonths => 'Πριν από 6 μήνες';

  @override
  String get prDateWindowYear => 'Πριν από 1 έτος';

  @override
  String get prDisplayOptions => 'Επιλογές εμφάνισης';

  @override
  String get prDisplayGrouping => 'Ομαδοποίηση';

  @override
  String get prDisplayOrdering => 'Ταξινόμηση';

  @override
  String get prDisplayShowDrafts => 'Εμφάνιση προχείρων';

  @override
  String get prDisplayMergedWindow => 'Παράθυρο συγχώνευσης';

  @override
  String get prDisplayMergedWindowDay => 'Τελευταία ημέρα';

  @override
  String get prDisplayMergedWindowWeek => 'Τελευταία εβδομάδα';

  @override
  String get prDisplayMergedWindowMonth => 'Τελευταίος μήνας';

  @override
  String get prDisplayProperties => 'Ιδιότητες εμφάνισης';

  @override
  String get prGroupingRepository => 'Αποθετήριο';

  @override
  String get prGroupingAuthor => 'Συντάκτης';

  @override
  String get prGroupingStatus => 'Κατάσταση';

  @override
  String get prGroupingNone => 'Χωρίς ομαδοποίηση';

  @override
  String get prPropertyRepository => 'Αποθετήριο';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'Κλάδος';

  @override
  String get prPropertyUpdated => 'Ενημερώθηκε';

  @override
  String get prPropertyAuthor => 'Συντάκτης';

  @override
  String get prPropertyChecks => 'Έλεγχοι';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Σχόλια';

  @override
  String get keybindingOpenFilterMenu => 'Άνοιγμα μενού φίλτρων';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count επιλεγμένα',
      one: '1 επιλεγμένο',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'Σύνοψη';

  @override
  String get kbMove => 'μετακίνηση';

  @override
  String get kbSearch => 'αναζήτηση';

  @override
  String get kbViewed => 'προβλήθηκαν';

  @override
  String get kbCollapse => 'σύμπτυξη';

  @override
  String get appearance => 'Εμφάνιση';

  @override
  String get appearanceSettingsDescription => 'Θέμα, γλώσσα και τυπογραφία.';

  @override
  String get notificationsSettingsDescription =>
      'Επιλέξτε ποια γεγονότα πρακτόρων και χώρου εργασίας σας ειδοποιούν.';

  @override
  String get advanced => 'Για προχωρημένους';

  @override
  String get accounts => 'Λογαριασμοί';

  @override
  String get mcpServers => 'Διακομιστές MCP';

  @override
  String get remoteControlAndDevices => 'Απομακρυσμένος έλεγχος και συσκευές';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Σύζευξη τηλεφώνων και ρύθμιση του διακομιστή απομακρυσμένου ελέγχου.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'Τα μοντέλα ομιλίας και διαχωρισμού ομιλητών που φιλοξενεί αυτός ο διακομιστής.';

  @override
  String get needsSetupLabel => 'Χρειάζεται ρύθμιση';

  @override
  String get collapseSidebar => 'Σύμπτυξη πλαϊνής γραμμής';

  @override
  String get expandSidebar => 'Ανάπτυξη πλαϊνής γραμμής';

  @override
  String get filterSpacesHint => 'Φιλτράρισμα χώρων';

  @override
  String noSpacesMatch(String query) {
    return 'Κανένας χώρος δεν ταιριάζει με «$query»';
  }

  @override
  String get privacy => 'Απόρρητο';

  @override
  String get sendDiffContentTitle =>
      'Αποστολή περιεχομένου diff στον προσαρμογέα AI';

  @override
  String get diffSharingOnSubtitle =>
      'Οι ακατέργαστες γραμμές diff περιλαμβάνονται στις προτροπές των πρακτόρων για βαθύτερη ανασκόπηση.';

  @override
  String get diffSharingOffSubtitle =>
      'Οι πράκτορες χρησιμοποιούν μόνο δομημένα μεταδεδομένα (διαδρομές αρχείων, αριθμοί γραμμών, περιγραφή PR)· κανένας ακατέργαστος κώδικας δεν φεύγει από την εφαρμογή.';

  @override
  String get errorReportingTitle => 'Κοινή χρήση αναφορών σφαλμάτων';

  @override
  String get errorReportingOnSubtitle =>
      'Διαγνωστικά κατάρρευσης, σφαλμάτων και απόδοσης αποστέλλονται για τη διόρθωση σφαλμάτων.';

  @override
  String get errorReportingOffSubtitle =>
      'Τα διαγνωστικά είναι απενεργοποιημένα. Δεν αποστέλλονται αναφορές κατάρρευσης ή σφαλμάτων.';

  @override
  String get onboardingDiagnosticsTitle =>
      'Βοηθήστε στη βελτίωση του Control Center';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Στείλτε διαγνωστικά κατάρρευσης, σφαλμάτων και απόδοσης ώστε να διορθώνουμε προβλήματα γρηγορότερα. Μπορείτε να το αλλάξετε οποτεδήποτε στις Ρυθμίσεις → Απόρρητο.';

  @override
  String get usageAnalyticsTitle => 'Κοινή χρήση αναλυτικών χρήσης';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Όλοι οι πελάτες αυτού του διακομιστή στέλνουν ψευδωνυμοποιημένα συμβάντα χρήσης (οθόνες, ενέργειες, πλήθη). Ποτέ ονόματα, περιεχόμενο μηνυμάτων, διαδρομές αρχείων ή διευθύνσεις email.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'Τα αναλυτικά χρήσης είναι απενεργοποιημένα. Κανένας πελάτης αυτού του διακομιστή δεν στέλνει συμβάντα χρήσης.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'Οι πελάτες αυτού του διακομιστή στέλνουν ψευδωνυμοποιημένα συμβάντα χρήσης. Μόνο ο διαχειριστής του διακομιστή μπορεί να το αλλάξει.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'Τα αναλυτικά χρήσης είναι απενεργοποιημένα σε αυτόν τον διακομιστή. Μόνο ο διαχειριστής του διακομιστή μπορεί να το αλλάξει.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Στείλτε ψευδωνυμοποιημένα συμβάντα χρήσης από όλους τους πελάτες αυτού του διακομιστή ώστε να βλέπουμε ποιες λειτουργίες βοηθούν. Ποτέ ονόματα, περιεχόμενο μηνυμάτων, διαδρομές αρχείων ή διευθύνσεις email. Μπορείτε να το αλλάξετε οποτεδήποτε στις Ρυθμίσεις → Απόρρητο.';

  @override
  String get blocked => 'Αποκλεισμένος';

  @override
  String get idle => 'Αδρανής';

  @override
  String get noRunsYet => 'Δεν υπάρχουν ακόμη εκτελέσεις';

  @override
  String get copyPath => 'Αντιγραφή διαδρομής';

  @override
  String get copyRelativePath => 'Αντιγραφή σχετικής διαδρομής';

  @override
  String get nameRequired => 'Το όνομα είναι υποχρεωτικό';

  @override
  String get import => 'Εισαγωγή';

  @override
  String watchVideoOn(String provider) {
    return 'Παρακολούθηση βίντεο στο $provider';
  }

  @override
  String get branchTemplate => 'Πρότυπο ονόματος κλάδου';

  @override
  String get branchTemplateDescription =>
      'Μοτίβο για τον κλάδο που δημιουργείται όταν ξεκινά ένα εισιτήριο σε απομονωμένο worktree.';

  @override
  String branchTemplatePreview(String example) {
    return 'Παράδειγμα: ⁨$example⁩';
  }

  @override
  String get deletePipelineRun => 'Διαγραφή εκτέλεσης pipeline';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Διαγραφή αυτής της εκτέλεσης του «$pipeline»; Αυτή η ενέργεια δεν αναιρείται.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Σφάλμα διαγραφής εκτέλεσης pipeline: ⁨$error⁩';
  }

  @override
  String get deleteTicket => 'Διαγραφή εισιτηρίου';

  @override
  String get ticketStartNeedsSpace => 'Δεν υπάρχει χώρος για εργασία';

  @override
  String get ticketStartWithAi => 'Έναρξη με AI';

  @override
  String get ticketOpenConversation => 'Άνοιγμα συνομιλίας';

  @override
  String get ticketStartNoModelTitle => 'Δεν υπάρχει προεπιλεγμένο μοντέλο';

  @override
  String get ticketStartNoModelBody =>
      'Η έναρξη ενός εισιτηρίου με AI χρησιμοποιεί το προεπιλεγμένο μοντέλο του χώρου εργασίας, και δεν έχει οριστεί κανένα. Επιλέξτε ένα στις Ρυθμίσεις και ξεκινήστε ξανά.';

  @override
  String get ticketStartOpenModels => 'Άνοιγμα ρυθμίσεων μοντέλων';

  @override
  String deleteTicketConfirm(String title) {
    return 'Διαγραφή του «$title»; Αυτή η ενέργεια δεν αναιρείται.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Σφάλμα διαγραφής εισιτηρίου: ⁨$error⁩';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'Διαγραφή του «$name»; Τα συνδεδεμένα αποθετήρια στον δίσκο δεν επηρεάζονται.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Σφάλμα διαγραφής χώρου εργασίας: ⁨$error⁩';
  }

  @override
  String get indexCode => 'Ευρετηρίαση κώδικα';

  @override
  String get indexNoGrammars => 'Δεν έχουν εγκατασταθεί γραμματικές κώδικα';

  @override
  String get indexFailed => 'Η ευρετηρίαση απέτυχε';

  @override
  String indexedSymbolsCount(int count) {
    return '$count σύμβολα ευρετηριάστηκαν';
  }

  @override
  String get nodeConfigReducer => 'Reducer';

  @override
  String get nodeConfigReducerHelp =>
      'Πώς να συγχωνευτεί όταν αυτό το κλειδί εξόδου έχει ήδη τιμή';

  @override
  String get nodeConfigTimeoutMs => 'Χρονικό όριο (ms)';

  @override
  String get nodeConfigRetryAttempts => 'Προσπάθειες επανάληψης';

  @override
  String get nodeConfigContinueOnFail => 'Συνέχεια αν αποτύχει αυτό το βήμα';

  @override
  String get nodeConfigOutputSchema => 'Σχήμα εξόδου (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'JSON Schema που πρέπει να ικανοποιεί η έξοδος του βήματος';

  @override
  String get nodeConfigBackupRetentionDays =>
      'Διαγραφή αντιγράφων παλαιότερων από (ημέρες)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Διαγράφονται μόνο αντίγραφα αυτού του χώρου εργασίας. Εισαγάγετε θετικό αριθμό ημερών.';

  @override
  String get diffLineDisplay => 'Μεγάλες γραμμές στα diffs';

  @override
  String get diffLineDisplayDescription =>
      'Αναδίπλωση μεγάλων γραμμών ή οριζόντια κύλιση';

  @override
  String get diffLineWrap => 'Αναδίπλωση';

  @override
  String get diffLineScroll => 'Οριζόντια κύλιση';

  @override
  String get actions => 'Ενέργειες';

  @override
  String get activate => 'Ενεργοποίηση';

  @override
  String get activity => 'Δραστηριότητα';

  @override
  String get activitySearchHint => 'Αναζήτηση δραστηριότητας';

  @override
  String get activityNoMatches =>
      'Καμία δραστηριότητα δεν ταιριάζει με τα φίλτρα';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end από $total';
  }

  @override
  String get activityPreviousPage => 'Προηγούμενη σελίδα';

  @override
  String get activityNextPage => 'Επόμενη σελίδα';

  @override
  String get activityNetworkLocal => 'Localhost';

  @override
  String activityFilterIp(String ip) {
    return 'IP ⁨$ip⁩';
  }

  @override
  String activityFilterCountry(String country) {
    return 'Χώρα $country';
  }

  @override
  String get activitySavedWorkspaceLogo =>
      'Αποθηκεύτηκε το λογότυπο του χώρου εργασίας';

  @override
  String activityVerbCreated(String target) {
    return 'Δημιούργησε $target';
  }

  @override
  String activityVerbUpdated(String target) {
    return 'Ενημέρωσε $target';
  }

  @override
  String activityVerbDeleted(String target) {
    return 'Διέγραψε $target';
  }

  @override
  String activityVerbAdded(String target) {
    return 'Πρόσθεσε $target';
  }

  @override
  String activityVerbRemoved(String target) {
    return 'Αφαίρεσε $target';
  }

  @override
  String activityVerbInvited(String target) {
    return 'Προσκάλεσε $target';
  }

  @override
  String activityVerbChanged(String target) {
    return 'Άλλαξε $target';
  }

  @override
  String activityVerbStarted(String target) {
    return 'Ξεκίνησε $target';
  }

  @override
  String activityVerbStopped(String target) {
    return 'Διέκοψε $target';
  }

  @override
  String activityVerbWrote(String target) {
    return 'Έγραψε $target';
  }

  @override
  String get activityTargetAgent => 'πράκτορα';

  @override
  String get activityTargetTicket => 'εισιτήριο';

  @override
  String get activityTargetWorkspace => 'χώρο εργασίας';

  @override
  String get activityTargetRepository => 'αποθετήριο';

  @override
  String get activityTargetMember => 'μέλος';

  @override
  String get activityTargetInvite => 'πρόσκληση';

  @override
  String get activityTargetSpace => 'χώρο';

  @override
  String get activityTargetMessage => 'μήνυμα';

  @override
  String get activityTargetCache => 'cache';

  @override
  String get activityTargetFile => 'αρχείο';

  @override
  String get activityTargetPipeline => 'pipeline';

  @override
  String get activityTargetProvider => 'πάροχο';

  @override
  String get activityTargetModel => 'μοντέλο';

  @override
  String get activityTargetSkill => 'δεξιότητα';

  @override
  String get activityTargetTodo => 'εκκρεμότητα';

  @override
  String get activityTargetMeeting => 'σύσκεψη';

  @override
  String get activityTargetProject => 'έργο';

  @override
  String get activityTargetTeam => 'ομάδα';

  @override
  String get activityTargetDevice => 'συσκευή';

  @override
  String get activityTargetPreference => 'προτίμηση';

  @override
  String get activityTargetBudget => 'προϋπολογισμό';

  @override
  String activityVerbApproved(String target) {
    return 'Ενέκρινε $target';
  }

  @override
  String activityVerbArchived(String target) {
    return 'Αρχειοθέτησε $target';
  }

  @override
  String activityVerbAssigned(String target) {
    return 'Ανέθεσε $target';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'Δημιούργησε αντίγραφο ασφαλείας $target';
  }

  @override
  String activityVerbCancelled(String target) {
    return 'Ακύρωσε $target';
  }

  @override
  String activityVerbCleared(String target) {
    return 'Καθάρισε $target';
  }

  @override
  String activityVerbClosed(String target) {
    return 'Έκλεισε $target';
  }

  @override
  String activityVerbCommitted(String target) {
    return 'Έκανε commit $target';
  }

  @override
  String activityVerbCompacted(String target) {
    return 'Συμπύκνωσε $target';
  }

  @override
  String activityVerbCompleted(String target) {
    return 'Ολοκλήρωσε $target';
  }

  @override
  String activityVerbConnected(String target) {
    return 'Σύνδεσε $target';
  }

  @override
  String activityVerbContinued(String target) {
    return 'Συνέχισε $target';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'Αποσύνδεσε $target';
  }

  @override
  String activityVerbDispatched(String target) {
    return 'Απέστειλε $target';
  }

  @override
  String activityVerbDrained(String target) {
    return 'Άδειασε $target';
  }

  @override
  String activityVerbEnrolled(String target) {
    return 'Εγγράφηκε $target';
  }

  @override
  String activityVerbEstimated(String target) {
    return 'Εκτίμησε $target';
  }

  @override
  String activityVerbImported(String target) {
    return 'Εισήγαγε $target';
  }

  @override
  String activityVerbInstalled(String target) {
    return 'Εγκατέστησε $target';
  }

  @override
  String activityVerbKilled(String target) {
    return 'Τερμάτισε $target';
  }

  @override
  String activityVerbMarked(String target) {
    return 'Σήμανε $target';
  }

  @override
  String activityVerbMerged(String target) {
    return 'Συγχώνευσε $target';
  }

  @override
  String activityVerbOpened(String target) {
    return 'Άνοιξε $target';
  }

  @override
  String activityVerbPaused(String target) {
    return 'Έθεσε σε παύση $target';
  }

  @override
  String activityVerbPolled(String target) {
    return 'Ανέκτησε $target';
  }

  @override
  String activityVerbPrepared(String target) {
    return 'Προετοίμασε $target';
  }

  @override
  String activityVerbProcessed(String target) {
    return 'Επεξεργάστηκε $target';
  }

  @override
  String activityVerbPublished(String target) {
    return 'Δημοσίευσε $target';
  }

  @override
  String activityVerbRefined(String target) {
    return 'Βελτίωσε $target';
  }

  @override
  String activityVerbRefreshed(String target) {
    return 'Ανανέωσε $target';
  }

  @override
  String activityVerbRegistered(String target) {
    return 'Καταχώρισε $target';
  }

  @override
  String activityVerbRenamed(String target) {
    return 'Μετονόμασε $target';
  }

  @override
  String activityVerbReordered(String target) {
    return 'Αναδιάταξε $target';
  }

  @override
  String activityVerbResponded(String target) {
    return 'Απάντησε σε $target';
  }

  @override
  String activityVerbRestored(String target) {
    return 'Επανέφερε $target';
  }

  @override
  String activityVerbResumed(String target) {
    return 'Συνέχισε $target';
  }

  @override
  String activityVerbRetried(String target) {
    return 'Επανέλαβε $target';
  }

  @override
  String activityVerbReverted(String target) {
    return 'Αναίρεσε $target';
  }

  @override
  String activityVerbReviewed(String target) {
    return 'Ανασκόπησε $target';
  }

  @override
  String activityVerbRan(String target) {
    return 'Εκτέλεσε $target';
  }

  @override
  String activityVerbSelected(String target) {
    return 'Επέλεξε $target';
  }

  @override
  String activityVerbSent(String target) {
    return 'Έστειλε $target';
  }

  @override
  String activityVerbStaged(String target) {
    return 'Προετοίμασε $target';
  }

  @override
  String activityVerbSteered(String target) {
    return 'Κατεύθυνε $target';
  }

  @override
  String activityVerbSubmitted(String target) {
    return 'Υπέβαλε $target';
  }

  @override
  String activityVerbSynced(String target) {
    return 'Συγχρόνισε $target';
  }

  @override
  String activityVerbToggled(String target) {
    return 'Εναλλάχθηκε $target';
  }

  @override
  String activityVerbUninstalled(String target) {
    return 'Απεγκατέστησε $target';
  }

  @override
  String activityVerbUnstaged(String target) {
    return 'Αφαίρεσε από την προετοιμασία $target';
  }

  @override
  String get activityTargetActionPolicy => 'πολιτική ενεργειών';

  @override
  String get activityTargetGoalRun => 'εκτέλεση στόχου';

  @override
  String get activityTargetRunLog => 'ημερολόγιο εκτέλεσης';

  @override
  String get activityTargetWorkingMemory => 'μνήμη εργασίας';

  @override
  String get activityTargetRoutingPolicy => 'πολιτική δρομολόγησης';

  @override
  String get activityTargetAutonomy => 'αυτονομία';

  @override
  String get activityTargetCalendar => 'ημερολόγιο';

  @override
  String get activityTargetChecker => 'ελεγκτή';

  @override
  String get activityTargetEditor => 'επεξεργαστή';

  @override
  String get activityTargetConfirmation => 'επιβεβαίωση';

  @override
  String get activityTargetTunnel => 'σήραγγα';

  @override
  String get activityTargetConversation => 'συνομιλία';

  @override
  String get activityTargetCredentials => 'διαπιστευτήρια';

  @override
  String get activityTargetDictation => 'υπαγόρευση';

  @override
  String get activityTargetAgentRun => 'εκτέλεση πράκτορα';

  @override
  String get activityTargetEvalSuite => 'σουίτα αξιολόγησης';

  @override
  String get activityTargetWorker => 'εργάτη';

  @override
  String get activityTargetWorktree => 'worktree';

  @override
  String get activityTargetMcpServer => 'διακομιστή MCP';

  @override
  String get activityTargetMemoryAccessGrant => 'άδεια πρόσβασης μνήμης';

  @override
  String get activityTargetMemoryDomain => 'τομέα μνήμης';

  @override
  String get activityTargetMemoryFact => 'γεγονός μνήμης';

  @override
  String get activityTargetMemoryPolicy => 'πολιτική μνήμης';

  @override
  String get activityTargetFeed => 'ροή';

  @override
  String get activityTargetNote => 'σημείωση';

  @override
  String get activityTargetPipelineRun => 'εκτέλεση pipeline';

  @override
  String get activityTargetPipelineTrigger => 'έναυσμα pipeline';

  @override
  String get activityTargetPlan => 'σχέδιο';

  @override
  String get activityTargetPullRequest => 'pull request';

  @override
  String get activityTargetReview => 'ανασκόπηση';

  @override
  String get activityTargetProcess => 'διεργασία';

  @override
  String get activityTargetProviderPolicy => 'πολιτική παρόχου';

  @override
  String get activityTargetReaction => 'αντίδραση';

  @override
  String get activityTargetReviewSpace => 'χώρο ανασκόπησης';

  @override
  String get activityTargetReviewStudio => 'στούντιο ανασκόπησης';

  @override
  String get activityTargetServerData => 'δεδομένα διακομιστή';

  @override
  String get activityTargetSoundscape => 'ηχητικό περιβάλλον';

  @override
  String get activityTargetSession => 'συνεδρία';

  @override
  String get activityTargetTerminal => 'τερματικό';

  @override
  String get activityTargetTicketLink => 'σύνδεσμο εισιτηρίου';

  @override
  String get activityTargetTicketSync => 'συγχρονισμό εισιτηρίου';

  @override
  String get activityTargetProfile => 'προφίλ';

  @override
  String get activityTargetVoiceProfile => 'προφίλ φωνής';

  @override
  String get activityTargetWeather => 'πρόγνωση καιρού';

  @override
  String get activityTargetWorkProduct => 'προϊόν εργασίας';

  @override
  String get activityChangedMemberRole => 'Άλλαξε τον ρόλο ενός μέλους';

  @override
  String get activityChangedMemberRepoAccess =>
      'Άλλαξε την πρόσβαση αποθετηρίου ενός μέλους';

  @override
  String get activityRefreshedWeather => 'Ανανέωσε την πρόγνωση καιρού';

  @override
  String get activitySetWeatherLocation => 'Όρισε την τοποθεσία καιρού';

  @override
  String get activityClearedWeatherLocation => 'Καθάρισε την τοποθεσία καιρού';

  @override
  String get activityMarkedAllArticlesRead =>
      'Σήμανε όλα τα άρθρα ως αναγνωσμένα';

  @override
  String get activityMarkedArticleRead => 'Σήμανε ένα άρθρο ως αναγνωσμένο';

  @override
  String get activityUpdatedSavedArticle => 'Ενημέρωσε ένα αποθηκευμένο άρθρο';

  @override
  String get activityTookOverSession => 'Ανέλαβε τη συνεδρία';

  @override
  String get activityHandedBackSession => 'Παρέδωσε πίσω τη συνεδρία';

  @override
  String get activityCommittedAndPushed => 'Έκανε commit και push';

  @override
  String get activityBackedUpServer =>
      'Δημιούργησε αντίγραφο ασφαλείας των δεδομένων του διακομιστή';

  @override
  String get activityRespondedToInvitation =>
      'Απάντησε στην πρόσκληση γεγονότος';

  @override
  String get activityDisconnectedCalendar => 'Αποσύνδεσε το ημερολόγιο';

  @override
  String get activityMarkedFileViewed => 'Σήμανε ένα αρχείο ως προβλημένο';

  @override
  String get activityRespondedToApproval => 'Απάντησε σε αίτημα έγκρισης';

  @override
  String get activityChangedTunnel => 'Άλλαξε τη ρύθμιση σήραγγας';

  @override
  String get activitySentMessageToAgent => 'Έστειλε μήνυμα στον πράκτορα';

  @override
  String get activityOpenedReviewSpace => 'Άνοιξε τον χώρο ανασκόπησης';

  @override
  String get activityOpenedStandingConversation => 'Άνοιξε τη μόνιμη συνομιλία';

  @override
  String get activityStartedRecording => 'Ξεκίνησε την εγγραφή';

  @override
  String get activityStoppedRecording => 'Διέκοψε την εγγραφή';

  @override
  String get activityToggledMcpServer => 'Εναλλάχθηκε ο διακομιστής MCP';

  @override
  String get activitySavedApiKey => 'Αποθήκευσε ένα κλειδί API';

  @override
  String get activityRemovedProviderCredential =>
      'Αφαίρεσε διαπιστευτήρια παρόχου';

  @override
  String get activityUpdatedLinkedRepos =>
      'Ενημέρωσε τα συνδεδεμένα αποθετήρια';

  @override
  String get activityUnlinkedRepo => 'Αποσύνδεσε ένα αποθετήριο';

  @override
  String get activityUpdatedActionItem => 'Ενημέρωσε ένα στοιχείο ενέργειας';

  @override
  String get activityAdoptedFirstModelPick =>
      'Επιλέχθηκε ένα μοντέλο, που έγινε η προεπιλογή του χώρου εργασίας';

  @override
  String adRulesCount(int count) {
    return '$count κανόνες διαφημίσεων';
  }

  @override
  String get adapter => 'Προσαρμογέας';

  @override
  String get adapters => 'Προσαρμογείς';

  @override
  String get adaptersAutoDetected =>
      'Αυτόματα ανιχνευμένοι εκτελεστές πρακτόρων σε αυτό το μηχάνημα. Εγκαταστήστε τυχόν ελλείποντα εργαλεία CLI για επιπλέον εκτελεστές.';

  @override
  String get add => 'Προσθήκη';

  @override
  String get addAComment => 'Προσθήκη σχολίου';

  @override
  String get addAReaction => 'Προσθήκη αντίδρασης';

  @override
  String get addASuggestion => 'Προσθήκη πρότασης';

  @override
  String get addEmoji => 'Προσθήκη emoji';

  @override
  String get addFeed => 'Προσθήκη ροής';

  @override
  String get addressBarHint => 'Εισαγάγετε URL';

  @override
  String get addFromFile => 'Προσθήκη από αρχείο';

  @override
  String get addGif => 'Προσθήκη GIF';

  @override
  String get addLocalCheckoutDescription =>
      'Προσθέστε ένα τοπικό checkout για να αρχίσετε να το στοχεύετε από αυτόν τον χώρο εργασίας.';

  @override
  String get addRepository => 'Προσθήκη αποθετηρίου';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Προσθήκη $count αποθετηρίων',
      one: 'Προσθήκη αποθετηρίου',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'Περιηγηθείτε στους φακέλους του μηχανήματος που εκτελεί τον διακομιστή και επιλέξτε τα git checkouts προς καταχώριση.';

  @override
  String get selectThisFolder => 'Επιλογή αυτού του φακέλου';

  @override
  String get deselectThisFolder => 'Αποεπιλογή αυτού του φακέλου';

  @override
  String get goUp => 'Επάνω';

  @override
  String get noSubfoldersHere => 'Δεν υπάρχουν υποφάκελοι εδώ';

  @override
  String get notAGitRepository => 'Αυτός ο φάκελος δεν είναι αποθετήριο git.';

  @override
  String get addToken => 'Προσθήκη token';

  @override
  String get addWorkspace => 'Προσθήκη χώρου εργασίας';

  @override
  String get addWorkspaceEllipsis => 'Προσθήκη χώρου εργασίας…';

  @override
  String get added => 'Προστέθηκε';

  @override
  String get addingEllipsis => 'Προσθήκη…';

  @override
  String get agent => 'Πράκτορας';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count συνομιλίες',
      one: '$count συνομιλία',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σε εξέλιξη',
      one: '1 σε εξέλιξη',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'Εμφάνιση θυγατρικών συνομιλιών';

  @override
  String get conversationHideChildren => 'Απόκρυψη θυγατρικών συνομιλιών';

  @override
  String conversationTreeMenu(String title) {
    return 'Επιλογές για $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'Άνοιγμα $parent';
  }

  @override
  String get childConversationParent => 'Γονική συνομιλία';

  @override
  String get childConversationClose => 'Κλείσιμο';

  @override
  String get childConversationTask => 'Εργασία';

  @override
  String get agentName => 'Όνομα πράκτορα';

  @override
  String get agents => 'Πράκτορες';

  @override
  String get usersMentionSection => 'Άτομα';

  @override
  String get ticketsMentionSection => 'Εισιτήρια';

  @override
  String get pullRequestsMentionSection => 'Pull requests';

  @override
  String get meetingsMentionSection => 'Συσκέψεις';

  @override
  String get entityRefTicketFallback => 'Εισιτήριο';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'Σύσκεψη';

  @override
  String get aiReview => 'Ανασκόπηση AI';

  @override
  String get all => 'Όλα';

  @override
  String get allCommits => 'Όλα τα commits';

  @override
  String get allSources => 'Όλες οι πηγές';

  @override
  String get allow => 'Αποδοχή';

  @override
  String get apiKeys => 'Κλειδιά API';

  @override
  String get appFont => 'Γραμματοσειρά εφαρμογής';

  @override
  String get appLogLevelDebugDescription =>
      'Προσθέτει λεπτομερή ίχνη — για ανάπτυξη.';

  @override
  String get appLogLevelDebugLabel => 'Debug';

  @override
  String get appLogLevelErrorDescription =>
      'Μόνο απροσδόκητα σφάλματα και εξαιρέσεις.';

  @override
  String get appLogLevelErrorLabel => 'Σφάλμα';

  @override
  String get appLogLevelInfoDescription =>
      'Προσθέτει μηνύματα κύκλου ζωής και κατάστασης.';

  @override
  String get appLogLevelInfoLabel => 'Πληροφορίες';

  @override
  String get appLogLevelNoneDescription => 'Καμία έξοδος κονσόλας.';

  @override
  String get appLogLevelNoneLabel => 'Καμία';

  @override
  String get appLogLevelVerboseDescription =>
      'Τα πάντα. Εξαιρετικά θορυβώδες — μόνο για αποσφαλμάτωση.';

  @override
  String get appLogLevelVerboseLabel => 'Λεπτομερές';

  @override
  String get appLogLevelWarningDescription =>
      'Προσθέτει προειδοποιήσεις και ανακτήσιμα προβλήματα.';

  @override
  String get appLogLevelWarningLabel => 'Προειδοποίηση';

  @override
  String get appearanceLanguage => 'Εμφάνιση και γλώσσα';

  @override
  String get apply => 'Εφαρμογή';

  @override
  String get approve => 'Έγκριση';

  @override
  String get quickApprovePullRequest => 'Έγκριση αυτού του pull request';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String get agentApprovalRequired => 'Απαιτείται έγκριση';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ακόμη σε αναμονή',
      one: '1 ακόμη σε αναμονή',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'Εγκρίθηκε';

  @override
  String get articleNoun => 'Άρθρο';

  @override
  String get articlesSubscribed =>
      'Άρθρα από τις ροές στις οποίες είστε εγγεγραμμένοι.';

  @override
  String get askAi => 'Ερώτηση AI';

  @override
  String get askAiReviewDescription =>
      'Ζητήστε από την AI να ανασκοπήσει αυτό το PR';

  @override
  String get assignees => 'Ανατεθειμένοι';

  @override
  String get attachImage => 'Επισύναψη εικόνας';

  @override
  String get audioInput => 'Είσοδος ήχου';

  @override
  String get audioOutput => 'Έξοδος ήχου';

  @override
  String get authenticationToken => 'Token ελέγχου ταυτότητας';

  @override
  String get autoRecommended => 'Αυτόματο (συνιστάται)';

  @override
  String get available => 'Διαθέσιμο';

  @override
  String get back => 'Πίσω';

  @override
  String get backLabel => 'Πίσω';

  @override
  String get backend => 'Backend';

  @override
  String get blockAdsTrackers =>
      'Αποκλεισμός διαφημίσεων, ιχνηλατών και banner cookies';

  @override
  String get blocking => 'Αποκλεισμός';

  @override
  String get bookmarkLabel => 'Σελιδοδείκτης';

  @override
  String get briefDescription => 'Σύντομη περιγραφή';

  @override
  String get bugLabel => 'Σφάλμα';

  @override
  String get bundledDefaultsNeverUpdated =>
      'Ενσωματωμένες προεπιλογές — χωρίς ενημέρωση';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get cancelEdit => 'Ακύρωση επεξεργασίας';

  @override
  String get categoryNavigation => 'Πλοήγηση';

  @override
  String get change => 'Αλλαγή';

  @override
  String get changesRequested => 'Ζητήθηκαν αλλαγές';

  @override
  String get spacesMentionSection => 'Χώροι';

  @override
  String get checkForUpdates => 'Έλεγχος ενημερώσεων';

  @override
  String get checking => 'Έλεγχος';

  @override
  String get checkingEllipsis => 'Έλεγχος…';

  @override
  String get chooseAppFont => 'Επιλογή γραμματοσειράς εφαρμογής';

  @override
  String get chooseCodeFont => 'Επιλογή γραμματοσειράς κώδικα';

  @override
  String get clear => 'Καθαρισμός';

  @override
  String get clickToRetry => 'Κάντε κλικ για επανάληψη';

  @override
  String get close => 'Κλείσιμο';

  @override
  String get closeEsc => 'Κλείσιμο (Esc)';

  @override
  String get closeReader => 'Κλείσιμο αναγνώστη';

  @override
  String get closed => 'Κλειστό';

  @override
  String get codeFont => 'Γραμματοσειρά κώδικα';

  @override
  String get codeFontLigatures => 'Συμπλέγματα γραμματοσειράς κώδικα';

  @override
  String get codeFontLigaturesDescription =>
      'Απόδοση προγραμματιστικών συμπλεγμάτων (=>, !=, ->) ως ενωμένα γλυφικά στον κώδικα και τα diffs';

  @override
  String get markdownTabSize => 'Μέγεθος Tab';

  @override
  String get markdownTabSizeDescription =>
      'Κενά που εισάγει το πλήκτρο Tab κατά τη συγγραφή Markdown';

  @override
  String get collapse => 'Σύμπτυξη';

  @override
  String get commandPalette => 'Παλέτα εντολών';

  @override
  String get commandPaletteOrgMembers => 'Μέλη οργανισμού';

  @override
  String get commandPaletteBrowseTeam => 'Περιήγηση ομάδας';

  @override
  String get commandPaletteBrowseTeamDesc =>
      'Προβολή όλων των μελών του οργανισμού';

  @override
  String get compactDone =>
      'Η συνομιλία συμπυκνώθηκε. Το παλαιότερο ιστορικό διπλώθηκε σε σύνοψη.';

  @override
  String get compactNothing =>
      'Δεν υπάρχει ακόμη τίποτα για συμπύκνωση. Η συνομιλία είναι ακόμα σύντομη.';

  @override
  String get compactBusy =>
      'Ένας πράκτορας εργάζεται ακόμα. Συμπυκνώστε όταν τελειώσει η σειρά.';

  @override
  String get compactUnavailable =>
      'Η συμπύκνωση δεν είναι διαθέσιμη σε αυτόν τον διακομιστή.';

  @override
  String get commandsMentionSection => 'Εντολές';

  @override
  String get comment => 'Σχόλιο';

  @override
  String get commentOnThisFile => 'Σχόλιο σε αυτό το αρχείο';

  @override
  String get commented => 'Σχολιάστηκε';

  @override
  String get commits => 'Commits';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'Εμφάνιση των τελευταίων $loaded από $total commits';
  }

  @override
  String get prCloneProgressCloningTitle => 'Κλωνοποίηση αποθετηρίου';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'Αυτό το PR αλλάζει $fileCount αρχεία, που υπερβαίνει το όριο API του GitHub. Κλωνοποίηση του αποθετηρίου τοπικά…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'Αυτό το PR υπερβαίνει το όριο αρχείων του GitHub API. Κλωνοποίηση του αποθετηρίου τοπικά…';

  @override
  String get prCloneProgressFetchingTitle => 'Ανάκτηση refs του PR';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Ανάκτηση του βασικού κλάδου και του head ref του PR…';

  @override
  String get prCloneProgressComputingTitle => 'Υπολογισμός diff';

  @override
  String get prCloneProgressComputingSubtitle => 'Εκτέλεση git diff τοπικά…';

  @override
  String get prCloneProgressErrorTitle => 'Αποτυχία φόρτωσης diff';

  @override
  String get prCloneProgressErrorSubtitle =>
      'Προέκυψε σφάλμα κατά την κλωνοποίηση ή τον υπολογισμό του diff. Δοκιμάστε ανανέωση.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Ακόμη σε εξέλιξη… πέρασαν $elapsed';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Εμπιστοσύνη: $percent%';
  }

  @override
  String get configuredLabel => 'Ρυθμίστηκε.';

  @override
  String get confirmedBy => 'Επιβεβαιώθηκε από';

  @override
  String get consensus => 'Συναίνεση';

  @override
  String get contentHint => 'Τι πρέπει να θυμάται';

  @override
  String get contentLabel => 'Περιεχόμενο';

  @override
  String get contentMarkdown => 'Περιεχόμενο (Markdown)';

  @override
  String get continueLabel => 'Συνέχεια';

  @override
  String get conversationMode => 'Λειτουργία';

  @override
  String cookieRulesCount(int count) {
    return '$count κανόνες cookie';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'Πληκτρολογήστε $value για επιβεβαίωση.';
  }

  @override
  String get copied => 'Αντιγράφηκε!';

  @override
  String get copy => 'Αντιγραφή';

  @override
  String get copyAddress => 'Αντιγραφή διεύθυνσης';

  @override
  String get copyBaseBranchTooltip => 'Αντιγραφή ονόματος βασικού κλάδου';

  @override
  String get copyHeadBranchTooltip => 'Αντιγραφή ονόματος κλάδου head';

  @override
  String couldNotListDevices(String error) {
    return 'Δεν ήταν δυνατή η λίστα συσκευών: ⁨$error⁩';
  }

  @override
  String get create => 'Δημιουργία';

  @override
  String get createOrSelectWorkspace =>
      'Δημιουργήστε ή επιλέξτε χώρο εργασίας πριν προσθέσετε αποθετήρια.';

  @override
  String get createPullRequest => 'Δημιουργία pull request';

  @override
  String get createdByMe => 'Δημιουργήθηκαν από εμένα';

  @override
  String get currentParticipants => 'Τρέχοντες συμμετέχοντες';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count ημέρες',
      one: 'πριν από 1 ημέρα',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Απενεργοποίηση';

  @override
  String get delete => 'Διαγραφή';

  @override
  String get deleteSpace => 'Διαγραφή χώρου';

  @override
  String deleteConfirmName(String name) {
    return 'Διαγραφή του «$name»;';
  }

  @override
  String get deleteFact => 'Διαγραφή γεγονότος';

  @override
  String get deleteFeedBody =>
      'Αυτό αφαιρεί τη ροή και όλα τα αποθηκευμένα άρθρα της. Θα αφαιρεθούν και τα άρθρα με σελιδοδείκτη από αυτή τη ροή.';

  @override
  String deleteFeedConfirm(String name) {
    return 'Διαγραφή του «$name»;';
  }

  @override
  String get deletePolicy => 'Διαγραφή πολιτικής';

  @override
  String get deletePolicyConfirm =>
      'Διαγραφή αυτής της πολιτικής; Αυτή η ενέργεια δεν αναιρείται.';

  @override
  String deleteTopicConfirm(String topic) {
    return 'Διαγραφή του «$topic»; Αυτή η ενέργεια δεν αναιρείται.';
  }

  @override
  String get deleteWorkspace => 'Διαγραφή χώρου εργασίας';

  @override
  String get deny => 'Απόρριψη';

  @override
  String get detailsLabel => 'Λεπτομέρειες';

  @override
  String get descriptionLabel => 'Περιγραφή';

  @override
  String detectedBackend(String label) {
    return 'Ανιχνεύθηκε: $label';
  }

  @override
  String get detectedRunners => 'Ανιχνευμένοι εκτελεστές';

  @override
  String get detectingInputDevices => 'Ανίχνευση συσκευών εισόδου…';

  @override
  String detectionFailed(String error) {
    return 'Η ανίχνευση απέτυχε: ⁨$error⁩';
  }

  @override
  String get disabled => 'Απενεργοποιημένο';

  @override
  String get discover => 'Ανακάλυψη';

  @override
  String get dismissed => 'Απορρίφθηκε';

  @override
  String get domainHint => 'π.χ. ⁨api-performance⁩';

  @override
  String get domainLabel => 'Τομέας';

  @override
  String get download => 'Λήψη';

  @override
  String get downloadingLabel => 'Λήψη';

  @override
  String downloadingModel(int pct) {
    return 'Λήψη μοντέλου… $pct%';
  }

  @override
  String get draft => 'Πρόχειρο';

  @override
  String get draftLabel => 'Πρόχειρο';

  @override
  String get edit => 'Επεξεργασία';

  @override
  String get edited => 'επεξεργάστηκε';

  @override
  String get editMessage => 'Επεξεργασία μηνύματος';

  @override
  String get revertToThere => 'Επαναφορά έως εκεί';

  @override
  String get sendAsNewMessage => 'Αποστολή ως νέο μήνυμα';

  @override
  String get editMessageChoiceBody =>
      'Η επαναφορά κρύβει τα μηνύματα μετά από αυτό και επαναφέρει τα αρχεία του πράκτορα. Μπορείτε να την αναιρέσετε. Η αποστολή ως νέο μήνυμα αφήνει τη συζήτηση ως έχει.';

  @override
  String get deleteMessage => 'Διαγραφή μηνύματος';

  @override
  String get deleteMessageConfirm =>
      'Διαγραφή αυτού του μηνύματος; Αυτή η ενέργεια δεν αναιρείται.';

  @override
  String get messageDeleted => 'Το μήνυμα διαγράφηκε';

  @override
  String get searchInConversation => 'Αναζήτηση στη συνομιλία';

  @override
  String get searchMessagesHint => 'Αναζήτηση μηνυμάτων…';

  @override
  String get noMessagesFound => 'Δεν βρέθηκαν μηνύματα';

  @override
  String get editFact => 'Επεξεργασία γεγονότος';

  @override
  String get editPolicy => 'Επεξεργασία πολιτικής';

  @override
  String get editSuggestedCodeHint => 'Επεξεργασία προτεινόμενου κώδικα…';

  @override
  String get editSuggestion => 'Επεξεργασία πρότασης';

  @override
  String get egArchitect => 'π.χ. architect';

  @override
  String get egControlCenter => 'π.χ. ⁨control-center⁩';

  @override
  String get egPlatform => 'π.χ. Platform';

  @override
  String get egSamuelAlev => 'π.χ. SamuelAlev';

  @override
  String get egTheVerge => 'π.χ. The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'Η εγκατάσταση απέτυχε: ⁨$error⁩';
  }

  @override
  String get embeddingInstalled =>
      'Το τοπικό μοντέλο ενσωμάτωσης εγκαταστάθηκε. Η υβριδική αναζήτηση είναι ενεργή.';

  @override
  String get embeddingModel => 'Μοντέλο ενσωμάτωσης (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Δεν είναι εγκατεστημένο. Η αναζήτηση περιορίζεται σε λέξεις-κλειδιά μέχρι να ενεργοποιηθεί.';

  @override
  String get embeddingRedownloadBody =>
      'Τα υπάρχοντα αρχεία μοντέλου θα διαγραφούν και θα ληφθούν ξανά. Η σημασιολογική αναζήτηση δεν θα είναι διαθέσιμη μέχρι να ολοκληρωθεί η λήψη.';

  @override
  String get embeddingRemoveBody =>
      'Η σημασιολογική αναζήτηση θα απενεργοποιηθεί μέχρι να το επανεγκαταστήσετε. Μπορείτε να το εγκαταστήσετε ξανά οποτεδήποτε.';

  @override
  String get speakerDiarization => 'Διαχωρισμός ομιλητών';

  @override
  String get diarizationModel => 'Μοντέλο διαχωρισμού ομιλητών';

  @override
  String get diarizationInstalled =>
      'Εγκατεστημένο — ονομάζει μεμονωμένους ομιλητές στα πρακτικά συσκέψεων';

  @override
  String get diarizationNotInstalled =>
      'Δεν είναι εγκατεστημένο — οι ομιλητές συσκέψεων δεν θα διαχωρίζονται';

  @override
  String diarizationInstallFailed(String error) {
    return 'Η εγκατάσταση απέτυχε: ⁨$error⁩';
  }

  @override
  String get redownloadDiarizationModel =>
      'Επανάληψη λήψης μοντέλου διαχωρισμού';

  @override
  String get diarizationRedownloadBody =>
      'Αυτό αφαιρεί τα τρέχοντα μοντέλα διαχωρισμού και τα κατεβάζει ξανά.';

  @override
  String get removeDiarizationModel => 'Αφαίρεση μοντέλου διαχωρισμού';

  @override
  String get diarizationRemoveBody =>
      'Αυτό διαγράφει τα μοντέλα διαχωρισμού στη συσκευή. Τα πρακτικά συσκέψεων που έχουν ήδη παραχθεί δεν επηρεάζονται.';

  @override
  String get enableNotifications => 'Ενεργοποίηση ειδοποιήσεων';

  @override
  String get enableSandboxing => 'Ενεργοποίηση sandbox';

  @override
  String get enabled => 'Ενεργοποιημένο';

  @override
  String errorWithDetail(String error) {
    return 'Σφάλμα: ⁨$error⁩';
  }

  @override
  String get expand => 'Ανάπτυξη';

  @override
  String extractingModel(int pct) {
    return 'Εξαγωγή μοντέλου… $pct%';
  }

  @override
  String get fact => 'Γεγονός';

  @override
  String factCount(int count) {
    return '$count γεγονός';
  }

  @override
  String factCountPlural(int count) {
    return '$count γεγονότα';
  }

  @override
  String get facts => 'Γεγονότα';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount γεγονότα · $policyCount πολιτικές';
  }

  @override
  String get failed => 'Αποτυχία';

  @override
  String get failedToLoad => 'Αποτυχία φόρτωσης';

  @override
  String failedToLoadFeeds(String error) {
    return 'Αποτυχία φόρτωσης ροών: ⁨$error⁩';
  }

  @override
  String get failedToLoadGifs => 'Αποτυχία φόρτωσης GIF';

  @override
  String failedToLoadLogs(String error) {
    return 'Αποτυχία φόρτωσης αρχείων καταγραφής: ⁨$error⁩';
  }

  @override
  String get failedToLoadRepos => 'Αποτυχία φόρτωσης αποθετηρίων';

  @override
  String get failedToLoadWorkspaces => 'Αποτυχία φόρτωσης χώρων εργασίας';

  @override
  String failedToStartAiReview(String error) {
    return 'Αποτυχία έναρξης ανασκόπησης AI: ⁨$error⁩';
  }

  @override
  String get failedToStartMicTest => 'Αποτυχία έναρξης δοκιμής μικροφώνου.';

  @override
  String failedToSubmitReview(String error) {
    return 'Αποτυχία υποβολής ανασκόπησης: ⁨$error⁩';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'Αποτυχία αποστολής του ⁨$name⁩: ⁨$error⁩';
  }

  @override
  String failedWithError(String error) {
    return 'Αποτυχία: ⁨$error⁩';
  }

  @override
  String get failure => 'Αποτυχία';

  @override
  String get feedAlreadyExists => 'Υπάρχει ήδη ροή με αυτό το URL.';

  @override
  String get feedUrlExample => 'π.χ. ⁨https://example.com/feed.xml⁩';

  @override
  String get feedUrlLabel => 'URL ροής';

  @override
  String feedsCount(int count) {
    return 'Ροές ($count)';
  }

  @override
  String get filesChanged => 'Αλλαγμένα αρχεία';

  @override
  String filesCount(int count) {
    return '$count αρχείο(-α)';
  }

  @override
  String get filesMentionSection => 'Αρχεία';

  @override
  String get filterFilesHint => 'Φιλτράρισμα αρχείων…';

  @override
  String get filterLists => 'Λίστες φίλτρων';

  @override
  String get filterSkillsPlaceholder => 'Φιλτράρισμα δεξιοτήτων…';

  @override
  String get finish => 'Ολοκλήρωση';

  @override
  String get fix => 'Διόρθωση';

  @override
  String get forward => 'Εμπρός';

  @override
  String get general => 'Γενικά';

  @override
  String get githubLink => 'Σύνδεσμος GitHub';

  @override
  String get claudeStatusFetchFailed =>
      'Δεν ήταν δυνατή η επικοινωνία με το ⁨status.claude.com⁩';

  @override
  String get claudeStatusOpenInBrowser => 'Άνοιγμα του ⁨status.claude.com⁩';

  @override
  String get githubStatusFetchFailed =>
      'Δεν ήταν δυνατή η επικοινωνία με το ⁨githubstatus.com⁩';

  @override
  String get githubDegradedTitle => 'Το GitHub αναφέρει προβλήματα';

  @override
  String githubDegradedStatusLine(String status) {
    return 'Κατάσταση GitHub: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'Κατάσταση GitHub: $status. Τα δεδομένα pull request μπορεί να είναι παλιά ή ελλιπή μέχρι να αποκατασταθεί.';
  }

  @override
  String get githubStatusOpenInBrowser => 'Άνοιγμα του ⁨githubstatus.com⁩';

  @override
  String get githubStatusRefresh => 'Ανανέωση';

  @override
  String githubStatusUpdated(String time) {
    return 'Ενημερώθηκε $time';
  }

  @override
  String get kimiStatusFetchFailed =>
      'Δεν ήταν δυνατή η επικοινωνία με το ⁨status.moonshot.cn⁩';

  @override
  String get kimiStatusOpenInBrowser => 'Άνοιγμα του ⁨status.moonshot.cn⁩';

  @override
  String get openaiStatusFetchFailed =>
      'Δεν ήταν δυνατή η επικοινωνία με το ⁨status.openai.com⁩';

  @override
  String get openaiStatusOpenInBrowser => 'Άνοιγμα του ⁨status.openai.com⁩';

  @override
  String get serviceStatusMaintenance => 'Συντήρηση';

  @override
  String get serviceStatusMajorIssues => 'Σοβαρά προβλήματα';

  @override
  String get serviceStatusMinorIssues => 'Μικρά προβλήματα';

  @override
  String get serviceStatusOperational => 'Λειτουργικό';

  @override
  String get serviceStatusOutage => 'Διακοπή';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'Κατάσταση υπηρεσιών';

  @override
  String get serviceStatusUnknown => 'Άγνωστη';

  @override
  String lastChecked(String time) {
    return 'Ελέγχθηκε $time';
  }

  @override
  String get lastCheckedRecently => 'Ελέγχθηκε πρόσφατα';

  @override
  String get giveYourWorkAHome => 'Δώστε στην εργασία σας μια έδρα.';

  @override
  String get goBack => 'Επιστροφή';

  @override
  String get goForward => 'Προώθηση';

  @override
  String get googleFonts => 'Google fonts';

  @override
  String get high => 'Υψηλό';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count ώρες',
      one: 'πριν από 1 ώρα',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'τώρα';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count λ';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count ώ';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count η';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count μήν';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count έ';
  }

  @override
  String get images => 'Εικόνες';

  @override
  String get inactive => 'Ανενεργό';

  @override
  String get install => 'Εγκατάσταση';

  @override
  String installedVersion(String version) {
    return 'Εγκατεστημένη $version';
  }

  @override
  String get invite => 'Πρόσκληση';

  @override
  String get isolateAgentExecution => 'Απομονώστε την εκτέλεση των πρακτόρων.';

  @override
  String get justNow => 'Μόλις τώρα';

  @override
  String get keepSandboxing => 'Διατήρηση sandbox';

  @override
  String get keybindingAddRepository => 'Προσθήκη αποθετηρίου';

  @override
  String get keybindingCommandPalette => 'Παλέτα εντολών';

  @override
  String get keybindingFocusSearch => 'Εστίαση στην αναζήτηση';

  @override
  String get keybindingNewWorkspace => 'Νέος χώρος εργασίας';

  @override
  String get keybindingNextArticle => 'Επόμενο άρθρο';

  @override
  String get keybindingNextSpace => 'Επόμενος χώρος';

  @override
  String get keybindingNextWorkspace => 'Επόμενος χώρος εργασίας';

  @override
  String get keybindingOpenArticle => 'Άνοιγμα άρθρου';

  @override
  String get keybindingOpenPr => 'Άνοιγμα PR';

  @override
  String get keybindingOpenSettings => 'Άνοιγμα ρυθμίσεων';

  @override
  String get keybindingOpenWorkspace => 'Άνοιγμα χώρου εργασίας';

  @override
  String get keybindingPreviousArticle => 'Προηγούμενο άρθρο';

  @override
  String get keybindingPreviousSpace => 'Προηγούμενος χώρος';

  @override
  String get keybindingPreviousWorkspace => 'Προηγούμενος χώρος εργασίας';

  @override
  String get keybindingRefresh => 'Ανανέωση';

  @override
  String get keybindingSendMessage => 'Αποστολή μηνύματος';

  @override
  String get keybindingToggleBookmark => 'Εναλλαγή σελιδοδείκτη';

  @override
  String get keybindingToggleTheme => 'Εναλλαγή θέματος';

  @override
  String get keybindingToggleWorkspaceSwitcher =>
      'Εναλλαγή εναλλαγής χώρου εργασίας';

  @override
  String get keybindingWorkspace1 => 'Χώρος εργασίας 1';

  @override
  String get keybindingWorkspace2 => 'Χώρος εργασίας 2';

  @override
  String get keybindingWorkspace3 => 'Χώρος εργασίας 3';

  @override
  String get keybindingWorkspace4 => 'Χώρος εργασίας 4';

  @override
  String get keybindingWorkspace5 => 'Χώρος εργασίας 5';

  @override
  String get keybindingWorkspace6 => 'Χώρος εργασίας 6';

  @override
  String get keybindingWorkspace7 => 'Χώρος εργασίας 7';

  @override
  String get keybindingWorkspace8 => 'Χώρος εργασίας 8';

  @override
  String get keybindingWorkspace9 => 'Χώρος εργασίας 9';

  @override
  String get killRunning => 'Τερματισμός εκτέλεσης';

  @override
  String get languageSystem => 'Σύστημα';

  @override
  String get leaveACommentEllipsis => 'Αφήστε ένα σχόλιο…';

  @override
  String get legendLabel => 'Υπόμνημα';

  @override
  String get lessLabel => 'Λιγότερα';

  @override
  String get letsPluginTools => 'Ας συνδέσουμε τα εργαλεία σας.';

  @override
  String get level => 'Επίπεδο';

  @override
  String get loadingModels => 'Φόρτωση μοντέλων…';

  @override
  String get logLevel => 'Επίπεδο καταγραφής';

  @override
  String get logs => 'Αρχεία καταγραφής';

  @override
  String get low => 'Χαμηλό';

  @override
  String get maintenance => 'Συντήρηση';

  @override
  String get manageParticipants => 'Διαχείριση συμμετεχόντων';

  @override
  String get manageWorkspaces => 'Διαχείριση χώρων εργασίας';

  @override
  String get reorderWorkspace => 'Αναδιάταξη χώρου εργασίας';

  @override
  String get matchOsAppearance =>
      'Ακολουθήστε την εμφάνιση του λειτουργικού ή επιλέξτε σταθερή λειτουργία.';

  @override
  String get mcpNotAvailableOnServer =>
      'Ο έλεγχος διακομιστή MCP δεν είναι διαθέσιμος στον συνδεδεμένο διακομιστή.';

  @override
  String get modelManagedOnServer =>
      'Αυτό το μοντέλο εκτελείται στον κεντρικό υπολογιστή του διακομιστή και διαχειρίζεται εκεί.';

  @override
  String get mcpServer => 'Διακομιστής MCP';

  @override
  String get medium => 'Μεσαίο';

  @override
  String get memoryDataHint =>
      'Γεγονότα και πολιτικές θα εμφανιστούν εδώ καθώς εργάζονται οι πράκτορες.';

  @override
  String get merge => 'Συγχώνευση';

  @override
  String get merged => 'Συγχωνεύθηκε';

  @override
  String get messagePlaceholder => 'Μήνυμα… (@ για αναφορά, / για εντολές)';

  @override
  String get runSettingsDialogTitle => 'Μοντέλο και προσπάθεια';

  @override
  String get runSettingsSearchHint => 'Αναζήτηση μοντέλων';

  @override
  String get runSettingsUseDefault => 'Χρήση προεπιλογής χώρου εργασίας';

  @override
  String get runSettingsNoDefault =>
      'Δεν έχει οριστεί προεπιλογή χώρου εργασίας';

  @override
  String get runSettingsNoModels =>
      'Δεν υπάρχουν διαθέσιμα μοντέλα. Συνδέστε έναν πάροχο στις Ρυθμίσεις.';

  @override
  String get runSettingsEffort => 'Προσπάθεια';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'Προσπάθεια για $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Επιλέξτε μοντέλο';

  @override
  String get composerProviderSignInChip => 'Σύνδεση σε πάροχο';

  @override
  String get composerProviderMissingChip => 'Δεν υπάρχει διαθέσιμο μοντέλο';

  @override
  String get composerProviderNoticeOwner =>
      'Δεν μπορεί να εκτελεστεί μοντέλο σε αυτόν τον χώρο εργασίας ακόμη. Συνδεθείτε σε έναν πάροχο μοντέλων για να συνομιλήσετε με έναν πράκτορα.';

  @override
  String get composerProviderNoticeMember =>
      'Δεν μπορεί να εκτελεστεί μοντέλο σε αυτόν τον χώρο εργασίας ακόμη. Ζητήστε από τον κάτοχο του διακομιστή να συνδεθεί σε έναν πάροχο μοντέλων, ώστε να μπορείτε να συνομιλήσετε με έναν πράκτορα.';

  @override
  String get composerProviderNoticeAction => 'Άνοιγμα παρόχων';

  @override
  String get composerProviderSendBlocked =>
      'Δεν μπορεί να εκτελεστεί μοντέλο σε αυτόν τον χώρο εργασίας';

  @override
  String get composerModelsUnknownNotice =>
      'Δεν ήταν δυνατή η ανάγνωση της λίστας των μοντέλων που μπορεί να εκτελέσει αυτός ο χώρος εργασίας. Μπορείτε ακόμη να στείλετε μήνυμα.';

  @override
  String get composerProviderCheckAgain => 'Έλεγχος ξανά';

  @override
  String get runSettingsModelsUnreadable =>
      'Δεν ήταν δυνατή η ανάγνωση των παρόχων μοντέλων αυτή τη στιγμή, οπότε δεν μπορεί να εμφανιστεί κανένα μοντέλο. Δοκιμάστε ξανά.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Δεν ήταν δυνατή η ανάγνωση των μοντέλων για $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Μοντέλο: $model. Αλλαγή μοντέλου και προσπάθειας';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Μοντέλο: $model, προσπάθεια: $effort. Αλλαγή μοντέλου και προσπάθειας';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (προεπιλογή χώρου εργασίας)';
  }

  @override
  String get refusalConversationArchived =>
      'Αυτή η συνομιλία είναι αρχειοθετημένη. Επαναφέρετέ την για να ξεκινήσει ξανά ο πράκτοράς της.';

  @override
  String get refusalSpaceArchived =>
      'Αυτός ο χώρος είναι αρχειοθετημένος. Επαναφέρετέ τον για να ξεκινήσουν ξανά οι πράκτορές του.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'Αυτό το μοντέλο είναι πλέον η προεπιλογή του χώρου εργασίας. Αλλάξτε το στις Ρυθμίσεις → Χώρος εργασίας → Μοντέλα.';

  @override
  String get childStateHeld => 'Κρατημένη';

  @override
  String get childStateWaiting => 'Σε αναμονή';

  @override
  String get runSettingsMissing =>
      'Επιλέξτε πρώτα ένα μοντέλο για αυτή τη συνομιλία';

  @override
  String get refusalAgentDepthExceeded =>
      'Μια θυγατρική συνομιλία σε αυτό το βάθος δεν μπορεί να ξεκινήσει άλλη.';

  @override
  String get refusalAgentRosterFull =>
      'Αυτή η συνομιλία έχει όσες θυγατρικές συνομιλίες μπορεί να κρατήσει. Κλείστε πρώτα μία.';

  @override
  String get refusalAgentMessageTooLong =>
      'Αυτό το μήνυμα είναι πολύ μεγάλο για να σταλεί σε πράκτορα.';

  @override
  String get refusalAgentRateLimited =>
      'Πάρα πολλά μηνύματα προς αυτόν τον πράκτορα ταυτόχρονα. Περιμένετε λίγο και δοκιμάστε ξανά.';

  @override
  String get refusalAgentReplyCycle =>
      'Αυτοί οι πράκτορες ήδη περιμένουν ο ένας τον άλλον.';

  @override
  String get refusalAgentBadReply =>
      'Αυτή η απάντηση δεν αντιστοιχεί σε μια ανοιχτή ερώτηση.';

  @override
  String get refusalAgentQuestionAnswered =>
      'Αυτή η ερώτηση έχει ήδη απάντηση.';

  @override
  String get refusalAgentTitleTaken =>
      'Μια άλλη θυγατρική συνομιλία εδώ έχει ήδη αυτόν τον τίτλο.';

  @override
  String get refusalAgentTitleInvalid =>
      'Ο τίτλος μιας θυγατρικής συνομιλίας πρέπει να έχει από 1 έως 80 χαρακτήρες και δεν μπορεί να είναι parent, all ή you.';

  @override
  String get refusalAgentUnknownTitle =>
      'Καμία θυγατρική συνομιλία εδώ δεν έχει αυτόν τον τίτλο.';

  @override
  String get refusalAgentChildClosed =>
      'Αυτή η θυγατρική συνομιλία είναι κλειστή και δεν δέχεται άλλα μηνύματα.';

  @override
  String get refusalConversationNotChild =>
      'Μόνο μια θυγατρική συνομιλία μπορεί να σταματήσει ή να κλείσει με αυτόν τον τρόπο.';

  @override
  String get refusalConversationChildMode =>
      'Η λειτουργία μιας θυγατρικής συνομιλίας δεν μπορεί να αλλάξει.';

  @override
  String get refusalConversationChildTarget =>
      'Μια θυγατρική συνομιλία δεν μπορεί να χρησιμοποιηθεί εδώ. Επιλέξτε τη συνομιλία στην οποία ανήκει.';

  @override
  String get refusalConversationChildArchive =>
      'Μια θυγατρική συνομιλία αρχειοθετείται μαζί με τη συνομιλία στην οποία ανήκει. Κλείστε την αντί γι\' αυτό.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Αυτό το σχέδιο έχει ήδη εγκριθεί, απορριφθεί ή αντικατασταθεί.';

  @override
  String get refusalPipelineRunNotYours =>
      'Μόνο το άτομο για το οποίο ενεργεί αυτή η εκτέλεση μπορεί να την αλλάξει.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'Το νέο όριο πρέπει να είναι μεγαλύτερο από το τρέχον όριο και από όσα έχουν δαπανηθεί, και το πολύ $ceiling.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Κάποιος αύξησε πρώτα το όριο. Ελέγξτε το νέο όριο και δοκιμάστε ξανά.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'Ο διακομιστής κρατά αυτή τη ρύθμιση· δεν μπορεί να αλλάξει εδώ.';

  @override
  String get refusalAgentTurnCeiling =>
      'Αυτή η συνομιλία και οι θυγατρικές της έχουν στείλει όσα μηνύματα επιτρέπει μία σειρά. Δοκιμάστε ξανά αφού ξεκινήσει η επόμενη σειρά της κύριας συνομιλίας.';

  @override
  String get refusalAgentBusBusy =>
      'Αυτή η συνομιλία και οι θυγατρικές της είναι απασχολημένες. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Αυτός ο χώρος εργασίας δεν μπορεί πια να χρησιμοποιήσει αυτό το μοντέλο. Επιλέξτε άλλο μοντέλο και δοκιμάστε ξανά.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'Το μοντέλο προεπιλογής του χώρου εργασίας δεν μπορεί να εκτελεστεί σε αυτόν τον διακομιστή. Επιλέξτε ένα μοντέλο για αυτή τη συνομιλία ή αλλάξτε την προεπιλογή στις Ρυθμίσεις → Χώρος εργασίας → Μοντέλα.';

  @override
  String get refusalModelOverrideInvalid =>
      'Αυτό το μοντέλο δεν είναι γνωστό σε αυτόν τον διακομιστή. Επιλέξτε ένα μοντέλο από τη λίστα.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'Αυτός ο προϋπολογισμός δεν είναι έγκυρος. Ελέγξτε το μηνιαίο όριο και το όριο προειδοποίησης.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Αυτός ο χώρος εργασίας δεν μπορεί να χρησιμοποιήσει αυτό το μοντέλο ελέγχου. Επιλέξτε άλλον ελεγκτή.';

  @override
  String get refusalConversationChildFork =>
      'Μια θυγατρική συνομιλία δεν μπορεί να διακλαδωθεί. Διακλαδώστε αντί γι\' αυτήν την κύρια συνομιλία της.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Μόνο το άτομο για το οποίο εργάζεται αυτός ο πράκτορας ή ένας διαχειριστής του χώρου εργασίας μπορεί να απαντήσει σε αυτό το αίτημα.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Αυτό το είδος ενέργειας ζητά πάντα έγκριση. Ένας κανόνας δεν μπορεί να την επιτρέψει.';

  @override
  String raiseCapAtMaximum(String cap) {
    return 'Το $cap είναι το υψηλότερο όριο που μπορεί να έχει μια εκτέλεση.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'Αυτό το εισιτήριο έχει ήδη ξεκινήσει με AI.';

  @override
  String get refusalTicketClosed =>
      'Ένα κλειστό εισιτήριο δεν μπορεί να ξεκινήσει με AI.';

  @override
  String get refusalTicketSpaceMissing =>
      'Αυτό το εισιτήριο δεν έχει χώρο όπου να ξεκινήσει συνομιλία.';

  @override
  String get navConversations => 'Χώροι';

  @override
  String get microphonePermissionDenied => 'Απορρίφθηκε η άδεια μικροφώνου.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count λεπτά',
      one: 'πριν από 1 λεπτό',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Μοντέλο';

  @override
  String get modified => 'Τροποποιήθηκε';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count μήνες',
      one: 'πριν από 1 μήνα',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'Περισσότερα';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Όνομα';

  @override
  String get nameAndUrlRequired => 'Απαιτούνται όνομα και URL';

  @override
  String get nameLabel => 'Όνομα';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'Το εγγενές sandbox είναι διαθέσιμο στο $platform.';
  }

  @override
  String get nativeSandboxNeedsInstall =>
      'Απαιτείται εγκατάσταση εγγενούς sandbox';

  @override
  String get navObservability => 'Παρατηρησιμότητα';

  @override
  String get navSettings => 'Ρυθμίσεις';

  @override
  String get exitSettings => 'Έξοδος από τις ρυθμίσεις';

  @override
  String networkBlockCount(int count) {
    return '$count αποκλεισμοί δικτύου';
  }

  @override
  String get neutral => 'Ουδέτερο';

  @override
  String get newCommitsPushed =>
      'Έγιναν push νέα commits — κάντε κλικ για επαναφόρτωση του diff';

  @override
  String get newsfeed => 'Ροή ειδήσεων';

  @override
  String get newsfeedLabel => 'Ροή ειδήσεων';

  @override
  String get newsfeedSettingsDescription =>
      'Διαχειριστείτε τις ροές στις οποίες είστε εγγεγραμμένοι και τις προτιμήσεις ανάγνωσης.';

  @override
  String get newsfeedSettingsTitle => 'Ρυθμίσεις ροής ειδήσεων';

  @override
  String get nextMatch => 'Επόμενη αντιστοιχία (↵)';

  @override
  String get noActiveWorkspace =>
      'Δεν έχει επιλεγεί ενεργός χώρος εργασίας ή αποθετήριο.';

  @override
  String get noActiveWorkspaceCreate => 'Δεν υπάρχει ενεργός χώρος εργασίας';

  @override
  String get noActiveWorkspaceGithub =>
      'Δεν υπάρχει ενεργός χώρος εργασίας με αποθετήριο GitHub.';

  @override
  String get noArticlesYet => 'Δεν υπάρχουν ακόμη άρθρα';

  @override
  String get noArticlesYetBody =>
      'Τα άρθρα από τις ροές σας θα εμφανιστούν εδώ.';

  @override
  String get noExecutionLogsYet =>
      'Δεν υπάρχουν ακόμη αρχεία καταγραφής εκτέλεσης';

  @override
  String get noFacts => 'Δεν υπάρχουν ακόμη γεγονότα';

  @override
  String get noFeedsYet => 'Δεν υπάρχουν ακόμη ροές';

  @override
  String get noFileAnchor =>
      'Δεν υπάρχει άγκυρα αρχείου — δεν είναι δυνατή η δημοσίευση ενσωματωμένου σχολίου.';

  @override
  String get noFileChangesInScope =>
      'Δεν υπάρχουν αλλαγές αρχείων σε αυτό το πεδίο';

  @override
  String get noGifsFound => 'Δεν βρέθηκαν GIF';

  @override
  String get noInputDevicesDetected =>
      'Δεν ανιχνεύθηκαν συσκευές εισόδου — χρήση προεπιλογής συστήματος.';

  @override
  String get noMatchingFiles => 'Κανένα αντίστοιχο αρχείο';

  @override
  String get noMatchingGoogleFonts =>
      'Καμία αντίστοιχη γραμματοσειρά Google Fonts.';

  @override
  String get noMemoryData => 'Δεν υπάρχουν ακόμη δεδομένα μνήμης';

  @override
  String get noMessagesYet => 'Δεν υπάρχουν ακόμη μηνύματα';

  @override
  String get noOpenPullRequests => 'Δεν υπάρχουν ανοιχτά pull requests';

  @override
  String get noPolicies => 'Δεν υπάρχουν ακόμη πολιτικές';

  @override
  String get noReposInWorkspaceYet =>
      'Δεν υπάρχουν ακόμη αποθετήρια σε αυτόν τον χώρο εργασίας';

  @override
  String get noRunnersDetected =>
      'Δεν ανιχνεύθηκαν ακόμη εκτελεστές. Ανανεώστε για νέα σάρωση.';

  @override
  String get noSavedArticles => 'Δεν υπάρχουν αποθηκευμένα άρθρα';

  @override
  String get noSavedArticlesBody =>
      'Τα άρθρα που αποθηκεύετε θα εμφανιστούν εδώ.';

  @override
  String get noSystemFonts => 'Δεν ανιχνεύθηκαν γραμματοσειρές συστήματος.';

  @override
  String get noWorkingMemory =>
      'Δεν υπάρχουν ακόμη σημειώσεις μνήμης εργασίας.';

  @override
  String get notAvailable => 'Μη διαθέσιμο';

  @override
  String get notConfiguredLabel => 'Δεν έχει ρυθμιστεί.';

  @override
  String get notFoundLabel => 'Δεν βρέθηκε';

  @override
  String get notes => 'Σημειώσεις';

  @override
  String get notificationAgentFinished => 'Ο πράκτορας ολοκλήρωσε';

  @override
  String get notificationPrMentioned => 'Αναφορά σε pull request';

  @override
  String get notificationNewMessages => 'Νέα μηνύματα';

  @override
  String get notificationPrMerged => 'Το PR συγχωνεύθηκε';

  @override
  String get notificationPrPublished => 'Το PR δημοσιεύτηκε';

  @override
  String get notificationReviewRequested => 'Ζητήθηκε ανασκόπηση';

  @override
  String get notifications => 'Ειδοποιήσεις';

  @override
  String get notifyAgentRunCompleted =>
      'Ειδοποίηση όταν ένας πράκτορας ολοκληρώνει μια εκτέλεση.';

  @override
  String get notifyPrMentioned =>
      'Ειδοποίηση όταν σας αναφέρουν σε pull request.';

  @override
  String get notifyNewMessages => 'Ειδοποίηση όταν σας αναφέρουν σε έναν χώρο.';

  @override
  String get notifyPrMerged => 'Ειδοποίηση όταν συγχωνεύεται ένα pull request.';

  @override
  String get notifyPrPublished =>
      'Ειδοποίηση όταν ένας πράκτορας δημοσιεύει pull request.';

  @override
  String get notifyReviewRequested =>
      'Ειδοποίηση όταν ζητείται η ανασκόπησή σας σε pull request.';

  @override
  String get notificationReviewStale => 'Η ανασκόπηση είναι παλιά';

  @override
  String get notifyReviewStale =>
      'Όταν νέα commits φτάνουν σε pull request που έχετε ήδη ανασκοπήσει';

  @override
  String get notificationPrMergeReadiness => 'Έτοιμο για συγχώνευση';

  @override
  String get notifyPrMergeReadiness =>
      'Ειδοποίηση όταν ένα pull request που συντάξατε γίνεται συγχωνεύσιμο ή παύει να είναι.';

  @override
  String get notificationPrReviewDecision => 'Αποφάσεις ανασκόπησης';

  @override
  String get notifyPrReviewDecision =>
      'Ειδοποίηση όταν ένας κριτής εγκρίνει, ζητά αλλαγές ή απορρίπτεται μια έγκριση.';

  @override
  String get notificationPrChecksStatus => 'Έλεγχοι';

  @override
  String get notifyPrChecksStatus =>
      'Ειδοποίηση όταν αποτυγχάνει το CI σε pull request που συντάξατε και όταν αποκαθίσταται.';

  @override
  String get notificationPrThreadActivity => 'Νήματα ανασκόπησης';

  @override
  String get notifyPrThreadActivity =>
      'Ειδοποίηση όταν κάποιος απαντά ή επιλύει ένα νήμα στο οποίο συμμετέχετε.';

  @override
  String get notificationPrReminder => 'Υπενθυμίσεις pull request';

  @override
  String get notifyPrReminder =>
      'Ειδοποίηση όταν έρθει η ώρα μιας υπενθύμισης που ορίσατε σε pull request.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Υπενθύμιση: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Έτοιμο για συγχώνευση';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return 'Το $prTitle έχει ό,τι χρειάζεται.';
  }

  @override
  String get notificationPrMergeBlocked => 'Δεν είναι πλέον συγχωνεύσιμο';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return 'Το $prTitle έχει συγκρούσεις με τον βασικό κλάδο.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return 'Το $prTitle υστερεί του βασικού κλάδου.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return 'Το $prTitle περιμένει υποχρεωτική ανασκόπηση.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'Ένας κριτής ζήτησε αλλαγές στο $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'Οι έλεγχοι αποτυγχάνουν στο $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return 'Το $prTitle δεν μπορεί πλέον να συγχωνευθεί.';
  }

  @override
  String get notificationPrApproved => 'Το pull request εγκρίθηκε';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return 'Ο/Η ⁨$login⁩ ενέκρινε το $prTitle';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return 'Το $prTitle εγκρίθηκε';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κριτές ακόμη να απαντήσουν',
      one: '1 κριτής ακόμη να απαντήσει',
      zero: 'δεν απομένουν κριτές',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'Ζητήθηκαν αλλαγές';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return 'Ο/Η ⁨$login⁩ ζήτησε αλλαγές στο $prTitle';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'Ζητήθηκαν αλλαγές στο $prTitle';
  }

  @override
  String get notificationPrReviewDismissed => 'Η έγκριση απορρίφθηκε';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return 'Το $prTitle χρειάζεται ξανά ανασκόπηση.';
  }

  @override
  String get notificationPrChecksFailed => 'Οι έλεγχοι απέτυχαν';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return 'Το ⁨$checkName⁩ απέτυχε στο $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'Οι έλεγχοι αποτυγχάνουν στο $prTitle';
  }

  @override
  String get notificationPrChecksRecovered => 'Οι έλεγχοι περνούν';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return 'Το $prTitle είναι ξανά πράσινο.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return 'Ο/Η ⁨$login⁩ σας ανέφερε στο $location';
  }

  @override
  String get notificationPrThreadReplied => 'Νέα απάντηση';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return 'Ο/Η ⁨$login⁩ απάντησε στο $location';
  }

  @override
  String get notificationPrThreadResolved => 'Το νήμα επιλύθηκε';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'Το νήμα σας στο $location επιλύθηκε.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'Το νήμα σας στο $location στο pull request $pullRequest επιλύθηκε.';
  }

  @override
  String get notificationGroupAgents => 'Πράκτορες';

  @override
  String get notificationGroupPullRequests => 'Pull requests';

  @override
  String get notificationGroupMessages => 'Μηνύματα';

  @override
  String get notificationGroupTickets => 'Εισιτήρια';

  @override
  String get notificationGroupCalendar => 'Ημερολόγιο';

  @override
  String get notificationGroupMachines => 'Μηχανές';

  @override
  String get notificationSectionSound => 'Ήχος';

  @override
  String get notificationSectionSchedule => 'Χρονοδιάγραμμα';

  @override
  String get notificationSectionEvents => 'Συμβάντα';

  @override
  String get notificationsMutedRepos => 'Αποθετήρια σε σίγαση';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αποθετήρια σε σίγαση',
      one: '1 αποθετήριο σε σίγαση',
      zero: 'Κανένα αποθετήριο σε σίγαση',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Σίγαση αυτού του αποθετηρίου';

  @override
  String get onboardingLinuxDescription =>
      'Το Control Center μπορεί να χρησιμοποιεί κοντέινερ Linux για απομόνωση της εκτέλεσης πρακτόρων.';

  @override
  String get onboardingMacosDescription =>
      'Το Control Center χρησιμοποιεί εγγενές sandbox στο macOS για απομόνωση της εκτέλεσης πρακτόρων.';

  @override
  String get onboardingUnsupportedDescription =>
      'Το sandbox δεν είναι διαθέσιμο σε αυτή την πλατφόρμα. Η εκτέλεση πρακτόρων θα γίνει χωρίς απομόνωση.';

  @override
  String get openArticlesInApp => 'Άνοιγμα άρθρων στην εφαρμογή';

  @override
  String get openInBrowser => 'Άνοιγμα στο πρόγραμμα περιήγησης';

  @override
  String get openedInYourBrowser => 'Άνοιξε στο πρόγραμμα περιήγησης.';

  @override
  String get openLabel => 'Άνοιγμα';

  @override
  String get openOnGithub => 'Άνοιγμα στο GitHub';

  @override
  String get openStatus => 'Ανοιχτό';

  @override
  String get otherLabel => 'Άλλο';

  @override
  String get ownerOrganization => 'Ιδιοκτήτης / οργανισμός';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'Πέρασε';

  @override
  String get pasteValueHere => 'Επικολλήστε την τιμή εδώ';

  @override
  String get policies => 'Πολιτικές';

  @override
  String get policiesHint =>
      'Οι πολιτικές θα εμφανιστούν εδώ όταν οι πράκτορες προάγουν γεγονότα.';

  @override
  String get policy => 'Πολιτική';

  @override
  String get popular => 'Δημοφιλή';

  @override
  String get port => 'Θύρα';

  @override
  String get postingEllipsis => 'Δημοσίευση…';

  @override
  String get prCommits => 'Commits';

  @override
  String get prMergedBody => 'Ένα pull request συγχωνεύθηκε';

  @override
  String get prMoreActions => 'Περισσότερες ενέργειες';

  @override
  String get prMenuOpenIn => 'Άνοιγμα σε';

  @override
  String get prMenuCopyPrompt => 'Ως prompt';

  @override
  String get prMenuCopyNumber => 'Αριθμός pull request';

  @override
  String get prMenuCopyAppLink => 'Σύνδεσμος εφαρμογής';

  @override
  String get prMenuCopyTitleLink => 'Τίτλος ως σύνδεσμος Markdown';

  @override
  String get prMenuCopyBranch => 'Όνομα κλάδου';

  @override
  String get prMenuCopyCheckout => 'Εντολή checkout';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return '$forge URL';
  }

  @override
  String get prMenuRemindMe => 'Υπενθύμιση';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Δοκιμάστε: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'Σε μία ώρα';

  @override
  String get prReminderInThreeHours => 'Σε 3 ώρες';

  @override
  String get prReminderTomorrow => 'Αύριο';

  @override
  String get prReminderNextWeek => 'Την επόμενη εβδομάδα';

  @override
  String get prReminderNextMonth => 'Σε ένα μήνα';

  @override
  String prReminderAt(String time) {
    return 'Υπενθύμιση για $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Πληκτρολογήστε ώρα όπως $clock ή $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 ημέρες';

  @override
  String get prReminderExampleWeeks => 'σε 5 εβδομάδες';

  @override
  String get prReminderInputRelativeMarkers => 'σε|μετά|μετα';

  @override
  String get prReminderInputMinutes => 'λ|λεπ|λεπτό|λεπτά|λεπτα|λεπτο';

  @override
  String get prReminderInputHours =>
      'ω|ωρ|ώρα|ώρας|ώρες|ωρών|ωρα|ωρας|ωρες|ωρων';

  @override
  String get prReminderInputDays =>
      'ημ|ημέρα|ημέρας|ημέρες|ημερών|ημερα|ημερας|ημερες|ημερων';

  @override
  String get prReminderInputWeeks =>
      'εβ|εβδ|εβδομάδα|εβδομάδας|εβδομάδες|εβδομάδων|εβδομαδα|εβδομαδας|εβδομαδες|εβδομαδων';

  @override
  String get prReminderInputMonths =>
      'μην|μήνα|μήνας|μήνες|μηνών|μηνα|μηνας|μηνες|μηνων';

  @override
  String get prReminderInputOne =>
      'ένα|ενα|μία|μια|ένας|ενας|έναν|εναν|μιας|ενός|ενος';

  @override
  String get prReminderInputToday => 'σήμερα|σημερα';

  @override
  String get prReminderInputTomorrow => 'αύριο|αυριο';

  @override
  String get prReminderInputNextWeek =>
      'την επόμενη εβδομάδα|την επομενη εβδομαδα|επόμενη εβδομάδα|επομενη εβδομαδα|επομένη εβδομάδα';

  @override
  String get prReminderInputWeekdayLeadIns =>
      'την|το|επόμενη|επομένη|επομενη|επόμενο|επομενο|ερχόμενη|ερχομενη';

  @override
  String get prReminderInputAt => 'στις|στην|στη';

  @override
  String get prReminderInputClockMarkers => '-';

  @override
  String get prReminderInputNoon => 'μεσημέρι|μεσημερι|μεσημβρία|μεσημβρια';

  @override
  String get prReminderInputMidnight =>
      'μεσάνυχτα|μεσανυχτα|μεσονύχτι|μεσονυχτι';

  @override
  String get prReminderInputMorning => 'πρωί|πρωι|το πρωί|το πρωι';

  @override
  String get prReminderInputAfternoon =>
      'απόγευμα|απογευμα|το απόγευμα|το απογευμα';

  @override
  String get prReminderInputEvening =>
      'βράδυ|βραδυ|το βράδυ|το βραδυ|απόψε|αποψε';

  @override
  String prReminderSetFor(String time) {
    return 'Η υπενθύμιση ορίστηκε για $time';
  }

  @override
  String get prReminderCancel => 'Ακύρωση υπενθύμισης';

  @override
  String get prReminderCancelled => 'Η υπενθύμιση ακυρώθηκε';

  @override
  String prReminderFailed(String error) {
    return 'Δεν ήταν δυνατή η αποθήκευση της υπενθύμισης: $error';
  }

  @override
  String get prTitle => 'Τίτλος PR';

  @override
  String get reviewCommentHint =>
      'Απλώς πατήστε έγκριση ή, αν το κάνετε πικάντικο, προσθέστε σχόλιο ή αντίδραση…';

  @override
  String get nothingToPreview => 'Δεν υπάρχει τίποτα για προεπισκόπηση';

  @override
  String get previousMatch => 'Προηγούμενη αντιστοιχία (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Ανασκοπήσεις προτεραιότητας και επισκόπηση αποθετηρίου.';

  @override
  String get prsCreated => 'PR που δημιουργήθηκαν';

  @override
  String get prsMerged => 'PR που συγχωνεύθηκαν';

  @override
  String get publishToGithub => 'Δημοσίευση στο GitHub';

  @override
  String get published => 'Δημοσιεύτηκε';

  @override
  String get pullRequestApproved => 'Το pull request εγκρίθηκε';

  @override
  String get pullRequests => 'Pull requests';

  @override
  String get questionLabel => 'Ερώτηση';

  @override
  String get queued => 'Σε ουρά';

  @override
  String get react => 'Αντίδραση';

  @override
  String get readerPreferences => 'Προτιμήσεις ανάγνωσης';

  @override
  String get reasoningEffort => 'Προσπάθεια συλλογισμού';

  @override
  String get recommendLabel => 'Πρόταση';

  @override
  String recordingFromDevice(String device) {
    return 'Εγγραφή από $device.';
  }

  @override
  String get redownload => 'Επανάληψη λήψης';

  @override
  String get redownloadEmbeddingModel =>
      'Επανάληψη λήψης του μοντέλου ενσωμάτωσης;';

  @override
  String get redownloadVoiceModel => 'Επανάληψη λήψης του μοντέλου φωνής;';

  @override
  String get refinePlan => 'Βελτίωση σχεδίου';

  @override
  String get refresh => 'Ανανέωση';

  @override
  String get refreshAll => 'Ανανέωση όλων';

  @override
  String get refreshAllFeeds => 'Ανανέωση όλων των ροών';

  @override
  String get reject => 'Απόρριψη';

  @override
  String get rejected => 'Απορρίφθηκε';

  @override
  String get reload => 'Επαναφόρτωση';

  @override
  String get remove => 'Αφαίρεση';

  @override
  String get removeBookmark => 'Αφαίρεση σελιδοδείκτη';

  @override
  String get removeEmbeddingModel => 'Αφαίρεση του μοντέλου ενσωμάτωσης;';

  @override
  String get removeLogo => 'Αφαίρεση λογότυπου';

  @override
  String get removeRepoFromWorkspace =>
      'Αφαίρεση αποθετηρίου από τον χώρο εργασίας;';

  @override
  String get removeVoiceModel => 'Αφαίρεση του μοντέλου φωνής;';

  @override
  String get removed => 'Αφαιρέθηκε';

  @override
  String get renamed => 'Μετονομάστηκε';

  @override
  String get reopen => 'Επανάνοιγμα';

  @override
  String get resolve => 'Επίλυση';

  @override
  String get replyEllipsis => 'Απάντηση…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return 'Το ⁨$name⁩ θα αφαιρεθεί από αυτόν τον χώρο εργασίας. Τα τοπικά αρχεία στον δίσκο δεν επηρεάζονται.';
  }

  @override
  String get repoNoAccessBadge => 'Χωρίς πρόσβαση';

  @override
  String reposCount(int count) {
    return 'Αποθετήρια ($count)';
  }

  @override
  String get reposDescription =>
      'Τα τοπικά checkouts που στοχεύει αυτός ο χώρος εργασίας.';

  @override
  String get repositories => 'Αποθετήρια';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αποθετηρίων',
      one: '1 αποθετηρίου',
    );
    return 'Δεν ήταν δυνατή η προσθήκη $_temp0: ⁨$error⁩';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αποθετήρια προστέθηκαν',
      one: 'Το αποθετήριο προστέθηκε',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Ρυθμίσεις αποθετηρίων';

  @override
  String get repositoryName => 'Όνομα αποθετηρίου';

  @override
  String get requestChanges => 'Αίτημα αλλαγών';

  @override
  String get requested => 'Ζητήθηκε';

  @override
  String get requestedChanges => 'Ζητήθηκαν αλλαγές';

  @override
  String get requirements => 'Απαιτήσεις';

  @override
  String get reset => 'Επαναφορά';

  @override
  String get resolved => 'Επιλύθηκε';

  @override
  String get enclosedTerminalTitle => 'Απομονωμένο τερματικό';

  @override
  String get enclosedTerminalStart => 'Άνοιγμα του κελύφους';

  @override
  String get enclosedTerminalStartHint =>
      'Αυτό το κέλυφος εκτελείται μέσα στο προσωρινό VM αυτής της συνομιλίας. Εκκινεί όταν το ανοίγετε, όχι όταν ξεκινά η εφαρμογή.';

  @override
  String get terminalStreamReconnecting => 'η ροή διακόπηκε — επανασύνδεση…';

  @override
  String get terminalStreamError => 'σφάλμα ροής:';

  @override
  String get terminalShellExited => 'το κέλυφος τερματίστηκε';

  @override
  String get restartShell => 'Επανεκκίνηση κελύφους';

  @override
  String get retry => 'Επανάληψη';

  @override
  String get review => 'Ανασκόπηση';

  @override
  String get reviewedByMe => 'Ανασκοπήθηκαν από εμένα';

  @override
  String get reviewers => 'Κριτές';

  @override
  String get roleLabel => 'Ρόλος';

  @override
  String get ruleHint => 'Ο κανόνας πολιτικής (υποστηρίζεται markdown)';

  @override
  String get ruleLabel => 'Κανόνας';

  @override
  String get running => 'Σε εκτέλεση';

  @override
  String get runningLabel => 'σε εκτέλεση';

  @override
  String get runs => 'Εκτελέσεις';

  @override
  String get sandboxBackendNativeLabel => 'Εγγενές sandbox';

  @override
  String get sandboxBackendMicrovmLabel => 'Απομονωμένο VM';

  @override
  String get sandboxBackendNoneLabel => 'Χωρίς απομόνωση';

  @override
  String get sandboxLinuxInstall =>
      'Το εγγενές sandbox σε Linux/WSL2 χρησιμοποιεί bubblewrap. Εγκατάσταση με:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'Το εγγενές sandbox είναι ενσωματωμένο στο macOS — χρησιμοποιεί Apple Seatbelt (`sandbox-exec`). Δεν απαιτείται εγκατάσταση.';

  @override
  String get sandboxUnsupported =>
      'Το εγγενές sandbox δεν υποστηρίζεται ακόμη σε αυτή την πλατφόρμα. Επιστρέφει σε «Χωρίς απομόνωση».';

  @override
  String get sandboxingDisabledDescription =>
      'Οι πράκτορες εκτελούνται απευθείας στον κεντρικό με πλήρες περιβάλλον — δεν συνιστάται.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'Όλες οι κλήσεις πρακτόρων περνούν από $backend.';
  }

  @override
  String get save => 'Αποθήκευση';

  @override
  String get saveChanges => 'Αποθήκευση αλλαγών';

  @override
  String get adapterArguments => 'Επιπλέον ορίσματα';

  @override
  String get adapterArgumentsHint => 'Επιπλέον σημαίες CLI (π.χ. --yolo)';

  @override
  String get addVariable => 'Προσθήκη μεταβλητής';

  @override
  String get environmentVariables => 'Μεταβλητές περιβάλλοντος';

  @override
  String get environmentVariablesDescription =>
      'Προσαρμοσμένες μεταβλητές περιβάλλοντος που περνούν σε αυτόν τον προσαρμογέα (π.χ. κλειδιά API). Αποθηκεύονται στο keychain.';

  @override
  String get variableKey => 'Κλειδί';

  @override
  String get variableValue => 'Τιμή';

  @override
  String get savingEllipsis => 'Αποθήκευση…';

  @override
  String get scopeDiffToCommits =>
      'Περιορισμός diff σε commits — Shift-κλικ για εύρος';

  @override
  String get noPrsMatchSearch => 'Κανένα αντίστοιχο pull request';

  @override
  String get searchFactsHint => 'Αναζήτηση γεγονότων...';

  @override
  String get searchFonts => 'Αναζήτηση γραμματοσειρών…';

  @override
  String get searchGifs => 'Αναζήτηση GIF';

  @override
  String get searchGifsHint => 'Αναζήτηση στο KLIPY';

  @override
  String get searchInDiffHint => 'Αναζήτηση στο diff…';

  @override
  String get searchPlaceholder => 'Αναζήτηση…';

  @override
  String get searching => 'Αναζήτηση…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count δευτερόλεπτα',
      one: 'πριν από 1 δευτερόλεπτο',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Επιλέξτε συνομιλία';

  @override
  String get selectLabel => 'Επιλογή';

  @override
  String get semanticSearch => 'Σημασιολογική αναζήτηση';

  @override
  String get send => 'Αποστολή';

  @override
  String get sendFirstMessage => 'Αποστολή του πρώτου μηνύματος';

  @override
  String get sendMessage => 'Αποστολή μηνύματος';

  @override
  String setGithubLinkDescription(String name) {
    return 'Ορίστε τον ιδιοκτήτη GitHub και το όνομα αποθετηρίου για το $name. Χρησιμοποιείται για την επίλυση αναφορών PR και issue όπως #123 στο περιεχόμενο markdown.';
  }

  @override
  String get setLabel => 'Ορισμός';

  @override
  String get settingsLabel => 'Ρυθμίσεις';

  @override
  String get settingsLanguage => 'Γλώσσα';

  @override
  String get settingsLanguageDescription => 'Επιλέξτε τη γλώσσα της εφαρμογής.';

  @override
  String get showNativeNotifications =>
      'Εμφάνιση ειδοποιήσεων συστήματος για γεγονότα.';

  @override
  String get signedIn => 'Συνδεθήκατε.';

  @override
  String signedInAs(String username) {
    return 'Συνδεθήκατε ως ⁨$username⁩.';
  }

  @override
  String get skillNameRequired => 'Το όνομα δεξιότητας είναι υποχρεωτικό.';

  @override
  String skillSaved(String name) {
    return 'Η δεξιότητα «$name» αποθηκεύτηκε.';
  }

  @override
  String get skillsSourcesTab => 'Πηγές';

  @override
  String get skillsGroupWorkspace => 'Χώρος εργασίας';

  @override
  String get skillsGroupRepositories => 'Αποθετήρια';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'Αυτή η δεξιότητα περιλαμβάνεται στο $repo, οπότε αλλάζει εκεί. Κάθε εκτέλεση σε αυτόν τον χώρο εργασίας μπορεί να τη χρησιμοποιήσει.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'Οι δεξιότητες εγκαθίστανται από αποθετήρια GitHub που προσθέτετε. Τα μεταδεδομένα αποθετηρίου δεν είναι αξιόπιστα — η σάρωση antivirus είναι το πραγματικό σήμα ασφάλειας.';

  @override
  String get skillSourcesEmpty => 'Δεν υπάρχουν αποθετήρια δεξιοτήτων';

  @override
  String get skillSourcesEmptyHint =>
      'Προσθέστε αποθετήριο GitHub για να περιηγηθείτε στις δεξιότητές του.';

  @override
  String get skillSourceAdd => 'Προσθήκη αποθετηρίου';

  @override
  String get skillSourceAddTitle => 'Προσθήκη αποθετηρίου δεξιοτήτων';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'Εισαγάγετε URL αποθετηρίου GitHub (⁨https://github.com/owner/repo⁩).';

  @override
  String skillSourceAdded(String repo) {
    return 'Το αποθετήριο ⁨$repo⁩ προστέθηκε.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'Το αποθετήριο ⁨$repo⁩ έχει ήδη προστεθεί.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'Το αποθετήριο ⁨$repo⁩ αφαιρέθηκε.';
  }

  @override
  String get skillSourceRemove => 'Αφαίρεση';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'Αφαίρεση του ⁨$repo⁩;';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'Οι εγκατεστημένες δεξιότητες παραμένουν. Αφαιρείται μόνο ο κατάλογος του αποθετηρίου.';

  @override
  String get skillSourceNoSkills =>
      'Δεν βρέθηκαν δεξιότητες σε αυτό το αποθετήριο (δεξιότητα είναι ένας φάκελος που περιέχει SKILL.md).';

  @override
  String get skillSourceRefresh => 'Ανανέωση';

  @override
  String get skillSourceInstalledBadge => 'Εγκατεστημένη';

  @override
  String get skillSourceUpdateBadge => 'Διαθέσιμη ενημέρωση';

  @override
  String get skillSourceSlugTaken => 'Το όνομα χρησιμοποιείται';

  @override
  String skillSourceFilesCount(num count) {
    return '$count αρχεία';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'Αυτή η δεξιότητα δεν έχει README.';

  @override
  String get skillSourceNoMatches =>
      'Καμία δεξιότητα δεν ταιριάζει με το φίλτρο.';

  @override
  String get skillUpdateAction => 'Ενημέρωση';

  @override
  String get skillUninstallAction => 'Απεγκατάσταση';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'Απεγκατάσταση της «⁨$slug⁩»;';
  }

  @override
  String skillUninstalled(String slug) {
    return 'Η δεξιότητα «⁨$slug⁩» απεγκαταστάθηκε.';
  }

  @override
  String get skillFindingLine => 'γραμμή';

  @override
  String get skillInstallAnywayOverride =>
      'Κατανοώ τον κίνδυνο — εγκατάσταση ούτως ή άλλως';

  @override
  String skillInstalled(String slug) {
    return 'Η δεξιότητα «⁨$slug⁩» εγκαταστάθηκε.';
  }

  @override
  String get skillPreviewCapabilities => 'Δυνατότητες';

  @override
  String get skillPreviewFindings => 'Ευρήματα';

  @override
  String get skillPreviewGuardedActions => 'Φυλασσόμενες ενέργειες';

  @override
  String get skillPreviewLlmReviewed => 'Ανασκοπήθηκε από LLM';

  @override
  String get skillPreviewNoCapabilities => 'Δεν δηλώθηκαν δυνατότητες.';

  @override
  String get skillPreviewNoFindings => 'Κανένα εύρημα.';

  @override
  String get skillPreviewScanning => 'Σάρωση δεξιότητας…';

  @override
  String get skillPreviewVerdictLabel => 'Απόφαση σάρωσης';

  @override
  String get skillPreviewVerdictPass => 'Πέρασε';

  @override
  String get skillPreviewVerdictQuarantine => 'Σε καραντίνα';

  @override
  String get skillPreviewVerdictWarn => 'Προειδοποίηση';

  @override
  String get skillQuarantineWarning =>
      'Αυτή η δεξιότητα τέθηκε σε καραντίνα από τον σαρωτή. Η εγκατάστασή της εκτελεί κώδικα στο μηχάνημά σας. Συνεχίστε μόνο αν εμπιστεύεστε την πηγή και έχετε εξετάσει τα ευρήματα.';

  @override
  String get skillNotScanned => 'Δεν σαρώθηκε';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Χειροκίνητα';

  @override
  String get skillOriginRuntimeLocal => 'Τοπικό περιβάλλον εκτέλεσης';

  @override
  String get skillRulesStale => 'Η σάρωση είναι παλιά';

  @override
  String get skillSaveAnywayOverride =>
      'Κατανοώ τον κίνδυνο — αποθήκευση ούτως ή άλλως';

  @override
  String get skillSaveBlockedBody =>
      'Το περιεχόμενο αποκλείστηκε πριν γραφτεί οτιδήποτε.';

  @override
  String get skillSaveBlockedTitle =>
      'Η αποθήκευση αποκλείστηκε από την πύλη σάρωσης';

  @override
  String get skillScanAction => 'Σάρωση';

  @override
  String get skillScanAll => 'Σάρωση όλων';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass πέρασαν · $warn προειδοποιήσεις · $quarantine σε καραντίνα';
  }

  @override
  String get skillStateDrifted => 'Τροποποιήθηκε μετά την εγκατάσταση';

  @override
  String get skillStateUnmanaged => 'Χωρίς διαχείριση';

  @override
  String get skillSeverityBlocked => 'Αποκλείστηκε';

  @override
  String get skillSeverityWarn => 'Προειδοποίηση';

  @override
  String get skillsInstalledTab => 'Εγκατεστημένες';

  @override
  String get skills => 'Δεξιότητες';

  @override
  String get skipAcceptRisk => 'Παράλειψη — αποδέχομαι τον κίνδυνο';

  @override
  String get skipForNow => 'Παράλειψη προς το παρόν';

  @override
  String get skipSandboxing => 'Παράλειψη sandbox';

  @override
  String get skipSandboxingDialogContent =>
      'Θέλετε σίγουρα να παραλείψετε το sandbox; Αυτό επιτρέπει στους πράκτορες να εκτελούν κώδικα στο σύστημά σας χωρίς απομόνωση.';

  @override
  String get somethingWentWrong => 'Κάτι πήγε στραβά';

  @override
  String sourceCount(int count) {
    return '$count πηγή';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count πηγές';
  }

  @override
  String get splitDiff => 'Διαχωρισμένο (δίπλα-δίπλα) diff';

  @override
  String get startLabel => 'Έναρξη';

  @override
  String get startOnAppLaunch => 'Έναρξη με την εκκίνηση της εφαρμογής';

  @override
  String get statusLabel => 'Κατάσταση';

  @override
  String get onboardingStepConnect => 'Σύνδεση';

  @override
  String get onboardingStepWorkspace => 'Χώρος εργασίας';

  @override
  String get onboardingStepSandbox => 'Sandbox';

  @override
  String get onboardingStepVoice => 'Φωνή';

  @override
  String get stop => 'Διακοπή';

  @override
  String get stopped => 'Διακόπηκε';

  @override
  String get success => 'Επιτυχία';

  @override
  String get successLabel => 'Επιτυχία';

  @override
  String get suggestion => 'Πρόταση';

  @override
  String get suggestLabel => 'Πρόταση';

  @override
  String get superseded => 'Αντικαταστάθηκε';

  @override
  String get systemDefault => 'Προεπιλογή συστήματος';

  @override
  String get systemFonts => 'Γραμματοσειρές συστήματος';

  @override
  String get systemPrompt => 'Προτροπή συστήματος';

  @override
  String get talkToControlCenter => 'Μιλήστε στο Control Center.';

  @override
  String get taskMentionSection => 'Εργασία';

  @override
  String get testLabel => 'Δοκιμή';

  @override
  String get theme => 'Θέμα';

  @override
  String get themeDark => 'Σκοτεινό';

  @override
  String get themeLight => 'Φωτεινό';

  @override
  String get themeSystem => 'Σύστημα';

  @override
  String get thisCannotBeUndone => 'Αυτή η ενέργεια δεν αναιρείται.';

  @override
  String get ticketLabel => 'Εισιτήριο';

  @override
  String get titleLabel => 'Τίτλος';

  @override
  String get todayLabel => 'Σήμερα';

  @override
  String get topic => 'Θέμα';

  @override
  String get topicHint => 'π.χ. Tech Stack, Design System';

  @override
  String get totalRuns => 'Συνολικές εκτελέσεις';

  @override
  String trackingParamsCount(int count) {
    return '$count παράμετροι παρακολούθησης';
  }

  @override
  String get typeCommandOrSearch => 'Πληκτρολογήστε εντολή ή αναζήτηση…';

  @override
  String get typography => 'Τυπογραφία';

  @override
  String get unavailable => 'Μη διαθέσιμο';

  @override
  String get unifiedDiff => 'Ενοποιημένο diff';

  @override
  String get unknownAuthor => 'Άγνωστος';

  @override
  String get updateLabel => 'Ενημέρωση';

  @override
  String get updateToken => 'Ενημέρωση token';

  @override
  String updatedDaysAgo(int count) {
    return 'Ενημερώθηκε πριν από $countη';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'Ενημερώθηκε πριν από $countώ';
  }

  @override
  String get updatedJustNow => 'Ενημερώθηκε μόλις τώρα';

  @override
  String updatedMinutesAgo(int count) {
    return 'Ενημερώθηκε πριν από $countλ';
  }

  @override
  String get useSandbox => 'Χρήση sandbox';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'Αφήστε κενό για το προεπιλεγμένο User-Agent της εφαρμογής. Ορισμένοι ιστότοποι αποκλείουν User-Agent που δεν είναι προγράμματα περιήγησης.';

  @override
  String get usingSystemDefaultMicrophone =>
      'Χρήση του προεπιλεγμένου μικροφώνου του συστήματος.';

  @override
  String get viewLabel => 'Προβολή';

  @override
  String get viewLogs => 'Προβολή αρχείων καταγραφής';

  @override
  String voiceInstallFailed(String error) {
    return 'Η εγκατάσταση απέτυχε: ⁨$error⁩';
  }

  @override
  String get voiceModelNotInstalled =>
      'Δεν είναι εγκατεστημένο. Λήψη ~200 MB μία φορά· εκτελείται πλήρως στη συσκευή.';

  @override
  String get voiceModelNotInstalledLabel =>
      'Το μοντέλο φωνής δεν είναι εγκατεστημένο.';

  @override
  String get voiceRedownloadBody =>
      'Τα υπάρχοντα αρχεία μοντέλου θα διαγραφούν και το αρχείο ~200 MB θα ληφθεί ξανά. Η μεταγραφή φωνής δεν θα είναι διαθέσιμη μέχρι να ολοκληρωθεί η λήψη.';

  @override
  String get voiceRemoveBody =>
      'Η μεταγραφή φωνής θα απενεργοποιηθεί μέχρι να το επανεγκαταστήσετε. Μπορείτε να το εγκαταστήσετε ξανά οποτεδήποτε.';

  @override
  String get voiceTranscription => 'Μεταγραφή φωνής';

  @override
  String get weakIsolationDescription =>
      'Ασθενής απομόνωση — μόνο όριο χώρου ονομάτων, χωρίς όριο πυρήνα.';

  @override
  String get whenOffServerStaysStopped =>
      'Όταν είναι απενεργοποιημένο, ο διακομιστής μένει σταματημένος μέχρι να τον ξεκινήσετε.';

  @override
  String get speechModel => 'Μοντέλο ομιλίας';

  @override
  String get speechModelHint =>
      'Χρησιμοποιείται για μεταγραφή συσκέψεων και το μικρόφωνο του συνθέτη.';

  @override
  String get voiceModelInstalled =>
      'Εγκατεστημένο. Τροφοδοτεί τη μεταγραφή συσκέψεων και το κουμπί μικροφώνου του συνθέτη.';

  @override
  String get meetingMicSilentWarning =>
      'Το μικρόφωνό σας μπορεί να είναι σε σίγαση — οι άλλοι μιλούν αλλά τίποτα δεν φτάνει στο μικρόφωνό σας.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'Η εγγραφή και η μεταγραφή μένουν σε αυτό το μηχάνημα. Η σύνοψη γράφεται από πράκτορα, οπότε αν χρησιμοποιεί μοντέλο cloud το πρακτικό και οι σημειώσεις σας αποστέλλονται σε εκείνον τον πάροχο.';

  @override
  String get meetingTemplates => 'Πρότυπα σημειώσεων σύσκεψης';

  @override
  String get meetingTemplatesHint =>
      'Διαμορφώστε τη σύνοψη AI για ένα είδος σύσκεψης. Το ενεργό πρότυπο ισχύει για νέες και επανεκτελεσμένες συνόψεις.';

  @override
  String get meetingTemplateActive => 'Ενεργό πρότυπο';

  @override
  String get meetingTemplateAdd => 'Προσθήκη προτύπου';

  @override
  String get meetingTemplateNewTitle => 'Νέο πρότυπο';

  @override
  String get meetingTemplateEditTitle => 'Επεξεργασία προτύπου';

  @override
  String get meetingTemplateNameLabel => 'Όνομα';

  @override
  String get meetingTemplateNameHint => 'π.χ. ανασκόπηση sprint';

  @override
  String get meetingTemplateInstructionsLabel => 'Οδηγίες';

  @override
  String get meetingTemplateInstructionsHint =>
      'Πώς πρέπει η AI να δομεί και να τονίζει αυτές τις σημειώσεις;';

  @override
  String get agentAssistant => 'Βοηθός';

  @override
  String get workingMemory => 'Μνήμη εργασίας';

  @override
  String get workspaceName => 'Όνομα χώρου εργασίας';

  @override
  String get workspaceScopedSkills =>
      'Αρχεία δεξιοτήτων με εύρος χώρου εργασίας συνδεδεμένα σε πράκτορες.';

  @override
  String get workspaces => 'Χώροι εργασίας';

  @override
  String get conversationWorkingMemoryHint =>
      'Σημειώσεις, παρατηρήσεις και σχέδια που κρατούν οι εκτελέσεις αυτής της συνομιλίας μεταξύ των σειρών…';

  @override
  String get writeSkillContent =>
      'Γράψτε το περιεχόμενο της δεξιότητας εδώ (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count έτη',
      one: 'πριν από 1 έτος',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'Χθες';

  @override
  String get focusModeStart => 'Έναρξη συνεδρίας εστίασης';

  @override
  String get focusModeConfigTitle => 'Έναρξη συνεδρίας εστίασης';

  @override
  String get focusModeGoalLabel => 'Στόχος';

  @override
  String get focusModeGoalHint => 'Σε τι εργάζεστε;';

  @override
  String get focusModeDurationLabel => 'Διάρκεια';

  @override
  String get focusModeBlockNotifications => 'Αποκλεισμός ειδοποιήσεων';

  @override
  String get focusModeStartButton => 'Έναρξη';

  @override
  String get focusModeFloat => 'Ελαχιστοποίηση στη γραμμή';

  @override
  String get dismiss => 'Απόρριψη';

  @override
  String get acceptAndResolve => 'Αποδοχή και επίλυση';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'Ανασκοπείτε για $minutesλ — η έρευνα δείχνει ότι η ποιότητα ανασκόπησης μπορεί να πέσει μετά από 60 λεπτά. Σκεφτείτε ένα διάλειμμα.';
  }

  @override
  String get notificationSound => 'Ήχος ειδοποίησης';

  @override
  String get notificationSoundDescription =>
      'Ήχος που παίζει όταν εμφανίζεται ειδοποίηση.';

  @override
  String get notificationSoundNone => 'Κανένας';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Απαλό ping';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'Καμπάνα';

  @override
  String get notificationSoundDeskBell => 'Επιτραπέζιο κουδούνι';

  @override
  String get notificationSoundMessageLanded => 'Έφτασε μήνυμα';

  @override
  String get notificationSoundMigros => 'Migros';

  @override
  String get notificationSoundSbb => 'SBB';

  @override
  String get notificationSoundCff => 'CFF';

  @override
  String get notificationSoundFfs => 'FFS';

  @override
  String get notificationSoundPost => 'Post';

  @override
  String get notificationSoundTest => 'Δοκιμή';

  @override
  String get notificationVolume => 'Ένταση';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'Κανένα PR από τον/την ⁨@$login⁩ σε αυτόν τον χώρο εργασίας';
  }

  @override
  String get usersLabel => 'Χρήστες';

  @override
  String get mergePullRequest => 'Συγχώνευση pull request';

  @override
  String get forceMergePullRequest => 'Αναγκαστική συγχώνευση pull request';

  @override
  String get bypassAndMerge => 'Παράκαμψη και συγχώνευση';

  @override
  String get resolveConflicts => 'Επίλυση συγκρούσεων';

  @override
  String get reviewAgain => 'Ανασκόπηση ξανά';

  @override
  String get prRailActionsLabel => 'Ενέργειες pull request';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits θα συμπιεστούν',
      one: '1 commit θα συμπιεστεί',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'Συγχωνεύει το $head στο $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$viewed από $total αρχεία προβλήθηκαν';
  }

  @override
  String get closePullRequest => 'Κλείσιμο pull request';

  @override
  String get closePullRequestConfirm =>
      'Θέλετε σίγουρα να κλείσετε αυτό το pull request;';

  @override
  String get stackedPullRequests => 'Στοιβαγμένα pull requests';

  @override
  String partOfStack(int position, int total) {
    return 'Μέρος στοίβας ($position από $total)';
  }

  @override
  String get createStack => 'Δημιουργία στοίβας';

  @override
  String get createStackDialogTitle => 'Δημιουργία στοίβας pull request';

  @override
  String createStackDialogBody(int count) {
    return 'Αυτά τα $count pull requests θα στοιβαχτούν, από κάτω προς τα πάνω:';
  }

  @override
  String get createStackInvalidSelection =>
      'Επιλέξτε τουλάχιστον δύο pull requests από το ίδιο αποθετήριο για να δημιουργήσετε στοίβα';

  @override
  String get createStackNotAChain =>
      'Τα επιλεγμένα pull requests δεν σχηματίζουν αλυσίδα: ο βασικός κλάδος κάθε pull request πρέπει να είναι ο κλάδος head του προηγούμενου';

  @override
  String get createStackAlreadyStacked =>
      'Ένα ή περισσότερα επιλεγμένα pull requests ανήκουν ήδη σε στοίβα';

  @override
  String get stackCreated => 'Η στοίβα δημιουργήθηκε';

  @override
  String get stackCreationFailed => 'Δεν ήταν δυνατή η δημιουργία της στοίβας';

  @override
  String get squashAndMerge => 'Squash και συγχώνευση';

  @override
  String get createMergeCommit => 'Δημιουργία commit συγχώνευσης';

  @override
  String get rebaseAndMerge => 'Rebase και συγχώνευση';

  @override
  String get mergeMethod => 'Μέθοδος συγχώνευσης';

  @override
  String get commitTitle => 'Τίτλος commit';

  @override
  String get commitDescription => 'Περιγραφή commit';

  @override
  String get pullRequestMerged => 'Το pull request συγχωνεύθηκε';

  @override
  String get pullRequestClosed => 'Το pull request έκλεισε';

  @override
  String failedToMergePr(String error) {
    return 'Αποτυχία συγχώνευσης: ⁨$error⁩';
  }

  @override
  String failedToClosePr(String error) {
    return 'Αποτυχία κλεισίματος: ⁨$error⁩';
  }

  @override
  String get markReadyForReview => 'Έτοιμο για ανασκόπηση';

  @override
  String get markReadyForReviewConfirm =>
      'Αυτό το pull request θα βγει από το πρόχειρο. Οι κριτές ειδοποιούνται, οι υποχρεωτικοί έλεγχοι αρχίζουν να δεσμεύουν τη συγχώνευση και οποιαδήποτε αυτοματοποίηση που περιμένει έτοιμα pull requests εκτελείται.';

  @override
  String get convertToDraft => 'Μετατροπή σε πρόχειρο';

  @override
  String get convertToDraftConfirm =>
      'Αυτό το pull request θα επιστρέψει σε πρόχειρο. Τα εκκρεμή αιτήματα ανασκόπησης απορρίπτονται και δεν μπορεί να συγχωνευθεί μέχρι να το σημειώσετε ξανά ως έτοιμο.';

  @override
  String get pullRequestMarkedReady =>
      'Το pull request σημειώθηκε ως έτοιμο για ανασκόπηση';

  @override
  String get pullRequestConvertedToDraft =>
      'Το pull request μετατράπηκε σε πρόχειρο';

  @override
  String failedToMarkPrReady(String error) {
    return 'Αποτυχία σήμανσης ως έτοιμου για ανασκόπηση: ⁨$error⁩';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Αποτυχία μετατροπής σε πρόχειρο: ⁨$error⁩';
  }

  @override
  String get checksFailing => 'Οι έλεγχοι αποτυγχάνουν';

  @override
  String get reviewsPending => 'Ορισμένες ανασκοπήσεις εκκρεμούν';

  @override
  String get mergeConflictsWithBase =>
      'Αυτός ο κλάδος έχει συγκρούσεις που πρέπει να επιλυθούν';

  @override
  String get branchOutOfDateWithBase =>
      'Αυτός ο κλάδος είναι παλιός σε σχέση με τον βασικό κλάδο';

  @override
  String get mergeBlockedByBranchProtection =>
      'Η προστασία κλάδου αποκλείει αυτή τη συγχώνευση';

  @override
  String get confirm => 'Επιβεβαίωση';

  @override
  String get trustedSitesSectionTitle => 'Έμπιστοι ιστότοποι';

  @override
  String get trustedSitesEmpty =>
      'Κανένας έμπιστος ιστότοπος. Προσθέστε τομέα για να απενεργοποιήσετε τον αποκλεισμό σε αυτόν.';

  @override
  String get addTrustedSite => 'Προσθήκη έμπιστου ιστότοπου';

  @override
  String get removeTrustedSite => 'Αφαίρεση';

  @override
  String get disableBlockingForThisSite =>
      'Απενεργοποίηση αποκλεισμού σε αυτόν τον ιστότοπο';

  @override
  String get enableBlockingForThisSite =>
      'Ενεργοποίηση αποκλεισμού σε αυτόν τον ιστότοπο';

  @override
  String get enterDomainHint => 'π.χ. ⁨example.com⁩';

  @override
  String get invalidDomain => 'Εισαγάγετε έγκυρο τομέα (π.χ. ⁨example.com⁩)';

  @override
  String get pageLoadTimedOut =>
      'Η φόρτωση της σελίδας έληξε. Επαναφορτώστε ή ανοίξτε στο πρόγραμμα περιήγησης.';

  @override
  String get pipelinesScreenTitle => 'Pipelines';

  @override
  String get pipelinesScreenSubtitle =>
      'Δηλωτικές ροές εργασίας πρακτόρων πολλαπλών βημάτων';

  @override
  String get pipelinesRunPipeline => 'Εκτέλεση pipeline';

  @override
  String get pipelineRunLauncherTitle => 'Εκτέλεση pipeline';

  @override
  String get pipelineRunSubtitle =>
      'Επιλέξτε pipeline και συμπληρώστε τις εισόδους του για να ξεκινήσει μια εκτέλεση.';

  @override
  String get pipelineRunNoInputsBadge => 'Χωρίς εισόδους';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count είσοδοι',
      one: '1 είσοδος',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'Αυτό το pipeline δεν δέχεται εισόδους.';

  @override
  String get pipelineRunSubmit => 'Εκτέλεση pipeline';

  @override
  String get pipelineRunCouldNotStart =>
      'Δεν ήταν δυνατή η έναρξη της εκτέλεσης.';

  @override
  String pipelineRunStarted(String name) {
    return 'Ξεκίνησε το $name';
  }

  @override
  String get pipelineRunEmptyTitle => 'Κανένα pipeline έτοιμο για εκτέλεση';

  @override
  String get pipelineRunEmptyHint =>
      'Ενεργοποιήστε ένα pipeline και την χειροκίνητη εκτέλεση στον επεξεργαστή του για να το εκκινήσετε εδώ.';

  @override
  String get pipelineRunManagePipelines => 'Διαχείριση pipelines';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Ταυτοχρονισμός';

  @override
  String get pipelineRunSettingsMaxParallel => 'Μέγιστες παράλληλες εκτελέσεις';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'Αφήστε κενό για απεριόριστο. Επιπλέον εκτελέσεις περιμένουν σε ουρά και ξεκινούν όταν ελευθερωθούν θέσεις.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Απεριόριστο';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'Εισαγάγετε ακέραιο 1 ή μεγαλύτερο, ή αφήστε κενό για απεριόριστο.';

  @override
  String get pipelineRunSettingsCostCap => 'Όριο κόστους ανά εκτέλεση';

  @override
  String get pipelineRunSettingsCostCapHint => 'Χωρίς όριο';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'Σε δολάρια. Μια εκτέλεση που το φτάνει μένει κρατημένη έως ότου κάποιος αυξήσει το όριό της. Αφήστε κενό για χωρίς όριο.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Εισαγάγετε ποσό μεγαλύτερο από μηδέν, έως $ceiling, ή αφήστε το κενό.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Είσοδοι';

  @override
  String get pipelineRunSettingsAddInput => 'Προσθήκη εισόδου';

  @override
  String get pipelineRunSettingsNoInputs => 'Δεν υπάρχουν ακόμη είσοδοι.';

  @override
  String get pipelineInputEditTitle => 'Πεδίο εισόδου';

  @override
  String get pipelineInputKeyLabel => 'Κλειδί';

  @override
  String get pipelineInputKeyHelp =>
      'Κλειδί κατάστασης κάτω από το οποίο αποθηκεύεται η τιμή (π.χ. ⁨repo_full_name⁩).';

  @override
  String get pipelineInputLabelLabel => 'Ετικέτα';

  @override
  String get pipelineInputTypeLabel => 'Τύπος';

  @override
  String get pipelineInputOptionsLabel => 'Επιλογές (χωρισμένες με κόμμα)';

  @override
  String get pipelineInputDefaultLabel => 'Προεπιλεγμένη τιμή';

  @override
  String get pipelineInputPlaceholderLabel => 'Υπόδειξη';

  @override
  String get pipelineInputHelpLabel => 'Κείμενο βοήθειας';

  @override
  String get pipelineInputRequiredLabel => 'Υποχρεωτικό';

  @override
  String get pipelineInputTypeText => 'Κείμενο';

  @override
  String get pipelineInputTypeMultiline => 'Κείμενο πολλών γραμμών';

  @override
  String get pipelineInputTypeNumber => 'Αριθμός';

  @override
  String get pipelineInputTypeBoolean => 'Διακόπτης';

  @override
  String get pipelineInputTypeSelect => 'Επιλογή';

  @override
  String get pipelineRunsEmpty => 'Δεν υπάρχουν ακόμη εκτελέσεις pipeline';

  @override
  String get pipelineRunsEmptyHint =>
      'Κάντε κλικ στο «Εκτέλεση pipeline» για να ξεκινήσετε μία.';

  @override
  String get pipelinesNoSteps => 'Δεν έχουν καταγραφεί ακόμη βήματα';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Επιλέξτε χώρο εργασίας για να δείτε τα pipelines του';

  @override
  String pipelinesLoadError(String error) {
    return 'Αποτυχία φόρτωσης pipelines: ⁨$error⁩';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Αποτυχία έναρξης pipeline: ⁨$error⁩';
  }

  @override
  String get pipelineStatusPending => 'Εκκρεμεί';

  @override
  String get pipelineStatusQueued => 'Σε ουρά';

  @override
  String get pipelineStatusRunning => 'Σε εκτέλεση';

  @override
  String get pipelineStatusSuspended => 'Σε αναστολή';

  @override
  String get pipelineStatusCompleted => 'Ολοκληρώθηκε';

  @override
  String get pipelineStatusFailed => 'Απέτυχε';

  @override
  String get pipelineStatusCancelled => 'Ακυρώθηκε';

  @override
  String get pipelineStatusSkipped => 'Παραλείφθηκε';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed από $total βήματα';
  }

  @override
  String get pipelineStepStarted => 'Ξεκίνησε';

  @override
  String get pipelineStepFinished => 'Ολοκληρώθηκε';

  @override
  String get pipelineStepDurationLabel => 'Διάρκεια';

  @override
  String get pipelineStepError => 'Σφάλμα';

  @override
  String get pipelineStepInput => 'Είσοδος';

  @override
  String get pipelineStepOutput => 'Έξοδος';

  @override
  String get pipelineStepNotExecuted => 'Δεν έχει εκτελεστεί ακόμη';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'Απέτυχε στο $step';
  }

  @override
  String get pipelineRunTriggerManual => 'Χειροκίνητα';

  @override
  String get pipelineStepSkippedReason => 'Παραλείφθηκε';

  @override
  String get pipelineStepPriorAttempts => 'Προηγούμενες προσπάθειες';

  @override
  String get pipelineStepAttemptLabel => 'Προσπάθεια';

  @override
  String pipelineStepAttemptN(int number) {
    return 'Προσπάθεια $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Διακόπηκε';

  @override
  String get pipelineRunColumnPipeline => 'Pipeline';

  @override
  String get pipelineRunColumnDuration => 'Διάρκεια';

  @override
  String get pipelineRunQueueNext => 'Επόμενο';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$position στην ουρά';
  }

  @override
  String get pipelineRunColumnStarted => 'Ξεκίνησε';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Επανεκτέλεση $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'Προσπάθεια $number';
  }

  @override
  String get pipelineRunAttempts => 'Προσπάθειες';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'Προσπάθεια $number από $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'Τελευταία προσπάθεια';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'πρώτη έναρξη $time';
  }

  @override
  String get pipelineRunFilterAll => 'Όλα';

  @override
  String get pipelineRunFilterEmpty =>
      'Καμία εκτέλεση δεν ταιριάζει με αυτό το φίλτρο';

  @override
  String get relativeJustNow => 'μόλις τώρα';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count λεπτά',
      one: 'πριν από 1 λεπτό',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count ώρες',
      one: 'πριν από 1 ώρα',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count ημέρες',
      one: 'πριν από 1 ημέρα',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Pipelines';

  @override
  String get pipelinesTitle => 'Pipelines';

  @override
  String get pipelinesSubtitle =>
      'Επεξεργαστής μεταφοράς και απόθεσης για pipelines που αλυσιδώνουν εκτελέσεις πρακτόρων, ελέγχους και εγκρίσεις.';

  @override
  String get pipelinesNew => 'Νέο pipeline';

  @override
  String get pipelinesEmpty =>
      'Δεν υπάρχουν ακόμη pipelines. Δημιουργήστε ένα για να ξεκινήσετε.';

  @override
  String get pipelineBuiltInBadge => 'Ενσωματωμένο';

  @override
  String get pipelineDuplicate => 'Δημιουργία αντιγράφου';

  @override
  String pipelineCopyName(String name) {
    return '$name (αντίγραφο)';
  }

  @override
  String get pipelineMoreActions => 'Περισσότερες ενέργειες';

  @override
  String get pipelineReadOnlyNotice =>
      'Τα ενσωματωμένα pipeline είναι μόνο για ανάγνωση. Δημιουργήστε αντίγραφο για να κάνετε αλλαγές.';

  @override
  String get pipelineAlwaysOn =>
      'Πάντα ενεργό. Άλλες λειτουργίες εξαρτώνται από αυτό το pipeline.';

  @override
  String get pipelineTriggerLabel => 'Ενεργοποίηση';

  @override
  String get pipelineDeleteConfirmTitle => 'Διαγραφή pipeline;';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Διαγραφή του pipeline $name; Αυτή η ενέργεια δεν αναιρείται.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Σύρετε τύπους κόμβων από την πλαϊνή γραμμή στον καμβά και συνδέστε τους.';

  @override
  String get unsavedChanges => 'Μη αποθηκευμένες αλλαγές';

  @override
  String get nodeLibraryTitle => 'Βιβλιοθήκη κόμβων';

  @override
  String get nodeLibraryHint =>
      'Σύρετε οποιαδήποτε καταχώριση στον καμβά για να προσθέσετε κόμβο.';

  @override
  String get editorEmptyCanvas =>
      'Σύρετε έναν κόμβο από τη βιβλιοθήκη για να ξεκινήσετε.';

  @override
  String get pipelineWhenThisHappens => 'Όταν συμβεί αυτό';

  @override
  String get pipelineDoThis => 'Κάντε αυτό';

  @override
  String get pipelineTidyUp => 'Τακτοποίηση διάταξης';

  @override
  String get pipelineEditorHint =>
      'Σύρετε τα βήματα για διάταξη · σύρετε μια λαβή για σύνδεση';

  @override
  String get pipelineRemoveConnection => 'Αφαίρεση σύνδεσης';

  @override
  String get pipelineDragToConnect => 'Σύρετε για σύνδεση';

  @override
  String get pipelineNewDefaultName => 'Νέο pipeline';

  @override
  String get nodeCategoryTriggers => 'Εναύσματα';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Προσθήκη εναύσματος';

  @override
  String get nodeConfigTitle => 'Ρύθμιση κόμβου';

  @override
  String get nodeConfigLabel => 'Ετικέτα';

  @override
  String get nodeSectionSubPipeline => 'Υπο-pipeline';

  @override
  String get nodeConfigCallPipeline => 'Pipeline για εκτέλεση';

  @override
  String get nodeConfigCallPipelineHint => 'Επιλέξτε pipeline…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'Αυτό το βήμα χρειάζεται ένα pipeline για εκτέλεση.';

  @override
  String get nodeConfigCallNoPipeline => 'Δεν έχει επιλεγεί pipeline';

  @override
  String get nodeConfigCallInputsHelp =>
      'Με αυτές τις τιμές ξεκινά το pipeline που καλείται. Γράψτε μια τιμή ή ένα υποκατάστατο σε διπλές αγκύλες για να περάσετε μία τιμή από αυτή την εκτέλεση. Ένα υποκατάστατο από μόνο του περνά την τιμή αμετάβλητη, οπότε μια λίστα μένει λίστα. Αυτές υπερισχύουν των κλειδιών εισόδου με το ίδιο όνομα.';

  @override
  String get nodeConfigCallInputName => 'Όνομα εισόδου';

  @override
  String get nodeConfigCallInputValue => 'Τιμή';

  @override
  String get pipelineNodeSectionPrompt => 'Προτροπή';

  @override
  String get pipelineAgentsSection => 'Πράκτορες';

  @override
  String get pipelineAgentsNoneLinked =>
      'Δεν είναι συνδεδεμένος κόμβος Πράκτορα. Σύρετε από τη θύρα ενός κόμβου Πράκτορα στο κάτω άκρο αυτού του κόμβου για να τον συνδέσετε.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'Εκτελείται με: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault =>
      'προεπιλεγμένο μοντέλο του χώρου εργασίας';

  @override
  String get pipelineAgentModelUnsetDefault =>
      'Προεπιλεγμένο μοντέλο χώρου εργασίας';

  @override
  String get pipelineAgentModelUnsetLinked =>
      'Μοντέλο των συνδεδεμένων πρακτόρων';

  @override
  String get pipelineAgentSkillsAllShort => 'όλες οι δεξιότητες';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count δεξιότητες',
      one: '1 δεξιότητα',
      zero: 'καμία δεξιότητα',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Ορισμός εδώ';

  @override
  String get pipelineAgentDefineHereHelp =>
      'Εφαρμόζεται πάνω από τους συνδεδεμένους κόμβους Πράκτορα: η προτροπή του έρχεται μετά τη δική τους, το μοντέλο του υπερισχύει και οι δεξιότητές του προστίθενται στις δικές τους.';

  @override
  String get pipelineAgentsNotAnAgent =>
      'Δεν είναι κόμβος Πράκτορα αυτού του pipeline';

  @override
  String get pipelineAgentsMoveUp => 'Μετακίνηση πάνω';

  @override
  String get pipelineAgentsMoveDown => 'Μετακίνηση κάτω';

  @override
  String get pipelineAgentsOpen => 'Εμφάνιση κόμβου';

  @override
  String get pipelineAgentsUnlink => 'Αποσύνδεση';

  @override
  String get pipelineAgentNodeTitle => 'Πράκτορας';

  @override
  String get pipelineAgentEyebrow => 'Πράκτορας';

  @override
  String get pipelineAgentDragToLink =>
      'Σύρετε σε έναν κόμβο για να συνδέσετε αυτόν τον πράκτορα';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Κόμβος πράκτορα $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Συνδέεται με';

  @override
  String get pipelineAgentUsedByNone =>
      'Κανένας κόμβος δεν εκτελεί ακόμη αυτόν τον πράκτορα.';

  @override
  String get pipelineAgentName => 'Όνομα';

  @override
  String get pipelineAgentNameHint => 'Αναθεωρητής';

  @override
  String get pipelineAgentPrompt => 'Οδηγίες';

  @override
  String get pipelineAgentPromptHelp =>
      'Ποιος είναι ο πράκτορας και πώς δουλεύει. Έρχεται πριν από την προτροπή κάθε κόμβου που τον εκτελεί.';

  @override
  String get pipelineAgentPromptHint =>
      'Ελέγχετε τα pull requests για ορθότητα και ασφάλεια.';

  @override
  String get pipelineAgentModel => 'Μοντέλο';

  @override
  String get pipelineAgentSkills => 'Δεξιότητες';

  @override
  String get pipelineAgentSkillsAll => 'Προσφορά όλων των δεξιοτήτων';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'Περιλαμβάνει δεξιότητες που προστίθενται αργότερα.';

  @override
  String get pipelineAgentSkillsSearch => 'Αναζήτηση δεξιοτήτων';

  @override
  String pipelineAgentSkillsCount(int selected, int total) {
    final intl.NumberFormat selectedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String selectedString = selectedNumberFormat.format(selected);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$selectedString από $totalString επιλεγμένες',
      one: '$selectedString από 1 επιλεγμένη',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Επιλογή όλων';

  @override
  String get pipelineAgentSkillsSelectNone => 'Κατάργηση επιλογής όλων';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Χώρος εργασίας';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'Δεν έχουν εγκατασταθεί δεξιότητες χώρου εργασίας.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'Δεν είναι πλέον διαθέσιμες';

  @override
  String get pipelineIssueAgentMissing =>
      'Αυτός ο κόμβος εκτελεί πράκτορα, αλλά δεν ονομάζει κανέναν. Συνδέστε έναν κόμβο Πράκτορα ή ορίστε έναν εδώ.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'Συνδέει το “$name”, που δεν είναι κόμβος Πράκτορα αυτού του pipeline.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'Αυτός ο κόμβος Πράκτορα δεν ορίζει τίποτα. Δώστε του οδηγίες, μοντέλο ή δεξιότητες.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'Κανένας κόμβος δεν εκτελεί αυτόν τον πράκτορα. Συνδέστε τον σε έναν κόμβο που εκτελεί πράκτορα, ή αφαιρέστε τον.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'Αυτός ο κόμβος δεν εκτελεί πράκτορα, οπότε δεν μπορεί να συνδέσει ή να ορίσει έναν.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'Ένας κόμβος Πράκτορα δεν εκτελείται ποτέ στη ροή. Συνδέστε τον στην είσοδο πράκτορα ενός κόμβου αντί να τον καλωδιώσετε.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return 'Το “$ref” δεν είναι αναφορά δεξιότητας.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Επιλέξτε μαζί το μοντέλο και τον πάροχό του.';

  @override
  String get pipelineIssueError => 'Σφάλμα';

  @override
  String get pipelineIssueWarning => 'Προειδοποίηση';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κόμβοι για διόρθωση',
      one: '1 κόμβος για διόρθωση',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κόμβοι για έλεγχο',
      one: '1 κόμβος για έλεγχο',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (μη διαθέσιμο)';
  }

  @override
  String get modelFieldLabel => 'Μοντέλο';

  @override
  String get nodeSectionGoal => 'Προϋπολογισμός και συμβόλαιο';

  @override
  String get nodeSectionData => 'Είσοδος και έξοδος';

  @override
  String get nodeSectionFlow => 'Πότε εκτελείται';

  @override
  String get nodeSectionFailure => 'Χρονικό όριο και επαναλήψεις';

  @override
  String get nodeSectionOutputRules => 'Κανόνες εξόδου';

  @override
  String get nodeSectionRetention => 'Διατήρηση';

  @override
  String get nodeSectionFilter => 'Φίλτρο';

  @override
  String get triggerSectionTiming => 'Χρονισμός';

  @override
  String get triggerSectionEndpoint => 'Endpoint';

  @override
  String nodeSectionSetCount(int count) {
    return '$count ορισμένα';
  }

  @override
  String get nodeConfigStartWhen => 'Έναρξη όταν';

  @override
  String get nodeConfigStartWhenAny =>
      'Ολοκληρωθεί οποιοδήποτε εισερχόμενο βήμα';

  @override
  String get nodeConfigStartWhenAll =>
      'Έχουν ολοκληρωθεί όλα τα εισερχόμενα βήματα';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'Ανοίχτηκε από τον κόμβο $node';
  }

  @override
  String get nodeConfigRoomHint => 'Επιλέξτε χώρο…';

  @override
  String get nodeConfigRoomHelp =>
      'Πού εργάζονται οι πράκτορες αυτού του κόμβου: ο χώρος που ανοίγει ένας κόμβος Open conversation για την εκτέλεση, ή ένας υπάρχων χώρος.';

  @override
  String get nodeConfigRoomMissing =>
      'Αυτός ο κόμβος χρειάζεται χώρο. Προσθέστε πριν από αυτόν έναν κόμβο Open conversation ή επιλέξτε έναν υπάρχοντα χώρο.';

  @override
  String get nodeSectionNotification => 'Ειδοποίηση';

  @override
  String get nodeConfigNotifyTitle => 'Τίτλος';

  @override
  String get nodeConfigNotifyTitleHint => 'Ολοκλήρωση pipeline';

  @override
  String get nodeConfigNotifyMessage => 'Μήνυμα';

  @override
  String get nodeSectionLoop => 'Επανάληψη';

  @override
  String get nodeConfigLoopList => 'Λίστα για επανάληψη';

  @override
  String get nodeConfigLoopListHelp =>
      'Το κλειδί κατάστασης που περιέχει τη λίστα. Ο κόμβος εκτελεί τον πράκτορά του μία φορά για κάθε στοιχείο.';

  @override
  String get nodeConfigLoopItem => 'Όνομα στοιχείου';

  @override
  String get nodeConfigLoopItemHelp =>
      'Πώς ονομάζεται κάθε στοιχείο μέσα στην προτροπή, ως υποκατάστατο διπλών αγκίστρων. Αν το αφήσετε κενό, χρησιμοποιείται το item.';

  @override
  String get nodeConfigInputKeys => 'Κλειδιά εισόδου (χωρισμένα με κόμμα)';

  @override
  String get nodeConfigInputKeysHelp =>
      'Κλειδιά κατάστασης που καταναλώνει αυτός ο κόμβος. Χρησιμοποιούνται για αντικατάσταση υποκατάστατων στην προτροπή.';

  @override
  String get nodeConfigRepos => 'Αποθετήρια προς κλωνοποίηση';

  @override
  String get nodeConfigReposHelp =>
      'Αποθετήρια που κλωνοποιούνται και ευρετηριάζονται όταν αυτός ο κόμβος ξεκινά τη συνομιλία του. Η επιλογή όλων κλωνοποιεί όλα (η προεπιλογή).';

  @override
  String get nodeConfigRepoBranchHint => 'Κλάδος (προεπιλογή)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'Ο κλάδος από τον οποίο κόβεται κάθε checkout. Αφήστε κενό για τον προεπιλεγμένο κλάδο του αποθετηρίου — το worktree παίρνει τον δικό του κλάδο, ώστε τίποτα που κάνει commit ο πράκτορας να μην πέφτει σε αυτόν.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Δυναμικές καταχωρίσεις που διατηρήθηκαν: ⁨$entries⁩';
  }

  @override
  String get nodeConfigCreateConversation => 'Άνοιγμα συνομιλίας σε αυτόν';

  @override
  String get nodeConfigCreateConversationHelp =>
      'Αφήστε το απενεργοποιημένο όταν ακολουθούν πολλοί κόμβοι πρακτόρων — καθένας ανοίγει τη δική του επώνυμη ροή. Ενεργοποιήστε το όταν ακολουθεί ένας κόμβος πράκτορα, ώστε ο χώρος να μην εμφανίζει ανώνυμη συνομιλία δίπλα του.';

  @override
  String get nodeConfigConversationTitle => 'Όνομα συνομιλίας';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Δώστε στον επόμενο κόμβο πράκτορα το ίδιο όνομα και εργάζονται στην ίδια ροή. Προεπιλογή είναι η ετικέτα του κόμβου.';

  @override
  String get nodeConfigSpaceName => 'Όνομα χώρου';

  @override
  String get nodeConfigSpaceNameHelp =>
      'Πώς ονομάζεται ο χώρος που ανοίγει αυτός ο κόμβος. Υποστηρίζει τα ίδια υποκατάστατα κατάστασης με μια προτροπή. Αφήστε κενό για την ετικέτα του κόμβου.';

  @override
  String get nodeConfigSpaceNameHint => 'Ανασκόπηση του pr_number';

  @override
  String get nodeConfigStreamTitle => 'Όνομα συνομιλίας';

  @override
  String get nodeConfigStreamTitleHelp =>
      'Η επώνυμη ροή στην οποία εργάζεται ο πράκτορας αυτού του κόμβου μέσα στον χώρο. Υποστηρίζει τα ίδια υποκατάστατα κατάστασης με μια προτροπή. Αν μείνει κενό, η σειρά πέφτει στη μόνιμη συνομιλία του χώρου, όπου μια εξάπλωση παρεμβάλλει κάθε πράκτορα.';

  @override
  String get nodeConfigConversationTitleHint => 'Ανάλυση αρχιτεκτονικής';

  @override
  String get nodeConfigOutputKey => 'Κλειδί εξόδου';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'Τα επόμενα βήματα το διαβάζουν ως $reference.';
  }

  @override
  String get variableInsert => 'Εισαγωγή μεταβλητής';

  @override
  String get variableNoMatch => 'Καμία μεταβλητή δεν ταιριάζει';

  @override
  String get variableSourceStep => 'Έξοδοι βημάτων';

  @override
  String get variableSourceInput => 'Είσοδοι εκτέλεσης';

  @override
  String get variableSourceTrigger => 'Ενεργοποιητής';

  @override
  String get variableSourceRun => 'Κάθε εκτέλεση';

  @override
  String get variableSourceLoop => 'Αυτός ο βρόχος';

  @override
  String variableFromStep(String step) {
    return 'Γράφεται από το βήμα $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'Στέλνεται από τον ενεργοποιητή $trigger';
  }

  @override
  String get variableFromTriggerAny => 'Στέλνεται από τον ενεργοποιητή';

  @override
  String variableFromInput(String input) {
    return 'Η είσοδος εκτέλεσης $input, συμπληρωμένη για χειροκίνητη εκτέλεση';
  }

  @override
  String get variableFromRun => 'Ορίζεται για κάθε εκτέλεση';

  @override
  String get variableFromLoop => 'Το στοιχείο που επεξεργάζεται αυτός ο βρόχος';

  @override
  String get variableMayBeMissing =>
      'Δεν την έχουν όλες οι εκτελέσεις. Διαβάζεται ως κενή όταν λείπει.';

  @override
  String get variableUnknown =>
      'Τίποτα πριν από αυτό το βήμα δεν την παρέχει. Διαβάζεται ως κενή.';

  @override
  String get variableUnverified =>
      'Δεν εμφανίζεται για αυτό το βήμα. Διαβάζεται ως κενή, εκτός αν την στέλνει ο ενεργοποιητής.';

  @override
  String variableNotUpstream(String step) {
    return 'Το βήμα $step τη γράφει, αλλά δεν εκτελείται πριν από αυτό. Συνδέστε εκείνο το βήμα ανάντη.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Μη διαθέσιμες εδώ: $names';
  }

  @override
  String get variableTypeText => 'Κείμενο';

  @override
  String get variableTypeNumber => 'Αριθμός';

  @override
  String get variableTypeBoolean => 'Αληθές ή ψευδές';

  @override
  String get variableTypeList => 'Λίστα';

  @override
  String get variableTypeObject => 'Αντικείμενο';

  @override
  String get nodeConfigPrompt => 'Πρότυπο προτροπής';

  @override
  String get nodeConfigPromptHelp =>
      'Χρησιμοποιήστε υποκατάστατα διπλών αγκίστρων για να πάρετε τιμές από την κατάσταση κατά την εκτέλεση.';

  @override
  String get nodeConfigScript => 'Σενάριο Bash';

  @override
  String get nodeConfigScriptHelp =>
      'Εκτελείται με bash -c στο sandbox του λειτουργικού συστήματος. Τα GH_TOKEN και GITHUB_TOKEN περιέχουν ένα διακριτικό μόνο ανάγνωσης για το συνδεδεμένο αποθετήριο. Τα υποκατάστατα μπαίνουν σε εισαγωγικά και αντικαθίστανται πριν την εκτέλεση.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'Κλειδί δρομολόγησης από $source';
  }

  @override
  String get conditionSectionTitle => 'Συνθήκη';

  @override
  String get conditionMode => 'Λειτουργία';

  @override
  String get conditionModeFilesAny => 'Υπάρχει αρχείο(-α) — οποιοδήποτε';

  @override
  String get conditionModeFilesAll => 'Υπάρχουν αρχεία — όλα';

  @override
  String get conditionModeComparison => 'Σύγκριση';

  @override
  String get conditionModeSwitch => 'Διακόπτης';

  @override
  String get conditionFilePaths => 'Διαδρομές αρχείων';

  @override
  String get conditionFilePathsAnyHelp =>
      'Μία διαδρομή ανά γραμμή, σχετική με τον βασικό κατάλογο. Δρομολογεί true όταν υπάρχει οποιαδήποτε.';

  @override
  String get conditionFilePathsAllHelp =>
      'Μία διαδρομή ανά γραμμή, σχετική με τον βασικό κατάλογο. Δρομολογεί true μόνο όταν υπάρχουν όλες.';

  @override
  String get conditionBaseKey => 'Κλειδί βασικού καταλόγου';

  @override
  String get conditionBaseKeyHelp =>
      'Κλειδί κατάστασης που κρατά τον κατάλογο ως προς τον οποίο επιλύονται οι διαδρομές (προεπιλογή ⁨repo_local_path⁩).';

  @override
  String get conditionRecursive => 'Αναζήτηση σε υποκαταλόγους';

  @override
  String get conditionNegate => 'Αντιστροφή: δρομολόγηση true όταν λείπει';

  @override
  String get conditionLeft => 'Αριστερή τιμή';

  @override
  String get conditionOperator => 'Τελεστής';

  @override
  String get conditionRight => 'Δεξιά τιμή';

  @override
  String get conditionSwitchKey => 'Διακόπτης σε κλειδί κατάστασης';

  @override
  String get conditionCases => 'Περιπτώσεις (χωρισμένες με κόμμα)';

  @override
  String get conditionCasesHelp =>
      'Κλειδιά δρομολόγησης για αντιστοίχιση με την τιμή, με τη σειρά.';

  @override
  String get conditionDefaultCase => 'Προεπιλεγμένη περίπτωση';

  @override
  String get triggerManualHelp =>
      'Εμφάνιση στη σελίδα εκτέλεσης και έναρξη χειροκίνητα.';

  @override
  String get triggerKindSchedule => 'Σε χρονοδιάγραμμα';

  @override
  String get triggerScheduleExprLabel =>
      'Χρονοδιάγραμμα (cron ή every:seconds)';

  @override
  String get triggerTimezoneLabel => 'Ζώνη ώρας (προαιρετικά)';

  @override
  String get triggerCatchUpLabel => 'Σε χαμένες εκτελέσεις';

  @override
  String get triggerCatchUpRunOnce => 'Εκτέλεση μία φορά';

  @override
  String get triggerCatchUpSkip => 'Παράλειψη';

  @override
  String get syncHealthTitle => 'Υγεία συγχρονισμού';

  @override
  String get syncHealthNeverSynced => 'Δεν συγχρονίστηκε ποτέ';

  @override
  String get syncOutcomeOk => 'Συγχρονίστηκε';

  @override
  String get syncOutcomeFailed => 'Απέτυχε';

  @override
  String get syncOutcomeSkipped => 'Παραλείφθηκε';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count διαδοχικές αποτυχίες';
  }

  @override
  String get triggerWebhookHelp =>
      'Δημιουργείται υπογεγραμμένο URL webhook. Εξωτερικά συστήματα κάνουν POST σε αυτό για να ξεκινήσουν αυτό το pipeline.';

  @override
  String get triggerWebhookPathLabel => 'Διαδρομή webhook';

  @override
  String get triggerMatchStatusLabel => 'Μόνο όταν η κατάσταση είναι';

  @override
  String get triggerSummaryNone => 'Χωρίς εναύσματα';

  @override
  String triggerEverySeconds(int seconds) {
    return 'Κάθε $secondsδ';
  }

  @override
  String get triggerEventManual => 'Χειροκίνητη εκτέλεση';

  @override
  String get triggerEventSchedule => 'Χρονοδιάγραμμα';

  @override
  String get triggerEventPrStatusChanged => 'Άλλαξε η κατάσταση του PR';

  @override
  String get triggerEventExternalPr => 'Άνοιξε εξωτερικό PR';

  @override
  String get triggerEventPrPublished => 'Δημοσιεύτηκε PR';

  @override
  String get triggerEventPrMerged => 'Συγχωνεύθηκε PR';

  @override
  String get triggerEventRepoAdded => 'Προστέθηκε αποθετήριο';

  @override
  String get triggerEventCodeGraphWatch => 'Αλλαγή αρχείου';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αλλαγμένα αρχεία',
      one: '1 αλλαγμένο αρχείο',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count ακόμη';
  }

  @override
  String get pipelineRunCauseRescan => 'Άλλαξε στον δίσκο';

  @override
  String get pipelineRunCauseInitial => 'Πρώτο ευρετήριο αυτού του checkout';

  @override
  String get triggerEventMessageReceived => 'Ελήφθη μήνυμα';

  @override
  String get triggerEventTicketCompleted => 'Το εισιτήριο ολοκληρώθηκε';

  @override
  String get triggerEventTicketFailed => 'Το εισιτήριο απέτυχε';

  @override
  String get triggerEventTicketCancelled => 'Το εισιτήριο ακυρώθηκε';

  @override
  String get triggerEventBudgetCrossed => 'Υπερβήθηκε το όριο προϋπολογισμού';

  @override
  String get nodeLibrarySearchHint => 'Αναζήτηση κόμβων';

  @override
  String get nodeLibraryNoMatches => 'Κανένας αντίστοιχος κόμβος';

  @override
  String get nodeCategoryFlow => 'Ροή και λογική';

  @override
  String get nodeCategoryPr => 'Ανασκόπηση PR';

  @override
  String get nodeCategoryAgents => 'Πράκτορες';

  @override
  String get nodeCategoryMessaging => 'Μηνύματα';

  @override
  String get nodeCategoryCode => 'Κώδικας';

  @override
  String get triggerDisabledTag => 'ανεν.';

  @override
  String get pipelineInputTypeRepo => 'Αποθετήριο';

  @override
  String get pipelineRunNoRepos =>
      'Δεν υπάρχουν ακόμη αποθετήρια σε αυτόν τον χώρο εργασίας.';

  @override
  String get ticketingProvider => 'Πάροχος εισιτηρίων';

  @override
  String get connectGitHubAndTicketing =>
      'Συνδέστε έναν κεντρικό κώδικα ώστε το Control Center να διαβάζει τα pull requests, τα issues και τις ανασκοπήσεις σας. Τα διαπιστευτήρια τα κρατά ο διακομιστής σας, ποτέ αυτό το μηχάνημα.';

  @override
  String get triggerEventTicketAssigned => 'Ανατέθηκε εισιτήριο';

  @override
  String get triggerEventTicketCreated => 'Δημιουργήθηκε εισιτήριο';

  @override
  String get triggerEventTicketStatusChanged => 'Άλλαξε η κατάσταση εισιτηρίου';

  @override
  String get triggerEventMeetingRecordingStopped =>
      'Η εγγραφή συνάντησης σταμάτησε';

  @override
  String get triggerEventSkillUpdated => 'Η δεξιότητα ενημερώθηκε';

  @override
  String get triggerEventSpaceDeleted => 'Ο χώρος διαγράφηκε';

  @override
  String get triggerEventSpaceArchived => 'Ο χώρος αρχειοθετήθηκε';

  @override
  String get triggerEventSpaceProvisioningChanged =>
      'Άλλαξε η προετοιμασία χώρου';

  @override
  String get triggerEventPrHeadChanged => 'Άλλαξε το head του PR';

  @override
  String get triggerEventEnvironmentStatusChanged =>
      'Άλλαξε η κατάσταση περιβάλλοντος';

  @override
  String get triggerEventEnvironmentReady => 'Το περιβάλλον είναι έτοιμο';

  @override
  String get triggerEventEnvironmentDestroyed => 'Το περιβάλλον καταργήθηκε';

  @override
  String get triggerEventEnvironmentProcessExited =>
      'Η διεργασία περιβάλλοντος τερματίστηκε';

  @override
  String get triggerExternalPrHelp =>
      'Ένα pull request που ανοίχτηκε στον κεντρικό υπολογιστή κώδικα, όχι από το Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'Ένα pull request που ανοίχτηκε από το Control Center ή από έναν πράκτορα.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Συγχωνεύτηκε, έκλεισε, άνοιξε, ξανάνοιξε ή εγκρίθηκε. Φιλτράρετε κατά κατάσταση στον επιθεωρητή.';

  @override
  String get triggerPrMergedHelp =>
      'Μόνο όταν το pull request συγχωνεύεται, όχι όταν κλείνει ή ξανανοίγει.';

  @override
  String get triggerRepoAddedHelp =>
      'Ένα αποθετήριο συνδέεται με αυτόν τον χώρο εργασίας.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'Ένα αρχείο σε συνδεδεμένο αποθετήριο αλλάζει στο δίσκο.';

  @override
  String get triggerMessageReceivedHelp =>
      'Ένα νέο μήνυμα φτάνει σε έναν χώρο.';

  @override
  String get triggerTicketCreatedHelp =>
      'Δημιουργείται ένα εισιτήριο σε αυτόν τον χώρο εργασίας.';

  @override
  String get triggerTicketStatusChangedHelp =>
      'Ένα εισιτήριο μετακινείται μεταξύ καταστάσεων.';

  @override
  String get triggerTicketCompletedHelp =>
      'Ένα εισιτήριο ολοκληρώνεται με επιτυχία.';

  @override
  String get triggerTicketFailedHelp =>
      'Μια εκτέλεση πράκτορα απέτυχε και το εισιτήριο σημειώνεται ως αποτυχημένο.';

  @override
  String get triggerTicketCancelledHelp =>
      'Ένα εισιτήριο ακυρώνεται και δεν συνεχίζεται.';

  @override
  String get triggerBudgetCrossedHelp =>
      'Υπερβαίνεται ένα όριο δαπανών χώρου εργασίας.';

  @override
  String get triggerTicketAssignedHelp =>
      'Ένα εισιτήριο ανατίθεται σε άτομο, πράκτορα ή ομάδα.';

  @override
  String get triggerMeetingRecordingStoppedHelp =>
      'Η εγγραφή μιας σύσκεψης τελειώνει.';

  @override
  String get triggerSkillUpdatedHelp =>
      'Μια δεξιότητα εγκαθίσταται ή ενημερώνεται.';

  @override
  String get triggerSpaceDeletedHelp => 'Ένας χώρος συνομιλίας διαγράφεται.';

  @override
  String get triggerSpaceArchivedHelp =>
      'Ένας χώρος συνομιλίας αρχειοθετείται.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'Η προετοιμασία των worktree ενός χώρου ξεκινά, ολοκληρώνεται ή αποτυγχάνει.';

  @override
  String get triggerPrHeadChangedHelp =>
      'Νέα commit προωθούνται σε ανοιχτό pull request.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'Ένα περιβάλλον χώρου περνά σε νέα κατάσταση.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'Ένα περιβάλλον χώρου ξεκίνησε και μπορεί να χρησιμοποιηθεί.';

  @override
  String get triggerEnvironmentDestroyedHelp =>
      'Ένα περιβάλλον χώρου καταργείται.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'Μια διεργασία που εκτελεί ένα περιβάλλον τερματίζεται.';

  @override
  String get navTickets => 'Εισιτήρια';

  @override
  String get ticketsTitle => 'Εισιτήρια';

  @override
  String get newTicket => 'Νέο εισιτήριο';

  @override
  String get noTicketsYet => 'Δεν υπάρχουν ακόμη εισιτήρια';

  @override
  String get addCollaborator => 'Προσθήκη συνεργάτη';

  @override
  String get noCollaborators => 'Δεν υπάρχουν ακόμη συνεργάτες';

  @override
  String get linkedPullRequests => 'Συνδεδεμένα pull requests';

  @override
  String get noLinkedPullRequests =>
      'Δεν υπάρχουν ακόμη συνδεδεμένα pull requests';

  @override
  String get stopAgent => 'Διακοπή πράκτορα';

  @override
  String get ticketProperties => 'Ιδιότητες';

  @override
  String get ticketTabIssue => 'Issue';

  @override
  String get ticketSelectPrompt =>
      'Επιλέξτε εισιτήριο για να δείτε τις λεπτομέρειές του';

  @override
  String get unassigned => 'Χωρίς ανάθεση';

  @override
  String get ticketStatusBacklog => 'Ανεκτέλεστα';

  @override
  String get ticketStatusOpen => 'Προς εκτέλεση';

  @override
  String get ticketStatusInProgress => 'Σε εξέλιξη';

  @override
  String get ticketStatusInReview => 'Σε ανασκόπηση';

  @override
  String get ticketStatusDone => 'Ολοκληρώθηκε';

  @override
  String get ticketStatusBlocked => 'Αποκλεισμένο';

  @override
  String get ticketStatusFailed => 'Απέτυχε';

  @override
  String get ticketStatusCancelled => 'Ακυρώθηκε';

  @override
  String get notificationTicketAssigned => 'Ανατέθηκε εισιτήριο';

  @override
  String get notificationTicketStatusChanged => 'Άλλαξε η κατάσταση εισιτηρίου';

  @override
  String get priority => 'Προτεραιότητα';

  @override
  String get status => 'Κατάσταση';

  @override
  String get assignee => 'Ανατεθειμένος';

  @override
  String get labels => 'Ετικέτες';

  @override
  String get noLabelsYet => 'Δεν υπάρχουν ακόμη ετικέτες';

  @override
  String get clearLabels => 'Καθαρισμός ετικετών';

  @override
  String get pipelineStepAgentActivity => 'Δραστηριότητα πράκτορα';

  @override
  String get runStatusCompleted => 'Ολοκληρώθηκε';

  @override
  String get runStatusQueued => 'Σε ουρά';

  @override
  String get ticketDescription => 'Περιγραφή';

  @override
  String get ticketPriorityNone => 'Καμία';

  @override
  String get ticketPriorityUrgent => 'Επείγον';

  @override
  String get ticketPriorityHigh => 'Υψηλή';

  @override
  String get ticketPriorityMedium => 'Μεσαία';

  @override
  String get ticketPriorityLow => 'Χαμηλή';

  @override
  String get ticketViewList => 'Λίστα';

  @override
  String get ticketViewBoard => 'Πίνακας';

  @override
  String get ticketTitlePlaceholder => 'Τίτλος ζητήματος';

  @override
  String get ticketDescriptionPlaceholder => 'Προσθήκη περιγραφής…';

  @override
  String get createMore => 'Δημιουργία περισσότερων';

  @override
  String selectedCount(int count) {
    return '$count επιλεγμένα';
  }

  @override
  String get clearSelection => 'Καθαρισμός επιλογής';

  @override
  String get bulkDeleteTitle => 'Διαγραφή εισιτηρίων';

  @override
  String bulkDeleteMessage(int count) {
    return 'Διαγραφή $count επιλεγμένων εισιτηρίων; Αυτή η ενέργεια δεν αναιρείται.';
  }

  @override
  String get assignTo => 'Ανάθεση σε…';

  @override
  String get notificationsTitle => 'Ειδοποιήσεις';

  @override
  String get notificationsTooltip => 'Ειδοποιήσεις';

  @override
  String get notificationsEmpty => 'Είστε ενήμεροι';

  @override
  String notificationsUnreadCount(int count) {
    return '$count μη αναγνωσμένα';
  }

  @override
  String get notificationsMarkRead => 'Σήμανση ως αναγνωσμένο';

  @override
  String get notificationsMarkUnread => 'Σήμανση ως μη αναγνωσμένο';

  @override
  String get notificationsEntryActions => 'Ενέργειες ειδοποίησης';

  @override
  String get markAllRead => 'Σήμανση όλων ως αναγνωσμένων';

  @override
  String get noWorkspace => 'Χωρίς χώρο εργασίας';

  @override
  String get selectWorkspace => 'Επιλέξτε χώρο εργασίας';

  @override
  String get navMemory => 'Μνήμη';

  @override
  String get memoryTabFacts => 'Γεγονότα';

  @override
  String get memoryTabPolicies => 'Πολιτικές';

  @override
  String get memoryGraphShowFacts => 'Εμφάνιση γεγονότων';

  @override
  String get memoryGraphHideFacts => 'Απόκρυψη γεγονότων';

  @override
  String get memoryGraphExpandAll => 'Ανάπτυξη όλων των γεγονότων';

  @override
  String get memoryGraphCollapseAll => 'Σύμπτυξη όλων των γεγονότων';

  @override
  String get memoryTabGraph => 'Γράφος γνώσης';

  @override
  String get memoryNoWorkspace =>
      'Επιλέξτε χώρο εργασίας για να δείτε τη μνήμη του.';

  @override
  String get searchArticles => 'Αναζήτηση άρθρων';

  @override
  String get filterAll => 'Όλα';

  @override
  String get filterUnread => 'Μη αναγνωσμένα';

  @override
  String get filterSaved => 'Αποθηκευμένα';

  @override
  String get saveArticle => 'Αποθήκευση άρθρου';

  @override
  String get removeFromSaved => 'Αφαίρεση από τα αποθηκευμένα';

  @override
  String get filterBySource => 'Φιλτράρισμα κατά πηγή';

  @override
  String get viewAsList => 'Προβολή λίστας';

  @override
  String get viewAsGrid => 'Προβολή πλέγματος';

  @override
  String get noMatchingArticles => 'Κανένα αντίστοιχο άρθρο';

  @override
  String get noMatchingArticlesBody =>
      'Δοκιμάστε διαφορετική αναζήτηση ή φίλτρο πηγής.';

  @override
  String get allCaughtUp => 'Είστε ενήμεροι';

  @override
  String get allCaughtUpBody =>
      'Δεν υπάρχουν μη αναγνωσμένα άρθρα — ελέγξτε αργότερα.';

  @override
  String get openArticlesInAppDescription =>
      'Άνοιγμα συνδέσμων στον ενσωματωμένο αναγνώστη αντί για το προεπιλεγμένο πρόγραμμα περιήγησης.';

  @override
  String get blockAdsTrackersDescription =>
      'Αφαίρεση διαφημίσεων, ιχνηλατών και banner cookies από άρθρα που ανοίγετε στον αναγνώστη.';

  @override
  String get agentQuestionHeader => 'Ερώτηση για εσάς';

  @override
  String get agentQuestionAnsweredLabel => 'Απαντήθηκε';

  @override
  String get agentQuestionFreeformHint => 'Πληκτρολογήστε την απάντησή σας…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Ερώτηση $index από $count';
  }

  @override
  String get agentQuestionSkip => 'Παράλειψη';

  @override
  String get agentQuestionSkippedLabel => 'Παραλείφθηκε';

  @override
  String get agentQuestionTimedOutLabel => 'Έληξε ο χρόνος';

  @override
  String get agentQuestionTimeLeft => 'Χρόνος που απομένει για απάντηση';

  @override
  String get agentQuestionFreeformOptionHint => 'Περιγράψτε με δικά σας λόγια…';

  @override
  String get reviewRequested => 'Ζητήθηκε ανασκόπηση';

  @override
  String get noRepositoriesConfigured => 'Δεν έχουν ρυθμιστεί αποθετήρια';

  @override
  String openedAgo(String age) {
    return 'Άνοιξε $age';
  }

  @override
  String prTimelineOpened(String author) {
    return 'Ο/Η $author άνοιξε αυτό το pull request';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return 'Ο/Η $author άνοιξε αυτό το pull request με $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return 'Ο/Η $actor ζήτησε ανασκόπηση από $reviewers';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return 'Ο/Η $actor αφαίρεσε το αίτημα ανασκόπησης για $reviewers';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return 'Ο/Η $actor ζήτησε ανασκόπηση από $requested και αφαίρεσε το αίτημα ανασκόπησης για $removed';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'τις ετικέτες',
      one: 'την ετικέτα',
    );
    return 'Ο/Η $actor πρόσθεσε $_temp0 $labels';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'τις ετικέτες',
      one: 'την ετικέτα',
    );
    return 'Ο/Η $actor αφαίρεσε $_temp0 $labels';
  }

  @override
  String prTimelineAddedAndRemovedLabels(
    String actor,
    String added,
    int addedCount,
    String removed,
    int removedCount,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      addedCount,
      locale: localeName,
      other: 'τις ετικέτες',
      one: 'την ετικέτα',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'τις ετικέτες',
      one: 'την ετικέτα',
    );
    return 'Ο/Η $actor πρόσθεσε $_temp0 $added και αφαίρεσε $_temp1 $removed';
  }

  @override
  String prTimelineCommitted(String author) {
    return 'Ο/Η $author έκανε commit';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return 'Ο/Η $author έκανε push $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return 'Ο/Η $author ενέκρινε αυτές τις αλλαγές';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return 'Ο/Η $author ζήτησε αλλαγές';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σχόλια',
      one: '1 σχόλιο',
    );
    return 'Ο/Η $author ενέκρινε αυτές τις αλλαγές και άφησε $_temp0';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σχόλια',
      one: '1 σχόλιο',
    );
    return 'Ο/Η $author ζήτησε αλλαγές και άφησε $_temp0';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σχόλια',
      one: '1 σχόλιο',
    );
    return 'Ο/Η $author ανασκόπησε και άφησε $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return 'Ο/Η $author ανασκόπησε';
  }

  @override
  String get prTimelineSomeone => 'Κάποιος';

  @override
  String get prHiddenCommentAbuse =>
      'Αυτό το σχόλιο επισημάνθηκε ως κατάχρηση.';

  @override
  String get prHiddenCommentOffTopic =>
      'Αυτό το σχόλιο επισημάνθηκε ως άσχετο με το θέμα.';

  @override
  String get prHiddenCommentOutdated =>
      'Αυτό το σχόλιο επισημάνθηκε ως παρωχημένο.';

  @override
  String get prHiddenCommentResolved =>
      'Αυτό το σχόλιο επισημάνθηκε ως επιλυμένο.';

  @override
  String get prHiddenCommentDuplicate =>
      'Αυτό το σχόλιο επισημάνθηκε ως διπλότυπο.';

  @override
  String get prHiddenCommentSpam => 'Αυτό το σχόλιο επισημάνθηκε ως spam.';

  @override
  String get prHiddenCommentLowQuality =>
      'Αυτό το σχόλιο επισημάνθηκε ως χαμηλής ποιότητας.';

  @override
  String get prHiddenCommentOther => 'Αυτό το σχόλιο επισημάνθηκε ως κρυφό.';

  @override
  String get prHiddenCommentShow => 'Εμφάνιση σχολίου';

  @override
  String get prHiddenCommentHide => 'Απόκρυψη σχολίου';

  @override
  String updatedAgo(String age) {
    return 'Ενημερώθηκε $age';
  }

  @override
  String get checksPassing => 'Οι έλεγχοι περνούν';

  @override
  String get checksRunning => 'Οι έλεγχοι εκτελούνται';

  @override
  String get needsYourReview => 'Χρειάζεται την ανασκόπησή σας';

  @override
  String get checks => 'Έλεγχοι';

  @override
  String get noReviewersAssigned => 'Δεν έχουν ανατεθεί κριτές';

  @override
  String get noAssignees => 'Χωρίς ανατεθειμένους';

  @override
  String get loadingEllipsis => 'Φόρτωση…';

  @override
  String get loadingChecks => 'Φόρτωση ελέγχων…';

  @override
  String get noChecksYet => 'Δεν έχουν εκτελεστεί ακόμη έλεγχοι';

  @override
  String get noChangesToReview => 'Δεν υπάρχουν αλλαγές για έλεγχο';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count απέτυχαν',
      one: '1 απέτυχε',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σε εκτέλεση',
      one: '1 σε εκτέλεση',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count παραλείφθηκαν',
      one: '1 παραλείφθηκε',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ακυρώθηκαν',
      one: '1 ακυρώθηκε',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ουδέτερα',
      one: '1 ουδέτερο',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count πέρασαν',
      one: '1 πέρασε',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Άνοιγμα όλων των ελέγχων';

  @override
  String get prChecksFixWithAgent => 'Διόρθωση όλων με πράκτορα';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ακόμη αποτυχημένοι έλεγχοι',
      one: '1 ακόμη αποτυχημένος έλεγχος',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Έληξε ο χρόνος';

  @override
  String get prCheckConclusionActionRequired => 'Απαιτείται ενέργεια';

  @override
  String get prCheckRerun => 'Επανεκτέλεση';

  @override
  String prCheckRerunNamed(String name) {
    return 'Επανεκτέλεση $name';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'Δεν ήταν δυνατή η επανεκτέλεση του $name';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'Αυτός ο έλεγχος δεν μπορεί να επανεκτελεστεί από εδώ. Μόνο μια αποτυχημένη ή ακυρωμένη εργασία GitHub Actions του τελευταίου commit μπορεί.';

  @override
  String get prCheckRerunForbidden =>
      'Το GitHub δεν επέτρεψε την επανεκτέλεση. Χρειάζεστε πρόσβαση εγγραφής στο αποθετήριο, και η GitHub App χρειάζεται πρόσβαση ανάγνωσης και εγγραφής στα Actions.';

  @override
  String get showMore => 'Εμφάνιση περισσότερων';

  @override
  String get showLess => 'Εμφάνιση λιγότερων';

  @override
  String get backToPullRequests => 'Πίσω στα pull requests';

  @override
  String get pullRequestNotFound => 'Το pull request δεν βρέθηκε';

  @override
  String get pullRequestNotFoundBody =>
      'Μπορεί να συγχωνεύθηκε, να έκλεισε ή να μετακινήθηκε.';

  @override
  String get couldntLoadPullRequest =>
      'Δεν ήταν δυνατή η φόρτωση αυτού του pull request';

  @override
  String get showDetails => 'Εμφάνιση λεπτομερειών';

  @override
  String get noDescriptionProvided => 'Δεν δόθηκε περιγραφή.';

  @override
  String get factsHint =>
      'Τα γεγονότα θα εμφανιστούν εδώ καθώς μαθαίνουν οι πράκτορές σας.';

  @override
  String get noFactsMatch =>
      'Κανένα γεγονός δεν ταιριάζει με την αναζήτησή σας';

  @override
  String get memoryLoadError => 'Δεν ήταν δυνατή η φόρτωση της μνήμης';

  @override
  String get sortRecent => 'Πρόσφατα';

  @override
  String get sortConfidence => 'Εμπιστοσύνη';

  @override
  String get confidenceTooltip =>
      'Πόσο σίγουροι είναι οι πράκτορες ότι αυτό το γεγονός είναι αληθές, από 0 έως 100%.';

  @override
  String get supersededTooltip => 'Ένα νεότερο γεγονός αντικατέστησε αυτό.';

  @override
  String get domain => 'Τομέας';

  @override
  String get fitToView => 'Προσαρμογή στην προβολή';

  @override
  String get project => 'Έργο';

  @override
  String get newProject => 'Νέο έργο';

  @override
  String get editProject => 'Επεξεργασία έργου';

  @override
  String get deleteProject => 'Διαγραφή έργου';

  @override
  String get noProject => 'Χωρίς έργο';

  @override
  String get allTickets => 'Όλα τα εισιτήρια';

  @override
  String get projectNamePlaceholder => 'Όνομα έργου';

  @override
  String get projectDescriptionPlaceholder => 'Περιγραφή (προαιρετικά)';

  @override
  String get projectColorLabel => 'Χρώμα';

  @override
  String get noProjectsYet => 'Δεν υπάρχουν ακόμη έργα';

  @override
  String get projectTicketsEmpty =>
      'Δεν υπάρχουν ακόμη εισιτήρια σε αυτό το έργο';

  @override
  String get createProject => 'Δημιουργία έργου';

  @override
  String projectProgress(int done, int total) {
    return '$done από $total ολοκληρώθηκαν';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'Διαγραφή του «$name»; Τα εισιτήριά του διατηρούνται και αφαιρούνται από το έργο.';
  }

  @override
  String get projectStatusActive => 'Ενεργό';

  @override
  String get projectStatusCompleted => 'Ολοκληρωμένο';

  @override
  String get projectStatusArchived => 'Αρχειοθετημένο';

  @override
  String get markProjectCompleted => 'Σήμανση ως ολοκληρωμένο';

  @override
  String get markProjectActive => 'Σήμανση ως ενεργό';

  @override
  String get archiveProject => 'Αρχειοθέτηση';

  @override
  String get restoreProject => 'Επαναφορά';

  @override
  String get relations => 'Σχέσεις';

  @override
  String get relateTo => 'Συσχέτιση με';

  @override
  String get relationSubIssueOf => 'Υποζήτημα του…';

  @override
  String get relationParentOf => 'Γονικό του…';

  @override
  String get relationBlockedBy => 'Αποκλείεται από…';

  @override
  String get relationBlocking => 'Αποκλείει…';

  @override
  String get relationRelatedTo => 'Σχετίζεται με…';

  @override
  String get relationDuplicateOf => 'Διπλότυπο του…';

  @override
  String get relationGroupParent => 'Γονικό';

  @override
  String get relationGroupSubIssues => 'Υποζητήματα';

  @override
  String get relationGroupBlockedBy => 'Αποκλείεται από';

  @override
  String get relationGroupBlocking => 'Αποκλείει';

  @override
  String get relationGroupRelated => 'Σχετικά';

  @override
  String get relationGroupDuplicateOf => 'Διπλότυπο του';

  @override
  String get relationGroupDuplicatedBy => 'Διπλότυπα από';

  @override
  String get copyId => 'Αντιγραφή ID';

  @override
  String get ticketIdCopied => 'Αντιγράφηκε το ID εισιτηρίου';

  @override
  String get searchTicketsHint => 'Αναζήτηση εισιτηρίων…';

  @override
  String get noMatchingTickets => 'Κανένα εισιτήριο δεν ταιριάζει';

  @override
  String get clearAll => 'Καθαρισμός όλων';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PR',
      one: '1 PR',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos αποθετήρια',
      one: '1 αποθετήριο',
    );
    return '$_temp0 σε αναμονή της ανασκόπησής σας σε $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Μετονομάστε έναν χώρο εργασίας και αλλάξτε το σήμα του — επιλέξτε έναν αριστερά για επεξεργασία.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos αποθετήρια',
      one: '1 αποθετήριο',
      zero: 'Κανένα αποθετήριο',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members μέλη',
      one: '1 μέλος',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Μέλη';

  @override
  String get identity => 'Ταυτότητα';

  @override
  String get uploadImage => 'Μεταφόρτωση εικόνας';

  @override
  String get failedToSaveLogo =>
      'Αποτυχία αποθήκευσης της εικόνας λογότυπου. Βεβαιωθείτε ότι η εφαρμογή μπορεί να διαβάσει το επιλεγμένο αρχείο.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG ή GIF έως 2 MB. Διαφορετικά χρησιμοποιείται το αρχικό του χώρου εργασίας.';

  @override
  String get workspaceNameFieldHelp =>
      'Εμφανίζεται στον εναλλάκτη, στο ψωμί και σε κάθε οθόνη.';

  @override
  String get dangerZone => 'Ζώνη κινδύνου';

  @override
  String get deleteThisWorkspace => 'Διαγραφή αυτού του χώρου εργασίας';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Αφαιρεί οριστικά το $name, τις συνδέσεις αποθετηρίων, τους πράκτορες και τη μνήμη. Αυτή η ενέργεια δεν αναιρείται.';
  }

  @override
  String get discard => 'Απόρριψη';

  @override
  String discardChangesQuestion(String name) {
    return 'Απόρριψη μη αποθηκευμένων αλλαγών στο $name;';
  }

  @override
  String get workspaceUpdated => 'Ο χώρος εργασίας ενημερώθηκε';

  @override
  String get editTitle => 'Επεξεργασία τίτλου';

  @override
  String get editDescription => 'Επεξεργασία περιγραφής';

  @override
  String get addDescription => 'Προσθήκη περιγραφής';

  @override
  String get prTitlePlaceholder => 'Τίτλος';

  @override
  String get prBodyPlaceholder => 'Αφήστε μια περιγραφή';

  @override
  String get write => 'Σύνταξη';

  @override
  String get overview => 'Επισκόπηση';

  @override
  String get noFilesChanged => 'Κανένα αλλαγμένο αρχείο';

  @override
  String get diff => 'Diff';

  @override
  String get preview => 'Προεπισκόπηση';

  @override
  String get imageDiffModeTwoUp => 'Δίπλα';

  @override
  String get imageDiffModeSwipe => 'Σύρετε';

  @override
  String get imageDiffModeDifference => 'Διαφορά';

  @override
  String imageDiffChangedPercent(String percent) {
    return 'Άλλαξε $percent%';
  }

  @override
  String get imageDiffPictures => 'Εικόνες';

  @override
  String get imageDiffSource => 'Πηγή';

  @override
  String get imageDiffDeleted => 'Διαγράφηκε';

  @override
  String get imageDiffAdded => 'Προστέθηκε';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'Π: ${width}px | Υ: ${height}px';
  }

  @override
  String get outdated => 'Παρωχημένο';

  @override
  String get outdatedComments => 'Παρωχημένα σχόλια';

  @override
  String outdatedCountLabel(int count) {
    return '$count παρωχημένα';
  }

  @override
  String get prTemplateLabel => 'Πρότυπο';

  @override
  String get prTemplateDefault => 'Προεπιλογή';

  @override
  String get addReviewers => 'Προσθήκη κριτών';

  @override
  String get reRequestReview => 'Εκ νέου αίτημα ελέγχου';

  @override
  String reRequestReviewFor(String label) {
    return 'Εκ νέου αίτημα ελέγχου από $label';
  }

  @override
  String get addAssignees => 'Προσθήκη ανατεθειμένων';

  @override
  String get addLabels => 'Προσθήκη ετικετών';

  @override
  String get searchLabels => 'Αναζήτηση ετικετών…';

  @override
  String get noMatchingLabels => 'Δεν υπάρχουν αντίστοιχες ετικέτες';

  @override
  String removeLabel(String label) {
    return 'Αφαίρεση $label';
  }

  @override
  String get searchUsers => 'Αναζήτηση ατόμων…';

  @override
  String get searchReviewers => 'Αναζήτηση ατόμων και ομάδων…';

  @override
  String get usersSectionLabel => 'Άτομα';

  @override
  String get userStatusBusy => 'Απασχολημένος';

  @override
  String get teamsSectionLabel => 'Ομάδες';

  @override
  String get suggestedReviewers => 'Προτεινόμενοι κριτές';

  @override
  String get noMatchingUsers => 'Κανένα αντίστοιχο άτομο';

  @override
  String get noMatchingReviewers => 'Κανένα αποτέλεσμα';

  @override
  String get requiredByCodeOwners => 'Απαιτείται από code owners';

  @override
  String get reviewRequestedWhenReady =>
      'Ζητείται ανασκόπηση μόλις σημειωθεί ως έτοιμο';

  @override
  String get codeOwnerOfFile => 'Είσαι code owner αυτού του αρχείου';

  @override
  String get prFilterOwnedFilesOnly => 'Μόνο αρχεία όπου είμαι code owner';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'μέσω ⁨$login⁩';
  }

  @override
  String get team => 'Ομάδα';

  @override
  String get markdownBold => 'Έντονα';

  @override
  String get markdownItalic => 'Πλάγια';

  @override
  String get markdownHeading => 'Επικεφαλίδα';

  @override
  String get markdownBulletList => 'Λίστα με κουκκίδες';

  @override
  String get markdownChecklist => 'Λίστα ελέγχου';

  @override
  String get markdownCode => 'Κώδικας';

  @override
  String get markdownLink => 'Σύνδεσμος';

  @override
  String get markdownQuote => 'Παράθεση';

  @override
  String get markdownTabIndentHint =>
      'Το Tab εισάγει εσοχή εδώ. Πατήστε Esc και μετά Tab για μετάβαση στο επόμενο στοιχείο ελέγχου.';

  @override
  String get messageAuthorYou => 'Εσείς';

  @override
  String systemMessageLabel(String content) {
    return 'Σύστημα: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'Επανάληψη μεταφόρτωσης του $name';
  }

  @override
  String selectItemNamed(String name) {
    return 'Επιλογή $name';
  }

  @override
  String get linkPullRequest => 'Σύνδεση pull request';

  @override
  String get addRelation => 'Προσθήκη σχέσης';

  @override
  String get playbackPosition => 'Θέση αναπαραγωγής';

  @override
  String get prNewChangesRefreshDiff => 'Νέες αλλαγές — Ανανέωση diff';

  @override
  String get notificationsDeliverySchedule => 'Πρόγραμμα παράδοσης';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'Πώς ομαδοποιούνται και παραδίδονται οι μη επείγουσες ειδοποιήσεις.';

  @override
  String get notificationsDeliveryRealtime => 'Σε πραγματικό χρόνο';

  @override
  String get notificationsDeliveryEvery2Hours => 'Κάθε 2 ώρες';

  @override
  String get notificationsDeliveryDailyDigest => 'Ημερήσια σύνοψη';

  @override
  String get notificationsQuietHours => 'Ώρες σιγής';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'Οι μη επείγουσες ειδοποιήσεις αναστέλλονται $start–$end.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'Οι μη επείγουσες ειδοποιήσεις παραδίδονται ανά πάσα στιγμή.';

  @override
  String get toolCalls => 'Κλήσεις εργαλείων';

  @override
  String get markdownSupported => 'Υποστηρίζεται Markdown';

  @override
  String get markdownAttachImages => 'Κάντε κλικ για προσθήκη εικόνων';

  @override
  String failedToUpdateTitle(String error) {
    return 'Δεν ήταν δυνατή η ενημέρωση του τίτλου: ⁨$error⁩';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Δεν ήταν δυνατή η ενημέρωση της περιγραφής: ⁨$error⁩';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'Δεν ήταν δυνατή η ενημέρωση των κριτών: ⁨$error⁩';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Δεν ήταν δυνατή η ενημέρωση των ανατεθειμένων: ⁨$error⁩';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'Δεν ήταν δυνατή η ενημέρωση των ετικετών: $error';
  }

  @override
  String get discardChangesConfirm => 'Απόρριψη των αλλαγών σας;';

  @override
  String get newPr => 'Νέο PR';

  @override
  String get openPullRequest => 'Άνοιγμα pull request';

  @override
  String get composePrSubtitle =>
      'Από κλάδο που έχετε κάνει push — χωρίς πράκτορες ή εισιτήρια';

  @override
  String get createAsDraft => 'Δημιουργία ως πρόχειρο';

  @override
  String get composePrPickBranches =>
      'Επιλέξτε βασικό και compare κλάδο για προεπισκόπηση των αλλαγών.';

  @override
  String get composePrNothingToCompare =>
      'Δεν υπάρχουν αλλαγές μεταξύ αυτών των κλάδων.';

  @override
  String get repository => 'Αποθετήριο';

  @override
  String get baseBranchLabel => 'Βάση';

  @override
  String get compareBranchLabel => 'Σύγκριση';

  @override
  String get selectBranch => 'Επιλέξτε κλάδο';

  @override
  String get navMeetings => 'Συσκέψεις';

  @override
  String get meetingsNoWorkspace =>
      'Επιλέξτε χώρο εργασίας για να δείτε συσκέψεις.';

  @override
  String get meetingsEmpty => 'Δεν υπάρχουν ακόμη συσκέψεις';

  @override
  String get meetingsEmptyHint =>
      'Εγγράψτε την πρώτη σας σύσκεψη — ο ήχος μένει σε αυτή τη συσκευή και ο πράκτορας τον μετατρέπει σε σημειώσεις, αποφάσεις και στοιχεία ενέργειας.';

  @override
  String get meetingNotesHint =>
      'Γράψτε γρήγορες σημειώσεις — ο πράκτορας τις επεκτείνει μετά τη σύσκεψη.';

  @override
  String get meetingSpeakerMe => 'Εσείς';

  @override
  String get meetingStatusRecording => 'Εγγραφή';

  @override
  String get meetingStatusPaused => 'Σε παύση';

  @override
  String get meetingStatusProcessing => 'Επεξεργασία';

  @override
  String get meetingStatusDone => 'Ολοκληρώθηκε';

  @override
  String get meetingStatusFailed => 'Απέτυχε';

  @override
  String get meetingsSubtitle =>
      'Καταγραφή και μεταγραφή σε αυτή τη συσκευή, στη συνέχεια σύνοψη από πράκτορα.';

  @override
  String get meetingsRecordMeeting => 'Εγγραφή σύσκεψης';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σε επεξεργασία τώρα',
      one: '1 σε επεξεργασία τώρα',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'Άνοιγμα εγγραφής';

  @override
  String get meetingTemplateShort => 'Πρότυπο';

  @override
  String get meetingsFilterAll => 'Όλες';

  @override
  String get meetingsFilterDone => 'Ολοκληρωμένες';

  @override
  String get meetingsFilterProcessing => 'Σε επεξεργασία';

  @override
  String get meetingsSearchHint => 'Φιλτράρισμα κατά τίτλο, άτομο, εφαρμογή…';

  @override
  String get meetingsBucketToday => 'Σήμερα';

  @override
  String get meetingsBucketYesterday => 'Χθες';

  @override
  String get meetingsBucketEarlierThisWeek => 'Νωρίτερα αυτή την εβδομάδα';

  @override
  String get meetingsBucketLastWeek => 'Την περασμένη εβδομάδα';

  @override
  String get meetingsBucketOlder => 'Παλαιότερα';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αποφάσεις',
      one: '1 απόφαση',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total στοιχεία ενέργειας';
  }

  @override
  String get meetingsTranscribing => 'μεταγραφή και σύνοψη…';

  @override
  String get meetingsOpenAction => 'Άνοιγμα';

  @override
  String get meetingsStopProcessing => 'Διακοπή';

  @override
  String get meetingsStillTranscribing =>
      'Ακόμη σε μεταγραφή — η σύνοψη εμφανίζεται όταν τελειώσει.';

  @override
  String get meetingsNoMatch => 'Καμία σύσκεψη δεν ταιριάζει';

  @override
  String get meetingsNoMatchHint =>
      'Δοκιμάστε διαφορετικό φίλτρο ή όρο αναζήτησης.';

  @override
  String get meetingBackAllMeetings => 'Όλες οι συσκέψεις';

  @override
  String get meetingReRunSummary => 'Επανεκτέλεση σύνοψης';

  @override
  String get meetingExport => 'Εξαγωγή';

  @override
  String get meetingAugmentingBanner =>
      'Εμπλουτισμός των σημειώσεών σας από το πρακτικό — εξαγωγή αποφάσεων και στοιχείων ενέργειας…';

  @override
  String get meetingTabNotes => 'Σημειώσεις';

  @override
  String get meetingTabTranscript => 'Πρακτικό';

  @override
  String get meetingTabActionItems => 'Στοιχεία ενέργειας';

  @override
  String get meetingTabDecisions => 'Αποφάσεις';

  @override
  String get meetingNotesEnhancedToggle => 'Βελτιωμένες';

  @override
  String get meetingNotesYoursToggle => 'Οι σημειώσεις σας';

  @override
  String get meetingEnhancedByAgent =>
      'Βελτιώθηκε από πράκτορα · από το πρακτικό';

  @override
  String get meetingEnhancedPending =>
      'Ο πράκτορας εργάζεται ακόμη σε αυτή τη σύνοψη.';

  @override
  String get meetingNotesEmpty => 'Δεν υπάρχουν ακόμη βελτιωμένες σημειώσεις.';

  @override
  String get meetingNotesSavedLocally => 'Αποθηκεύτηκε τοπικά';

  @override
  String get meetingNotesSaving => 'Αποθήκευση…';

  @override
  String get meetingViewFullTranscript => 'Προβολή πλήρους πρακτικού';

  @override
  String get meetingTranscriptSearchHint => 'Αναζήτηση στο πρακτικό…';

  @override
  String get meetingSpeakerEveryone => 'Όλοι';

  @override
  String get meetingSpeakerOthers => 'Άλλοι';

  @override
  String get meetingTranscriptEmpty => 'Δεν υπάρχει ακόμη πρακτικό.';

  @override
  String get meetingActionItemsEmpty => 'Δεν εξήχθησαν στοιχεία ενέργειας.';

  @override
  String get meetingActionItemFrom => 'από αυτή τη σύσκεψη';

  @override
  String get meetingCreateTicket => 'Δημιουργία εισιτηρίου';

  @override
  String meetingTicketCreated(String key) {
    return 'Το εισιτήριο $key δημιουργήθηκε και απεστάλη.';
  }

  @override
  String get meetingTicketFailed =>
      'Δεν ήταν δυνατή η δημιουργία του εισιτηρίου.';

  @override
  String get meetingDecisionsEmpty => 'Δεν καταγράφηκαν αποφάσεις.';

  @override
  String get meetingEditTitle => 'Επεξεργασία τίτλου';

  @override
  String get meetingTitleLabel => 'Τίτλος';

  @override
  String get meetingAddActionItem => 'Προσθήκη στοιχείου ενέργειας';

  @override
  String get meetingEditActionItem => 'Επεξεργασία στοιχείου ενέργειας';

  @override
  String get meetingDeleteActionItem => 'Διαγραφή στοιχείου ενέργειας';

  @override
  String get meetingActionItemContentLabel => 'Στοιχείο ενέργειας';

  @override
  String get meetingActionItemContentHint => 'Τι πρέπει να γίνει;';

  @override
  String get meetingActionItemOwnerLabel => 'Υπεύθυνος';

  @override
  String get meetingActionItemOwnerHint =>
      'Ποιος είναι υπεύθυνος; (προαιρετικά)';

  @override
  String get meetingAddDecision => 'Προσθήκη απόφασης';

  @override
  String get meetingEditDecision => 'Επεξεργασία απόφασης';

  @override
  String get meetingDeleteDecision => 'Διαγραφή απόφασης';

  @override
  String get meetingDecisionContentLabel => 'Απόφαση';

  @override
  String get meetingDecisionContentHint => 'Τι αποφασίστηκε;';

  @override
  String get meetingReRunStarted => 'Επανεκτέλεση του συνοψιστή στο πρακτικό…';

  @override
  String get meetingReRunNoTranscript =>
      'Δεν υπάρχει ακόμη πρακτικό για σύνοψη.';

  @override
  String get meetingNotesEmptyDescription =>
      'Δημιουργήστε τις από το πρακτικό ή γράψτε τις δικές σας.';

  @override
  String get meetingNotesGenerate => 'Δημιουργία σημειώσεων';

  @override
  String get meetingNotesWriteOwn => 'Γράψτε τις δικές σας';

  @override
  String get meetingNothingTranscribed => 'Δεν απομαγνητοφωνήθηκε τίποτα.';

  @override
  String get meetingNothingTranscribedDescription =>
      'Δεν υπάρχει πρακτικό για σύνοψη, αλλά μπορείτε να κρατάτε τις δικές σας σημειώσεις.';

  @override
  String get meetingOverviewSpeakers => 'Ομιλητές';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'Ο χρόνος ομιλίας ανά ομιλητή εμφανίζεται μόλις υπάρξει πρακτικό.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count ακόμη';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share του χρόνου ομιλίας, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone =>
      'Όλα τα στοιχεία ενέργειας ολοκληρώθηκαν.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'Προβολή όλων ($count)';
  }

  @override
  String get meetingExportCopied =>
      'Οι σημειώσεις αντιγράφηκαν στο πρόχειρο ως Markdown.';

  @override
  String get meetingExportSaved => 'Η σύσκεψη εξήχθη.';

  @override
  String meetingExportFailed(String error) {
    return 'Η εξαγωγή απέτυχε: ⁨$error⁩';
  }

  @override
  String get meetingExportNothing => 'Δεν υπάρχει ακόμη τίποτα για εξαγωγή.';

  @override
  String get meetingPlaybackPlay => 'Αναπαραγωγή';

  @override
  String get meetingPlaybackPause => 'Παύση';

  @override
  String get meetingPlaybackUnavailable =>
      'Η αναπαραγωγή ήχου δεν είναι διαθέσιμη σε αυτή τη συσκευή.';

  @override
  String get meetingDetectedTitle => 'Ανιχνεύθηκε σύσκεψη';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'Φαίνεται ότι συμβαίνει «$label». Να εγγραφεί;';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Φαίνεται ότι συμβαίνει σύσκεψη. Να εγγραφεί;';

  @override
  String get meetingDetectedDismiss => 'Απόρριψη';

  @override
  String get meetingAutoStopTitle =>
      'Αυτή η σύσκεψη φαίνεται να τελείωσε. Διακοπή εγγραφής;';

  @override
  String get meetingAutoStopStop => 'Διακοπή';

  @override
  String get meetingAutoStopKeep => 'Συνέχεια εγγραφής';

  @override
  String get meetingAutoDetect => 'Αυτόματη ανίχνευση συσκέψεων';

  @override
  String get meetingAutoDetectDescription =>
      'Παρακολούθηση ημερολογίου και εφαρμογών διάσκεψης και προσφορά εγγραφής όταν ξεκινά σύσκεψη.';

  @override
  String get meetingsRecordingCrumb => 'Εγγραφή…';

  @override
  String get meetingRecordTitleHint => 'Τίτλος σύσκεψης';

  @override
  String get meetingRecordTappingLabel => 'Λήψη:';

  @override
  String get meetingRecordMic => 'Μικρόφωνο';

  @override
  String get meetingRecordSystemAudio => 'Ήχος συστήματος';

  @override
  String get meetingRecordPause => 'Παύση';

  @override
  String get meetingRecordResume => 'Συνέχεια';

  @override
  String get meetingRecordStop => 'Διακοπή και σύνοψη';

  @override
  String get meetingRecordYourNotes => 'Οι σημειώσεις σας';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Πληκτρολογήστε καθώς ακούτε. Λίγα αποσπάσματα αρκούν — μετά τη διακοπή, ο πράκτορας τα επεκτείνει με βάση το πρακτικό.';

  @override
  String get meetingRecordLiveTranscript => 'Ζωντανό πρακτικό';

  @override
  String get meetingRecordDecoding => 'αποκωδικοποίηση στη συσκευή';

  @override
  String get meetingRecordListening =>
      'Ακρόαση… η ομιλία εμφανίζεται εδώ σε ένα-δύο δευτερόλεπτα, με ετικέτα Εσείς / Άλλοι.';

  @override
  String get meetingRecordPausedHint =>
      'Σε παύση — ο ήχος αγνοείται μέχρι να συνεχίσετε.';

  @override
  String get meetingRecordNotActive => 'Δεν υπάρχει ενεργή εγγραφή.';

  @override
  String get meetingHudRecording => 'εγγραφή';

  @override
  String get meetingHudPaused => 'σε παύση';

  @override
  String get meetingHudOpen => 'Άνοιγμα';

  @override
  String get meetingHudStop => 'Διακοπή';

  @override
  String get meetingToolbarPopOut => 'Απόσπαση';

  @override
  String get meetingToolbarHoldToStop => 'Κρατήστε για διακοπή εγγραφής';

  @override
  String get meetingToolbarSemanticLabel =>
      'Γραμμή εργαλείων εγγραφής σύσκεψης';

  @override
  String get orchestrate => 'Ενορχήστρωση';

  @override
  String get messageFailed => 'Η εκτέλεση απέτυχε';

  @override
  String get turnLimitReached =>
      'Σταμάτησε στο όριο σειρών — απαντήστε για συνέχεια';

  @override
  String get retried => 'Επαναλήφθηκε';

  @override
  String replyingTo(String name) {
    return 'απάντηση στον/στην $name';
  }

  @override
  String get transcriptThinking => 'Σκέψη…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'Σκέφτηκε για $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'Επεξεργασία…';

  @override
  String get transcriptStatusReadingFiles => 'Ανάγνωση αρχείων…';

  @override
  String get transcriptStatusSearching => 'Αναζήτηση στον κώδικα…';

  @override
  String get transcriptStatusRunningCommands => 'Εκτέλεση εντολών…';

  @override
  String get transcriptStatusResponding => 'Απάντηση…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'Εκτέλεση $tool…';
  }

  @override
  String get transcriptInput => 'Είσοδος';

  @override
  String get transcriptOutput => 'Έξοδος';

  @override
  String get transcriptErrorLabel => 'Σφάλμα';

  @override
  String get transcriptSandboxBlocked => 'Το sandbox απέκλεισε μια ενέργεια';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Εμφάνιση πλήρους εξόδου (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Εμφάνιση και των $count γραμμών';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'Εμφάνιση των πρώτων $count γραμμών';
  }

  @override
  String get transcriptGrepNoMatches => 'Κανένα αποτέλεσμα';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches αντιστοιχίες',
      one: '1 αντιστοιχία',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files αρχεία',
      one: '1 αρχείο',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'Άτομο $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'Μετονομασία ομιλητή';

  @override
  String get meetingRenameSpeakerTitle => 'Μετονομασία ομιλητή';

  @override
  String get meetingSpeakerNameLabel => 'Όνομα';

  @override
  String get meetingSpeakerSuggestFromCalendar =>
      'Από τους προσκεκλημένους αυτής της σύσκεψης';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Εφαρμογή σε όλα τα μπλοκ αυτού του ομιλητή';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'Όταν είναι απενεργοποιημένο, μετονομάζεται μόνο η επιλεγμένη γραμμή.';

  @override
  String get meetingLinkEvent => 'Σύνδεση με γεγονός';

  @override
  String get meetingChangeEvent => 'Αλλαγή γεγονότος';

  @override
  String get meetingLinkEventTitle => 'Σύνδεση με γεγονός ημερολογίου';

  @override
  String get meetingLinkEventSearchHint => 'Αναζήτηση γεγονότων';

  @override
  String get meetingLinkEventEmpty =>
      'Δεν υπάρχουν κοντινά γεγονότα ημερολογίου';

  @override
  String get meetingUnlinkEvent => 'Αφαίρεση συνδέσμου';

  @override
  String get calendarLinkExistingMeeting => 'Σύνδεση με υπάρχουσα σύσκεψη';

  @override
  String get calendarLinkMeetingTitle => 'Σύνδεση σύσκεψης';

  @override
  String get calendarLinkMeetingSearchHint => 'Αναζήτηση συσκέψεων';

  @override
  String get calendarLinkMeetingEmpty => 'Δεν υπάρχουν συσκέψεις για σύνδεση';

  @override
  String get meetingRenameSpeakerFailed =>
      'Δεν ήταν δυνατή η μετονομασία του ομιλητή';

  @override
  String get calendarLinkUpdateFailed =>
      'Δεν ήταν δυνατή η ενημέρωση του συνδέσμου ημερολογίου';

  @override
  String get rename => 'Μετονομασία';

  @override
  String get notNow => 'Όχι τώρα';

  @override
  String get meetingSaveVoiceProfileTitle => 'Αποθήκευση προφίλ φωνής;';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Αναγνώριση του/της $name αυτόματα σε μελλοντικές συσκέψεις αποθηκεύοντας το αποτύπωμα φωνής του/της.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Αποθηκεύτηκε προφίλ φωνής για $name';
  }

  @override
  String get meetingVoiceProfileSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση του προφίλ φωνής';

  @override
  String get voiceProfilesSection => 'Προφίλ φωνής';

  @override
  String get voiceProfilesDescription =>
      'Οι αποθηκευμένες φωνές αναγνωρίζονται αυτόματα σε μελλοντικές συσκέψεις.';

  @override
  String get voiceProfilesEmpty =>
      'Δεν υπάρχουν ακόμη αποθηκευμένες φωνές. Ονομάστε έναν ομιλητή σε πρακτικό σύσκεψης και επιλέξτε «Αποθήκευση προφίλ φωνής».';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count δείγματα',
      one: '1 δείγμα',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'Μετονομασία προφίλ φωνής';

  @override
  String get deleteVoiceProfileTitle => 'Διαγραφή προφίλ φωνής;';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'Διακοπή αναγνώρισης του/της $name; Το αποθηκευμένο αποτύπωμα φωνής αφαιρείται. Τα ονόματα που έχουν ήδη εφαρμοστεί σε προηγούμενες συσκέψεις διατηρούνται.';
  }

  @override
  String get connectedLabel => 'Συνδεδεμένο';

  @override
  String get ideTabGeneral => 'Γενικά';

  @override
  String get ideTabExplorer => 'Εξερευνητής';

  @override
  String get ideTabSourceControl => 'Έλεγχος εκδόσεων';

  @override
  String get generalSectionTodos => 'Εκκρεμότητες';

  @override
  String get generalSectionGoals => 'Στόχοι';

  @override
  String get goalRunStatusActive => 'Ενεργός';

  @override
  String get goalRunStatusPaused => 'Σε παύση';

  @override
  String get goalRunStatusCompleted => 'Ολοκληρώθηκε';

  @override
  String get goalRunStatusFailed => 'Απέτυχε';

  @override
  String get goalRunStatusCancelled => 'Ακυρώθηκε';

  @override
  String get goalRunStatusBudgetExhausted => 'Ο προϋπολογισμός εξαντλήθηκε';

  @override
  String get goalRunPause => 'Παύση στόχου';

  @override
  String get goalRunResume => 'Συνέχεια στόχου';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Συνέχεια · αύξηση ορίου σε $cap';
  }

  @override
  String get goalRunStop => 'Διακοπή στόχου';

  @override
  String get generalSectionAgents => 'Πράκτορες';

  @override
  String get generalSectionTerminals => 'Τερματικά';

  @override
  String get generalTodosEmpty => 'Δεν υπάρχουν ακόμη εκκρεμότητες';

  @override
  String agentsPanelStopChild(String title) {
    return 'Διακοπή $title';
  }

  @override
  String get agentMessageKindQuestion => 'Ερώτηση';

  @override
  String get agentMessageKindAnswer => 'Απάντηση';

  @override
  String get agentMessageKindProgress => 'Πρόοδος';

  @override
  String get agentMessageKindReport => 'Αναφορά';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Μήνυμα από $from προς $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return 'Άνοιγμα $title';
  }

  @override
  String get generalTerminalsEmpty => 'Κανένα ανοιχτό τερματικό';

  @override
  String get generalSectionBrowsers => 'Περιηγητές';

  @override
  String get generalSectionComputers => 'Υπολογιστές';

  @override
  String get generalBrowsersEmpty => 'Κανένας ανοιχτός περιηγητής';

  @override
  String get generalComputersEmpty => 'Κανένας ανοιχτός υπολογιστής';

  @override
  String get generalSectionPhones => 'Τηλέφωνα';

  @override
  String get generalPhonesEmpty => 'Κανένα ανοιχτό τηλέφωνο';

  @override
  String get pauseAgent => 'Παύση πράκτορα';

  @override
  String get resumeAgent => 'Συνέχεια πράκτορα';

  @override
  String get agentCannotPause =>
      'Αυτός ο πράκτορας δεν μπορεί να τεθεί σε παύση — διακόψτε τον αντί αυτού.';

  @override
  String get goalClear => 'Καθαρισμός στόχου';

  @override
  String get undoLabelGoalClear => 'καθαρισμός στόχου';

  @override
  String get todoStatusPending => 'Δεν ξεκίνησε';

  @override
  String get todoStatusInProgress => 'Σε εξέλιξη';

  @override
  String get todoStatusCompleted => 'Ολοκληρώθηκε';

  @override
  String get reorderTodo => 'Αναδιάταξη εκκρεμότητας';

  @override
  String get focusTerminal => 'Εστίαση στο τερματικό';

  @override
  String get focusMachine => 'Εστίαση στη μηχανή';

  @override
  String get focusBrowser => 'Εστίαση στον περιηγητή';

  @override
  String get todoEditorTitle => 'Επεξεργασία εκκρεμοτήτων';

  @override
  String get todoEditorHint =>
      'Ένα στοιχείο ανά γραμμή. Χρησιμοποιήστε - [ ] για εκκρεμές, - [~] για σε εξέλιξη, - [x] για ολοκληρωμένο.';

  @override
  String get todoNeedsText => 'Προσθέστε κείμενο μετά την εντολή';

  @override
  String get todoNotFound => 'Καμία αντίστοιχη εκκρεμότητα';

  @override
  String get todoCleared => 'Η λίστα εκκρεμοτήτων καθαρίστηκε';

  @override
  String get todoNothingToCopy => 'Δεν υπάρχει τίποτα για αντιγραφή';

  @override
  String todoAdded(String content) {
    return 'Προστέθηκε «$content»';
  }

  @override
  String todoStarted(String content) {
    return 'Ξεκίνησε «$content»';
  }

  @override
  String todoCompleted(String content) {
    return 'Ολοκληρώθηκε «$content»';
  }

  @override
  String todoRemoved(String content) {
    return 'Αφαιρέθηκε «$content»';
  }

  @override
  String todoCopied(int count) {
    return 'Αντιγράφηκαν $count στοιχεία';
  }

  @override
  String todoImported(int count) {
    return 'Εισήχθησαν $count στοιχεία';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Άγνωστη εντολή εκκρεμότητας «$name»';
  }

  @override
  String get terminal => 'Τερματικό';

  @override
  String get ideCloseTab => 'Κλείσιμο καρτέλας';

  @override
  String get ideReopenClosedTab => 'Επανάνοιγμα κλειστής καρτέλας';

  @override
  String get ideSplitEditor => 'Διαχωρισμός επεξεργαστή';

  @override
  String get ideSplitRight => 'Διαχωρισμός δεξιά';

  @override
  String get ideSplitDown => 'Διαχωρισμός κάτω';

  @override
  String get ideSplitLeft => 'Διαχωρισμός αριστερά';

  @override
  String get ideSplitUp => 'Διαχωρισμός επάνω';

  @override
  String get ideCloseGroup => 'Κλείσιμο ομάδας';

  @override
  String get ideCloseOthers => 'Κλείσιμο των άλλων';

  @override
  String get ideCloseToRight => 'Κλείσιμο προς τα δεξιά';

  @override
  String get ideCloseSaved => 'Κλείσιμο αποθηκευμένων';

  @override
  String get ideCloseAll => 'Κλείσιμο όλων';

  @override
  String get ideSplit => 'Διαχωρισμός';

  @override
  String get ideToggleSidebar => 'Εναλλαγή πλαϊνής γραμμής';

  @override
  String get ideNewTab => 'Άνοιγμα επεξεργαστή';

  @override
  String get ideNewTabMenu => 'Νέα καρτέλα';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Ανασκόπηση κώδικα ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Επαναφορά αλλαγών';

  @override
  String get ideRevertUntracked =>
      'Τα μη παρακολουθούμενα αρχεία δεν μπορούν να επαναφερθούν';

  @override
  String get ideRevertFailed =>
      'Δεν ήταν δυνατή η επαναφορά των αρχείων. Το worktree της συνομιλίας μπορεί να μην είναι διαθέσιμο.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αρχεία',
      one: '1 αρχείο',
    );
    return '$_temp0 δεν μπόρεσαν να επαναφερθούν (μη παρακολουθούμενα).';
  }

  @override
  String get ideSearchMatchCase => 'Διάκριση πεζών/κεφαλαίων';

  @override
  String get ideSearchWholeWord => 'Ολόκληρη λέξη';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Φίλτρα αναζήτησης';

  @override
  String get ideSearchFilesToInclude => 'Αρχεία προς συμπερίληψη';

  @override
  String get ideSearchFilesToExclude => 'Αρχεία προς εξαίρεση';

  @override
  String get ideNoOpenTabs =>
      'Καμία ανοιχτή καρτέλα — χρησιμοποιήστε + για άνοιγμα';

  @override
  String get ideBrowserAddressHint => 'Εισαγάγετε διεύθυνση ή αναζήτηση';

  @override
  String get ideSimpleWebBrowser => 'Απλός περιηγητής ιστού';

  @override
  String get ideWebBrowser => 'Περιηγητής ιστού';

  @override
  String get ideBrowserEnterUrl =>
      'Εισαγάγετε URL στη γραμμή διευθύνσεων για να ξεκινήσετε την περιήγηση';

  @override
  String get ideCodeServer => 'Επεξεργαστής';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Αποθήκευση αλλαγών στο ⁨$fileName⁩;';
  }

  @override
  String get ideUnsavedChangesBody =>
      'Οι αλλαγές σας θα χαθούν αν δεν τις αποθηκεύσετε.';

  @override
  String get ideDontSave => 'Χωρίς αποθήκευση';

  @override
  String get editorAutoSave => 'Αυτόματη αποθήκευση';

  @override
  String get editorAutoSaveDescription =>
      'Αυτόματη αποθήκευση αλλαγών στον ενσωματωμένο επεξεργαστή.';

  @override
  String get editorAutoSaveOff => 'Ανενεργή';

  @override
  String get editorAutoSaveAfterDelay => 'Μετά από καθυστέρηση';

  @override
  String get editorAutoSaveOnFocusChange => 'Στην αλλαγή εστίασης';

  @override
  String get ideCodeServerUnavailable =>
      'Το code-server δεν είναι διαθέσιμο σε αυτόν τον διακομιστή';

  @override
  String get ideCodeServerUnavailableHint =>
      'Εγκαταστήστε το code-server (coder/code-server) στον κεντρικό του διακομιστή και ανοίξτε ξανά τον επεξεργαστή.';

  @override
  String get ideCodeServerInstalling => 'Προετοιμασία επεξεργαστή…';

  @override
  String get ideCodeServerOpenInBrowser =>
      'Άνοιγμα επεξεργαστή στο πρόγραμμα περιήγησης';

  @override
  String get ideCodeServerError => 'Δεν ήταν δυνατό το άνοιγμα του επεξεργαστή';

  @override
  String get paneSuspendedCaption =>
      'Σε αναστολή για εξοικονόμηση πόρων — επαναφορτώνεται όταν εστιάζεται';

  @override
  String get ideFolderLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση αυτού του φακέλου';

  @override
  String get ideFileSearchFailed => 'Δεν ήταν δυνατή η αναζήτηση αρχείων';

  @override
  String get ideSearchInFiles => 'Αναζήτηση σε αρχεία';

  @override
  String get ideNoContentMatches => 'Κανένα αποτέλεσμα';

  @override
  String get ideSourceControlCreatePr => 'Δημιουργία pull request';

  @override
  String get ideSourceControlNoChanges => 'Καμία αλλαγή';

  @override
  String get noReposInConversation =>
      'Δεν υπάρχουν αποθετήρια σε αυτή τη συνομιλία';

  @override
  String get ideSourceControlNoSpace =>
      'Ανοίξτε μια συνομιλία για να δείτε τις αλλαγές της';

  @override
  String get ideFileLoading => 'Φόρτωση…';

  @override
  String get ideFileBinary => 'Δυαδικό αρχείο';

  @override
  String get mcpApprovalMode => 'Έγκριση εργαλείων';

  @override
  String get mcpApprovalModeDescription =>
      'Ποιες ενέργειες των δικών εργαλείων του Control Center, που καλούνται μέσω του τελικού σημείου MCP του ή από τους πράκτορές του, εκτελούνται χωρίς ερώτηση. Οι αναγνώσεις επιτρέπονται πάντα· τα υψηλότερα επίπεδα ζητούν επιβεβαίωση. Οι διακομιστές μέσα σε μια εκτέλεση ακολουθούν την πολιτική ενεργειών αυτής της εκτέλεσης.';

  @override
  String get mcpApprovalAlwaysAsk => 'Ερώτηση πάντα';

  @override
  String get mcpApprovalWrite => 'Αυτόματη έγκριση εγγραφών';

  @override
  String get mcpApprovalYolo => 'Αυτόματη έγκριση όλων';

  @override
  String get mcpReconnect => 'Επανασύνδεση';

  @override
  String get mcpStatusConnected => 'Συνδεδεμένο';

  @override
  String get mcpStatusConnecting => 'Σύνδεση…';

  @override
  String get mcpStatusNeedsAuth => 'Χρειάζεται εξουσιοδότηση';

  @override
  String get mcpStatusFailed => 'Απέτυχε';

  @override
  String get mcpStatusCircuitOpen => 'Σε παύση';

  @override
  String get mcpStatusDisabled => 'Απενεργοποιημένο';

  @override
  String get providersAndModels => 'Πάροχοι και μοντέλα';

  @override
  String get providersAndModelsDescription =>
      'Καταγράψτε κάθε πάροχο που μπορεί να χρησιμοποιήσει ο ενσωματωμένος πράκτορας — ορίστε κλειδί API ή συνδεθείτε με το πρόγραμμα περιήγησης, δείτε τα μοντέλα και τις τιμές κάθε συνδεδεμένου παρόχου και ελέγξτε ποιους παρόχους μπορεί να χρησιμοποιεί αυτός ο χώρος εργασίας.';

  @override
  String get syncNow => 'Συγχρονισμός τώρα';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Ο συγχρονισμός ολοκληρώθηκε — $applied εφαρμόστηκαν, $failed απέτυχαν';
  }

  @override
  String syncNowFailed(String error) {
    return 'Ο συγχρονισμός απέτυχε: ⁨$error⁩';
  }

  @override
  String get denied => 'Απορρίφθηκε';

  @override
  String get allowed => 'Επιτρέπεται';

  @override
  String allowProviderSemantic(String provider) {
    return 'Να επιτρέπεται ο $provider';
  }

  @override
  String enabledViaEnv(String key) {
    return 'Ενεργοποιήθηκε μέσω ⁨$key⁩';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output ανά 1M';
  }

  @override
  String contextTokens(String tokens) {
    return '$tokens πλαίσιο';
  }

  @override
  String get subscriptionUsage => 'Χρήση συνδρομής';

  @override
  String get subscriptionUsageUnavailable => 'Μη διαθέσιμη';

  @override
  String get subscriptionUsageExhausted => 'Το όριο εξαντλήθηκε';

  @override
  String get subscriptionUsageSignInRequired => 'Συνδεθείτε ξανά';

  @override
  String get subscriptionUsageSignInExpired =>
      'Η σύνδεση έληξε, ανανεώνεται στην επόμενη εκτέλεση';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent% χρησιμοποιήθηκε';
  }

  @override
  String resetsIn(String duration) {
    return 'Επαναφορά σε $duration';
  }

  @override
  String get feedbackHelpful => 'Αυτό ήταν χρήσιμο';

  @override
  String get feedbackNotHelpful => 'Αυτό δεν ήταν χρήσιμο';

  @override
  String get modeAgent => 'Πράκτορας';

  @override
  String get modePlan => 'Σχέδιο';

  @override
  String get modeReview => 'Ανασκόπηση';

  @override
  String get modeOrchestrate => 'Ενορχήστρωση';

  @override
  String get modeAgentDescription =>
      'Εργάζεται πάνω στην ίδια την εργασία: διαβάζει, επεξεργάζεται αρχεία και εκτελεί εντολές.';

  @override
  String get modePlanDescription =>
      'Διαβάζει και προτείνει ένα σχέδιο για έγκριση. Δεν αλλάζει τίποτα έως ότου εγκρίνετε.';

  @override
  String get modeReviewDescription =>
      'Ελέγχει την εργασία και αναφέρει τα ευρήματα. Δεν αλλάζει τίποτα.';

  @override
  String get modeOrchestrateDescription =>
      'Αναθέτει την εργασία σε θυγατρικές συνομιλίες και τις επιβλέπει. Δεν μπορεί να επεξεργαστεί αρχεία ούτε να εκτελέσει εντολές το ίδιο.';

  @override
  String get editorTheme => 'Θέμα επεξεργαστή';

  @override
  String get editorThemeDescription =>
      'Εισαγάγετε θέμα χρωμάτων VS Code ώστε το ενσωματωμένο diff και ο επεξεργαστής να ταιριάζουν με το IDE σας.';

  @override
  String get editorThemePasteHint =>
      'Επικολλήστε τα περιεχόμενα αρχείου JSON θέματος χρωμάτων VS Code';

  @override
  String get editorThemeImported => 'Το θέμα εισήχθη';

  @override
  String get editorThemeInvalid => 'Αυτό δεν μοιάζει με έγκυρο θέμα VS Code';

  @override
  String get importTheme => 'Εισαγωγή θέματος';

  @override
  String get clearTheme => 'Καθαρισμός θέματος';

  @override
  String get openInDiffViewer => 'Άνοιγμα στον προβολέα diff';

  @override
  String get shellCommand => 'Εντολή';

  @override
  String get shellOutput => 'Έξοδος';

  @override
  String get revertToHere => 'Επαναφορά έως εδώ';

  @override
  String get revertConfirmBody =>
      'Απόκρυψη των μηνυμάτων μετά από αυτό το σημείο και επαναφορά των αλλαγών αρχείων του πράκτορα σε αυτή τη σειρά; Μπορείτε να το αναιρέσετε.';

  @override
  String get revert => 'Επαναφορά';

  @override
  String get revertedToHere => 'Επαναφορά έως εδώ';

  @override
  String get nothingToRevert => 'Δεν υπάρχει τίποτα για επαναφορά';

  @override
  String get undoRevert => 'Αναίρεση επαναφοράς';

  @override
  String get revertUndone => 'Η επαναφορά αναιρέθηκε';

  @override
  String get systemBehavior => 'Συμπεριφορά συστήματος';

  @override
  String get keepAwakeTitle =>
      'Διατήρηση του υπολογιστή σε εγρήγορση όσο εκτελούνται πράκτορες';

  @override
  String get keepAwakeOnSubtitle =>
      'Ο υπολογιστής δεν θα κοιμηθεί όσο εργάζεται ένας πράκτορας';

  @override
  String get keepAwakeOffSubtitle =>
      'Ο υπολογιστής μπορεί να κοιμηθεί ακόμη και ενώ εργάζεται ένας πράκτορας';

  @override
  String get spaces => 'Χώροι';

  @override
  String get spacesHomeDescription =>
      'Επιλέξτε χώρο από τη λίστα ή ξεκινήστε έναν νέο.';

  @override
  String get noSpacesYet => 'Δεν υπάρχουν ακόμη χώροι';

  @override
  String get newSpace => 'Νέος χώρος';

  @override
  String get spaceName => 'Όνομα χώρου';

  @override
  String get spaceReposHint => 'Αποθετήρια προς συμπερίληψη';

  @override
  String get newSpaceFolder => 'Νέος φάκελος';

  @override
  String get folderName => 'Όνομα φακέλου';

  @override
  String get spaceFolderNone => 'Χωρίς φάκελο';

  @override
  String get spaceFolderField => 'Φάκελος';

  @override
  String get renameSpaceFolder => 'Μετονομασία φακέλου';

  @override
  String get deleteSpaceFolder => 'Διαγραφή φακέλου';

  @override
  String get moveSpaceToFolder => 'Μετακίνηση χώρου σε φάκελο';

  @override
  String get removeSpaceFromFolder => 'Αφαίρεση χώρου από φάκελο';

  @override
  String get spaceFolderActions => 'Ενέργειες φακέλου';

  @override
  String get deleteFolderWithSpacesWarning =>
      'Η οριστική διαγραφή των χώρων αφαιρεί τα μηνύματα και τους καταλόγους εργασίας τους για όλους. Δεν είναι δυνατή η αναίρεση.';

  @override
  String get deleteSpacesInFolder =>
      'Οριστική διαγραφή των χώρων σε αυτόν τον φάκελο';

  @override
  String get deleteFolderAndSpaces => 'Διαγραφή φακέλου και χώρων';

  @override
  String get keepSpacesInFolder =>
      'Διαφορετικά, οι χώροι θα παραμείνουν εκτός φακέλου.';

  @override
  String get noSpaceFoldersYet => 'Δεν υπάρχουν φάκελοι ακόμα';

  @override
  String get spaceFolderPin => 'Καρφίτσωμα φακέλου';

  @override
  String get spaceFolderUnpin => 'Ξεκαρφίτσωμα φακέλου';

  @override
  String get spaceFolderCustomize => 'Προσαρμογή…';

  @override
  String get spaceFolderCustomizeTitle => 'Προσαρμογή φακέλου';

  @override
  String get spaceFolderIconKindIcon => 'Εικονίδιο';

  @override
  String get spaceFolderIconKindEmoji => 'Emoji';

  @override
  String get spaceFolderIconKindMonogram => 'Μονόγραμμα';

  @override
  String get spaceFolderEmojiHint => 'Πληκτρολογήστε ή επικολλήστε ένα emoji';

  @override
  String get spaceFolderMonogramHint => 'Ένα έως τρία γράμματα';

  @override
  String get spaceFolderRemoveIcon => 'Αφαίρεση εικονιδίου';

  @override
  String get spaceFolderNoIconsMatch => 'Δεν βρέθηκαν εικονίδια';

  @override
  String get spaceFolderColor => 'Χρώμα';

  @override
  String get spaceFolderColorNeutral => 'Προεπιλογή';

  @override
  String get spaceFolderColorRed => 'Κόκκινο';

  @override
  String get spaceFolderColorOrange => 'Πορτοκαλί';

  @override
  String get spaceFolderColorAmber => 'Κεχριμπαρί';

  @override
  String get spaceFolderColorGreen => 'Πράσινο';

  @override
  String get spaceFolderColorTeal => 'Γαλαζοπράσινο';

  @override
  String get spaceFolderColorBlue => 'Μπλε';

  @override
  String get spaceFolderColorPurple => 'Μωβ';

  @override
  String get spaceFolderColorPink => 'Ροζ';

  @override
  String get spaceFolderPinnedTooltip => 'Καρφιτσωμένο';

  @override
  String get spaceFolderSharedTooltip => 'Κοινόχρηστο';

  @override
  String spaceFolderShareTitle(String name) {
    return 'Κοινοποίηση «$name»';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Ιδιωτικός έως ότου τον κοινοποιήσετε. Όσοι τον κοινοποιείτε μπορούν να ανοίξουν τους χώρους που περιέχει, στον βαθμό που το επιτρέπει η πρόσβασή τους στα αποθετήρια.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'Όλοι στον χώρο εργασίας βλέπουν αυτόν τον φάκελο';

  @override
  String get spaceFolderShareAddPerson => 'Προσθήκη ατόμου';

  @override
  String get spaceFolderShareRole => 'Ρόλος';

  @override
  String get sidebarMoveUp => 'Μετακίνηση πάνω';

  @override
  String get sidebarMoveDown => 'Μετακίνηση κάτω';

  @override
  String get spaceSortTooltip => 'Ταξινόμηση χώρων';

  @override
  String get spaceSortSection => 'Ταξινόμηση κατά';

  @override
  String get spaceSortLastUserMessage => 'Τελευταίο μήνυμα χρήστη';

  @override
  String get spaceSortCreatedAt => 'Ημερομηνία δημιουργίας';

  @override
  String get spaceSortManual => 'Χειροκίνητα';

  @override
  String get spaceFolderDenied => 'Δεν μπορείτε να αλλάξετε αυτόν τον φάκελο.';

  @override
  String get spaceFolderLocked =>
      'Μόνο όποιος μπορεί να επεξεργαστεί αυτόν τον φάκελο ή να κοινοποιήσει τον χώρο μπορεί να τον μετακινήσει εκτός αυτού.';

  @override
  String get spaceFolderNeedsShare =>
      'Η μετακίνηση αυτού του χώρου θα άλλαζε ποιος μπορεί να τον διαβάσει. Μόνο όποιος μπορεί να κοινοποιήσει τον χώρο μπορεί να το κάνει αυτό.';

  @override
  String get spaceFolderActionFailed =>
      'Δεν ήταν δυνατή η ενημέρωση του φακέλου.';

  @override
  String get ideSourceControl => 'Έλεγχος εκδόσεων';

  @override
  String get stagedChanges => 'Προετοιμασμένες αλλαγές';

  @override
  String get changes => 'Αλλαγές';

  @override
  String get stageFile => 'Προετοιμασία';

  @override
  String get unstageFile => 'Αφαίρεση από προετοιμασία';

  @override
  String get stageAll => 'Προετοιμασία όλων των αλλαγών';

  @override
  String get unstageAll => 'Αφαίρεση όλων από προετοιμασία';

  @override
  String get stageChangesToCommit => 'Προετοιμασία αλλαγών για commit';

  @override
  String get syncToPrHead => 'Λήψη των τελευταίων commits του PR';

  @override
  String get syncedToPrHead => 'Συγχρονίστηκε με τα τελευταία commits του PR';

  @override
  String get syncPrHeadDirty =>
      'Κάντε commit ή απορρίψτε τις αλλαγές σας πριν τον συγχρονισμό';

  @override
  String get syncPrHeadFailed =>
      'Δεν ήταν δυνατός ο συγχρονισμός με το head του PR';

  @override
  String get spaceLabel => 'Χώρος';

  @override
  String get keybindingNewSpace => 'Νέος χώρος';

  @override
  String get jumpToLatest => 'Μετάβαση στα πιο πρόσφατα';

  @override
  String get streaming => 'Ροή';

  @override
  String get newMessages => 'Νέα';

  @override
  String get copyLink => 'Αντιγραφή συνδέσμου';

  @override
  String get linkCopied => 'Ο σύνδεσμος αντιγράφηκε';

  @override
  String get agentResponding => 'Ο πράκτορας απαντά';

  @override
  String get agentFinished => 'Ο πράκτορας ολοκλήρωσε';

  @override
  String get providerSignOut => 'Αποσύνδεση';

  @override
  String get providerWaitingForDeviceCode =>
      'Αναμονή να επιβεβαιώσετε τον κωδικό στο πρόγραμμα περιήγησης…';

  @override
  String get providerDeviceCodeHint =>
      'Ελέγξτε ότι αυτός ο κωδικός ταιριάζει με αυτόν στο πρόγραμμα περιήγησης και εγκρίνετε.';

  @override
  String get providerPlanUsageLoading => 'Έλεγχος χρήσης πλάνου…';

  @override
  String get providerPlanUsageUnavailable => 'Αυτό το πλάνο δεν ανέφερε χρήση.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'Αφαίρεση του κλειδιού API του $provider;';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'Το αποθηκευμένο κλειδί διαγράφεται και δεν μπορεί να εμφανιστεί ξανά. Οι πράκτορες που χρησιμοποιούν μοντέλα $provider σταματούν μέχρι να επικολλήσετε ένα νέο.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'Αφαίρεση του $provider;';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'Ο πάροχος $provider και το αποθηκευμένο κλειδί του διαγράφονται. Οι πράκτορες δεσμευμένοι στα μοντέλα του σταματούν.';
  }

  @override
  String get providerApiKeyHint => 'Επικολλήστε κλειδί API';

  @override
  String get providerApiKeyStoredHint =>
      'Επικολλήστε άλλο κλειδί API για να το προσθέσετε';

  @override
  String get providerAddAnotherAccount => 'Προσθήκη άλλου λογαριασμού';

  @override
  String get providerActiveBadge => 'Ενεργός';

  @override
  String get providerSignInExpired => 'Η σύνδεση έληξε';

  @override
  String get providerOauthAccountFallback => 'Λογαριασμός OAuth';

  @override
  String get providerApiKeyFallback => 'Κλειδί API';

  @override
  String get providerRemoveCredentialConfirmTitle =>
      'Αφαίρεση αυτών των διαπιστευτηρίων;';

  @override
  String get providerSignOutAccountConfirmTitle =>
      'Αποσύνδεση από αυτόν τον λογαριασμό;';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'Οι πράκτορες που χρησιμοποιούν $provider επιστρέφουν στα άλλα κλειδιά και λογαριασμούς του. Αν δεν μείνει κανένα, σταματούν μέχρι να προσθέσετε ένα.';
  }

  @override
  String get providerBaseUrlHint => 'Base URL (προαιρετικά)';

  @override
  String get addProvider => 'Προσθήκη παρόχου';

  @override
  String get noCustomProviders => 'Δεν υπάρχουν ακόμη προσαρμοσμένοι πάροχοι.';

  @override
  String get providerNameLabel => 'Όνομα';

  @override
  String get apiTypeLabel => 'Τύπος API';

  @override
  String get providerBaseUrlLabel => 'Base URL';

  @override
  String get providerApiKeyOptionalHint => 'Κλειδί API (προαιρετικά)';

  @override
  String get dialectOpenAiCompatible => 'Συμβατό με OpenAI';

  @override
  String get dialectAnthropicCompatible => 'Συμβατό με Anthropic';

  @override
  String get removeProviderTooltip => 'Αφαίρεση παρόχου';

  @override
  String get providerLogInWithBrowser => 'Σύνδεση με πρόγραμμα περιήγησης';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'Σύνδεση στο $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'Η σύνδεση απέτυχε: ⁨$error⁩';
  }

  @override
  String get providerWaitingForBrowser =>
      'Αναμονή να εξουσιοδοτήσετε στο πρόγραμμα περιήγησης…';

  @override
  String get providerPasteCodeHint =>
      'Ή επικολλήστε τον κωδικό από το πρόγραμμα περιήγησης';

  @override
  String get providerCompleteLogin => 'Ολοκλήρωση';

  @override
  String get providerConnectedApiKey => 'Συνδεδεμένο μέσω κλειδιού API';

  @override
  String get providerConnectedOauth => 'Συνδεδεμένο';

  @override
  String providerConnectedAccount(String account) {
    return 'Συνδεδεμένο · ⁨$account⁩';
  }

  @override
  String get providerLocalReady => 'Τοπικό · έτοιμο';

  @override
  String get providerNotConnected => 'Δεν είναι συνδεδεμένο';

  @override
  String get preparingWorkspace => 'Προετοιμασία χώρου εργασίας…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'Εκτέλεση εργασιών worktree για το ⁨$repo⁩…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'Κλωνοποίηση του ⁨$repo⁩…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'Checkout του pull request στο ⁨$repo⁩…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'Ρύθμιση πράκτορα $agent…';
  }

  @override
  String get workspacePrepFailed => 'Η ρύθμιση του χώρου εργασίας απέτυχε';

  @override
  String get workspacePrepStopped => 'Η ρύθμιση του χώρου εργασίας σταμάτησε';

  @override
  String get stopWorkspacePrep => 'Διακοπή προετοιμασίας';

  @override
  String get stopWorkspacePrepTooltip =>
      'Διακοπή προετοιμασίας αυτού του χώρου εργασίας';

  @override
  String get stopWorkspacePrepConfirm =>
      'Διακοπή προετοιμασίας αυτού του χώρου εργασίας; Η κλωνοποίηση σε εξέλιξη απορρίπτεται — μπορείτε να την ξεκινήσετε ξανά από εδώ.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count μήνυμα(-τα) θα σταλούν όταν είναι έτοιμο';
  }

  @override
  String get membersNav => 'Μέλη';

  @override
  String get membersSettingsDescription =>
      'Άτομα με πρόσβαση σε αυτόν τον χώρο εργασίας: κατάλογος, προσκλήσεις και ίχνος ελέγχου';

  @override
  String get memberRosterLabel => 'Κατάλογος μελών';

  @override
  String get memberRepoAccessAction => 'Πρόσβαση αποθετηρίου';

  @override
  String memberRepoAccessTitle(String name) {
    return 'Πρόσβαση αποθετηρίου για $name';
  }

  @override
  String get roleOwner => 'Ιδιοκτήτης';

  @override
  String get roleAdmin => 'Διαχειριστής';

  @override
  String get roleMember => 'Μέλος';

  @override
  String get roleViewer => 'Θεατής';

  @override
  String get roleGuest => 'Επισκέπτης';

  @override
  String get removeMemberTitle => 'Αφαίρεση μέλους';

  @override
  String removeMemberConfirm(String name) {
    return 'Αφαίρεση του/της $name από αυτόν τον χώρο εργασίας; Χάνει αμέσως την πρόσβαση.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ο $name είναι ο μοναδικός κάτοχος $count εγγράφων. Επιλέξτε ποιος θα τα αναλάβει.',
      one:
          'Ο $name είναι ο μοναδικός κάτοχος 1 εγγράφου. Επιλέξτε ποιος θα το αναλάβει.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'Νέος κάτοχος';

  @override
  String get removeMemberCheckFailed =>
      'Δεν ήταν δυνατός ο έλεγχος των εγγράφων που κατέχει αυτό το μέλος.';

  @override
  String get transferOwnershipAction => 'Μεταβίβαση ιδιοκτησίας';

  @override
  String get transferOwnershipTitle => 'Μεταβίβαση ιδιοκτησίας';

  @override
  String transferOwnershipConfirm(String name) {
    return 'Να γίνει ο/η $name ιδιοκτήτης αυτού του χώρου εργασίας; Εσείς γίνεστε διαχειριστής. Μόνο ένας ιδιοκτήτης μπορεί να διαγράψει τον χώρο εργασίας ή να αλλάξει τον ρόλο άλλου διαχειριστή.';
  }

  @override
  String get transferOwnershipCta => 'Μεταβίβαση';

  @override
  String get auditTrailLabel => 'Ίχνος ελέγχου εξουσιοδότησης';

  @override
  String get auditTrailDescription =>
      'Κάθε αποδοχή και άρνηση, αλυσιδωτά με hash ώστε μια τροποποιημένη ή διαγραμμένη καταχώριση να είναι ανιχνεύσιμη.';

  @override
  String get auditVerifyChain => 'Επαλήθευση αλυσίδας';

  @override
  String auditChainIntact(int count) {
    return 'Η αλυσίδα είναι ακέραια — $count καταχωρίσεις επαληθεύτηκαν';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'Η αλυσίδα έσπασε στην καταχώριση $seq: ⁨$reason⁩';
  }

  @override
  String get auditEmpty => 'Δεν έχουν καταγραφεί ακόμη αποφάσεις.';

  @override
  String get auditDenied => 'Απορρίφθηκε';

  @override
  String get auditAllowed => 'Επιτράπηκε';

  @override
  String auditOnBehalfOf(String user) {
    return 'για $user';
  }

  @override
  String get policyTemplatesLabel => 'Πρότυπα πολιτικής';

  @override
  String get policyTemplatesDescription =>
      'Εφαρμόστε μια αρχική στάση ή μετακινήστε μία μεταξύ χώρων εργασίας.';

  @override
  String get policyTemplateStrict => 'Αυστηρό';

  @override
  String get policyTemplateBalanced => 'Ισορροπημένο';

  @override
  String get policyTemplatePermissive => 'Επιτρεπτικό';

  @override
  String get policyTemplateApply => 'Εφαρμογή';

  @override
  String policyTemplateApplied(int count) {
    return 'Εφαρμόστηκαν $count κανόνες';
  }

  @override
  String get policyExport => 'Αντιγραφή πολιτικής';

  @override
  String get policyExported => 'Η πολιτική αντιγράφηκε στο πρόχειρο';

  @override
  String get policyImport => 'Επικόλληση πολιτικής';

  @override
  String policyImported(int count) {
    return 'Εισήχθησαν $count κανόνες';
  }

  @override
  String get approveAndRemember => 'Έγκριση για 8 ώρες';

  @override
  String get approveAndRememberTooltip =>
      'Εγκρίνει αυτή την ενέργεια και σταματά να ρωτά για παρόμοιες σε αυτόν τον χώρο για 8 ώρες. Λήγει από μόνο του.';

  @override
  String get unknownUserLabel => 'Άγνωστος χρήστης';

  @override
  String get inviteMember => 'Πρόσκληση μέλους';

  @override
  String get inviteRepoAccessHeader => 'Πρόσβαση αποθετηρίου';

  @override
  String get inviteRepoAccessExplainer =>
      'Μόνο τα αποθετήρια που επιλέγετε κοινοποιούνται στον προσκεκλημένο, στο επίπεδο που ορίζετε. Όλα τα άλλα μένουν κρυφά.';

  @override
  String get grantLevelRead => 'Ανάγνωση';

  @override
  String get grantLevelReview => 'Ανασκόπηση';

  @override
  String get grantLevelWrite => 'Εγγραφή';

  @override
  String get inviteExpiryLabel => 'Λήγει σε';

  @override
  String get expiryOneDay => '1 ημέρα';

  @override
  String get expirySevenDays => '7 ημέρες';

  @override
  String get expiryThirtyDays => '30 ημέρες';

  @override
  String get createInviteAction => 'Δημιουργία πρόσκλησης';

  @override
  String get inviteOneTimeCodeLabel => 'Κωδικός μίας χρήσης';

  @override
  String get inviteCodeShownOnce =>
      'Αυτός ο κωδικός εμφανίζεται μόνο μία φορά — αντιγράψτε τον τώρα.';

  @override
  String get inviteLinkLabel => 'Σύνδεσμος πρόσκλησης';

  @override
  String get inviteRedeemHint =>
      'Μοιραστείτε τον κωδικό με τον προσκεκλημένο· τον εξαργυρώνει στο URL του διακομιστή σας.';

  @override
  String get inviteScanQr => 'Ή σαρώστε για εξαργύρωση';

  @override
  String get inviteLoopbackWarningTitle =>
      'Η πρόσκληση δείχνει σε τοπική διεύθυνση';

  @override
  String get inviteLoopbackWarningBody =>
      'Συνεργάτες σε άλλα μηχανήματα δεν θα μπορούν να φτάσουν αυτόν τον διακομιστή. Ξεκινήστε σήραγγα (Ρυθμίσεις → Ενσωματώσεις → Κοινή χρήση αυτού του διακομιστή) ή δεσμεύστε στο δίκτυό σας ώστε οι χρήστες εκτός κεντρικού να μπορούν να συνδεθούν.';

  @override
  String get inviteStatusOpen => 'Ανοιχτή';

  @override
  String get inviteStatusUsed => 'Χρησιμοποιήθηκε';

  @override
  String get inviteStatusRevoked => 'Ανακλήθηκε';

  @override
  String get inviteStatusExpired => 'Έληξε';

  @override
  String inviteCreatedTime(String time) {
    return 'Δημιουργήθηκε $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'λήγει $date';
  }

  @override
  String get noActivityYet => 'Δεν υπάρχει ακόμη δραστηριότητα';

  @override
  String get couldNotLoadMembers => 'Δεν ήταν δυνατή η φόρτωση μελών';

  @override
  String get couldNotLoadInvites => 'Δεν ήταν δυνατή η φόρτωση προσκλήσεων';

  @override
  String get couldNotLoadActivity => 'Δεν ήταν δυνατή η φόρτωση δραστηριότητας';

  @override
  String get yourDevices => 'Οι συσκευές σας';

  @override
  String get yourDevicesDescription =>
      'Πελάτες συζευγμένοι με τον λογαριασμό σας σε αυτόν τον διακομιστή.';

  @override
  String get noOwnDevices =>
      'Δεν έχουν συζευχθεί ακόμη συσκευές με τον λογαριασμό σας';

  @override
  String get renameDeviceTitle => 'Μετονομασία συσκευής';

  @override
  String get revokeDeviceTitle => 'Ανάκληση συσκευής';

  @override
  String revokeDeviceConfirm(String label) {
    return 'Ανάκληση του $label; Αποσυνδέεται αμέσως και δεν μπορεί πλέον να φτάσει αυτόν τον διακομιστή.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Σύζευξη $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Τελευταία εμφάνιση $time';
  }

  @override
  String get deviceNeverSeen => 'Δεν συνδέθηκε ποτέ';

  @override
  String get deviceAwaitingApproval => 'Αναμονή έγκρισης';

  @override
  String get profileSectionLabel => 'Προφίλ';

  @override
  String get displayNameLabel => 'Εμφανιζόμενο όνομα';

  @override
  String get emailLabel => 'Email';

  @override
  String get gitAuthorNameLabel => 'Όνομα συγγραφέα Git';

  @override
  String get gitAuthorEmailLabel => 'Email συγγραφέα Git';

  @override
  String get profileSaved => 'Το προφίλ αποθηκεύτηκε';

  @override
  String get presenceOnline => 'Σε σύνδεση';

  @override
  String get presenceIdle => 'Αδρανής';

  @override
  String get presenceTyping => 'Πληκτρολογεί…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Ποιος είναι σε σύνδεση';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Ενεργοποίηση «μην ενοχλείτε»';

  @override
  String get dndTooltipOff => 'Απενεργοποίηση «μην ενοχλείτε»';

  @override
  String get startPresenting => 'Έναρξη παρουσίασης';

  @override
  String get stopPresenting => 'Διακοπή παρουσίασης';

  @override
  String spotlightPresentingBanner(String name) {
    return 'Ο/Η $name παρουσιάζει';
  }

  @override
  String get spotlightLeave => 'Αποχώρηση';

  @override
  String typingIndicator(String name) {
    return 'Ο/Η $name πληκτρολογεί…';
  }

  @override
  String get ideTabNotes => 'Σημειώσεις';

  @override
  String get ideSidebarAllViews => 'Όλες οι προβολές';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'Όλες οι προβολές ($count κρυφές)';
  }

  @override
  String get ideSidebarPinView => 'Καρφίτσωμα στην πλαϊνή γραμμή';

  @override
  String get ideSidebarUnpinView => 'Ξεκαρφίτσωμα από την πλαϊνή γραμμή';

  @override
  String get notesEmptyHint =>
      'Προσθέστε μια σημείωση για όποιον αναλάβει αυτή τη συνομιλία…';

  @override
  String get notesEditTooltip => 'Επεξεργασία σημείωσης';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'Ενημερώθηκε από $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return 'Ο/Η $name επεξεργάζεται';
  }

  @override
  String get notesSaveFailed => 'Δεν ήταν δυνατή η αποθήκευση της σημείωσης';

  @override
  String get reactionAddTooltip => 'Προσθήκη αντίδρασης';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'Αντίδραση με $emoji';
  }

  @override
  String get reactionThumbsUp => 'Μου αρέσει';

  @override
  String get reactionThumbsDown => 'Δεν μου αρέσει';

  @override
  String get reactionLaugh => 'Γέλιο';

  @override
  String get reactionHooray => 'Ζήτω';

  @override
  String get reactionConfused => 'Σύγχυση';

  @override
  String get reactionHeart => 'Καρδιά';

  @override
  String get reactionRocket => 'Πύραυλος';

  @override
  String get reactionEyes => 'Μάτια';

  @override
  String get commentReact => 'Αντίδραση';

  @override
  String get commentResolveThread => 'Επίλυση νήματος';

  @override
  String get commentReopenThread => 'Επαναφορά νήματος';

  @override
  String get commentCopyLink => 'Αντιγραφή συνδέσμου σχολίου';

  @override
  String get commentCopyMarkdown => 'Αντιγραφή ως Markdown';

  @override
  String get commentCopyThreadMarkdown => 'Αντιγραφή νήματος ως Markdown';

  @override
  String get commentCopyPrompt => 'Αντιγραφή ως προτροπή';

  @override
  String get commentCopyThreadPrompt => 'Αντιγραφή νήματος ως προτροπή';

  @override
  String get commentSendToAgent => 'Αποστολή σε πράκτορα';

  @override
  String get commentDelete => 'Διαγραφή σχολίου';

  @override
  String get commentEdit => 'Επεξεργασία σχολίου';

  @override
  String get commentActions => 'Ενέργειες σχολίου';

  @override
  String get commentDeleteTitle => 'Διαγραφή αυτού του σχολίου;';

  @override
  String get commentDeleteBody => 'Αφαιρείται από το αίτημα έλξης.';

  @override
  String get commentSentToAgent => 'Στάλθηκε στον πράκτορα';

  @override
  String get commentSendFailed =>
      'Δεν ήταν δυνατή η αποστολή του σχολίου σε πράκτορα';

  @override
  String get commentDeleteFailed => 'Δεν ήταν δυνατή η διαγραφή του σχολίου';

  @override
  String get autonomyDialLabel => 'Αυτονομία';

  @override
  String get autonomyProposeOnly => 'Μόνο πρόταση';

  @override
  String get autonomyActWithApproval => 'Ενέργεια με έγκριση';

  @override
  String get autonomyActFreely => 'Ελεύθερη ενέργεια';

  @override
  String get autonomyDefaultOption => 'Προεπιλογή';

  @override
  String get checkerLabel => 'Ελεγκτής';

  @override
  String get checkerNone => 'Κανένας';

  @override
  String get checkerCaption =>
      'Ο ελεγκτής ανασκοπεί τις ολοκληρωμένες εκτελέσεις άλλων πρακτόρων.';

  @override
  String get takeoverTooltip => 'Ανάληψη του worktree';

  @override
  String get takeoverBannerSelf =>
      'Έχετε αναλάβει το worktree αυτής της συνομιλίας';

  @override
  String takeoverBannerOther(String name) {
    return 'Ο/Η $name έχει αναλάβει το worktree αυτής της συνομιλίας';
  }

  @override
  String get handBackButton => 'Επιστροφή';

  @override
  String get handBackDialogTitle => 'Επιστροφή του worktree';

  @override
  String get handBackDialogNoteHint => 'Προαιρετική σημείωση για τον πράκτορα…';

  @override
  String takeoverFailed(String message) {
    return 'Δεν ήταν δυνατή η ανάληψη: ⁨$message⁩';
  }

  @override
  String handBackFailed(String message) {
    return 'Δεν ήταν δυνατή η επιστροφή: ⁨$message⁩';
  }

  @override
  String get planReject => 'Απόρριψη';

  @override
  String get recentLabel => 'Πρόσφατα';

  @override
  String get cheatSheetTitle => 'Συντομεύσεις πληκτρολογίου';

  @override
  String get cheatSheetGlobal => 'Καθολικές';

  @override
  String get cheatSheetThisScreen => 'Αυτή η οθόνη';

  @override
  String get cheatSheetReservedInBrowser =>
      'Δεσμευμένες από το πρόγραμμα περιήγησης';

  @override
  String get keybindingCheatSheet => 'Συντομεύσεις πληκτρολογίου';

  @override
  String get keybindingUndo => 'Αναίρεση';

  @override
  String get keybindingRedo => 'Επανάληψη';

  @override
  String get undone => 'Αναιρέθηκε';

  @override
  String get redone => 'Επαναλήφθηκε';

  @override
  String get undoFailed => 'Δεν ήταν δυνατή η αναίρεση';

  @override
  String get undoLabelTicketEdit => 'επεξεργασία εισιτηρίου';

  @override
  String get undoLabelMessageEdit => 'επεξεργασία μηνύματος';

  @override
  String get undoLabelTodoStatus => 'κατάσταση εκκρεμότητας';

  @override
  String get inboxTitle => 'Εισερχόμενα';

  @override
  String get inboxReview => 'Ανασκόπηση';

  @override
  String get inboxOpen => 'Άνοιγμα';

  @override
  String get inboxAllCaughtUp => 'Είστε ενήμεροι';

  @override
  String get inboxGitHubDownTitle =>
      'Το GitHub μπορεί να είναι εκτός λειτουργίας';

  @override
  String inboxGitHubDownBody(String status) {
    return 'Το GitHub αναφέρει $status, επομένως τα pull requests μπορεί να λείπουν από αυτή τη λίστα αντί να έχουν ολοκληρωθεί.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'Δεν ήταν δυνατή η επιβεβαίωση του λογαριασμού σας GitHub';

  @override
  String get inboxGitHubIdentityBody =>
      'Τα εισερχόμενα ταξινομούνται με βάση το ποιος είστε στο GitHub. Μέχρι να φορτωθεί αυτό μένουν κενά, ακόμη και όταν σας περιμένουν pull requests.';

  @override
  String get inboxSeverityBlocking => 'Αποκλεισμένο';

  @override
  String get inboxSeverityWaiting => 'Αναμονή';

  @override
  String get inboxSeverityInfo => 'Πληροφορία';

  @override
  String get inboxSyncFailed => 'Ο συγχρονισμός απέτυχε';

  @override
  String get inboxNeedsYourAttention => 'Χρειάζεται την προσοχή σας';

  @override
  String get inboxSectionNeedsYourReview => 'Χρειάζεται την ανασκόπησή σας';

  @override
  String get inboxSectionReturnedToYou => 'Επιστράφηκε σε εσάς';

  @override
  String get inboxSectionApproved => 'Εγκρίθηκε';

  @override
  String get inboxSectionDrafts => 'Πρόχειρα';

  @override
  String get inboxSectionWaitingForReviewers => 'Αναμονή κριτών';

  @override
  String get inboxSectionMergingAndMerged =>
      'Συγχώνευση και πρόσφατα συγχωνευμένα';

  @override
  String get inboxSectionWaitingForAuthor => 'Αναμονή συντάκτη';

  @override
  String get inboxColumnTitle => 'Τίτλος';

  @override
  String get inboxColumnChanges => 'Αλλαγές';

  @override
  String get inboxColumnUpdated => 'Ενημερώθηκε';

  @override
  String get inboxReviewApproved => 'Εγκρίθηκε';

  @override
  String get inboxReviewChangesRequested => 'Ζητήθηκαν αλλαγές';

  @override
  String get inboxHeroSubtitle =>
      'Κάθε pull request που σας αφορά, ταξινομημένο κατά το τι ακολουθεί.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests χρειάζονται την ανασκόπησή σας',
      one: '1 pull request χρειάζεται την ανασκόπησή σας',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count επιστράφηκαν σε εσάς',
      one: '1 επιστράφηκε σε εσάς',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'Αυτή η αλλαγή δεν αποθηκεύτηκε και αναιρέθηκε';

  @override
  String get offlinePendingLabel => 'εκκρεμεί';

  @override
  String get offlineSyncingLabel => 'συγχρονισμός';

  @override
  String get copyLinkLabel => 'Αντιγραφή συνδέσμου σε αυτή τη σελίδα';

  @override
  String get agentsSectionLabel => 'Πράκτορες';

  @override
  String get fleetWorkersTitle => 'Εργάτες';

  @override
  String get fleetWorkersSubtitle =>
      'Μηχανήματα διαθέσιμα για εκτέλεση εργασιών';

  @override
  String get fleetJobsTitle => 'Εργασίες';

  @override
  String get fleetJobsSubtitle => 'Εργασία κατανεμημένη στον στόλο';

  @override
  String get fleetNoWorkers =>
      'Δεν υπάρχουν ακόμη εργάτες — ένα δεύτερο μηχάνημα που εκτελεί `cc_worker --server <url>` ενώνεται στον στόλο.';

  @override
  String get fleetNoJobs => 'Καμία εργασία.';

  @override
  String get fleetError => 'Δεν ήταν δυνατή η φόρτωση του στόλου';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count πυρήνες',
      one: '1 πυρήνας',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Heartbeat $time';
  }

  @override
  String get fleetNoHeartbeat => 'Δεν υπάρχει ακόμη heartbeat';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Τελευταίο σφάλμα: ⁨$error⁩';
  }

  @override
  String get fleetDrain => 'Άδειασμα';

  @override
  String get fleetResume => 'Συνέχεια';

  @override
  String get fleetRevoke => 'Ανάκληση';

  @override
  String get fleetRemove => 'Αφαίρεση';

  @override
  String get fleetRevokeTitle => 'Ανάκληση εργάτη;';

  @override
  String fleetRevokeBody(String name) {
    return 'Ανάκληση του $name; Η συνεδρία του τελειώνει και τυχόν ενεργές εργασίες επανεκχωρούνται.';
  }

  @override
  String get fleetRemoveTitle => 'Αφαίρεση εργάτη;';

  @override
  String fleetRemoveBody(String name) {
    return 'Αφαίρεση του $name από τον στόλο; Αυτό διαγράφει την εγγραφή του.';
  }

  @override
  String get fleetActionFailed => 'Η ενέργεια απέτυχε';

  @override
  String get fleetJobUnassigned => 'Χωρίς ανάθεση';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max προσπάθειες';
  }

  @override
  String get fleetPlacementReasons => 'Αποφάσεις τοποθέτησης';

  @override
  String get fleetNoPlacements => 'Δεν υπάρχουν ακόμη αποφάσεις τοποθέτησης.';

  @override
  String get fleetStatusOnline => 'Σε σύνδεση';

  @override
  String get fleetStatusDraining => 'Άδειασμα';

  @override
  String get fleetStatusOffline => 'Εκτός σύνδεσης';

  @override
  String get fleetStatusIncompatible => 'Ασύμβατο';

  @override
  String get fleetStatusRevoked => 'Ανακλήθηκε';

  @override
  String get fleetJobStatusQueued => 'Σε ουρά';

  @override
  String get fleetJobStatusRunning => 'Σε εκτέλεση';

  @override
  String get fleetJobStatusSucceeded => 'Επιτυχής';

  @override
  String get fleetJobStatusFailed => 'Απέτυχε';

  @override
  String get fleetJobStatusCancelled => 'Ακυρώθηκε';

  @override
  String get evalsNoSuites => 'Δεν υπάρχουν ακόμη σουίτες αξιολόγησης.';

  @override
  String get evalsError => 'Δεν ήταν δυνατή η φόρτωση αξιολογήσεων';

  @override
  String get evalsStarterBadge => 'Αρχικό';

  @override
  String evalsDefaultBatch(int count) {
    return 'Προεπιλεγμένη παρτίδα $count';
  }

  @override
  String get evalsRecentRuns => 'Πρόσφατες εκτελέσεις';

  @override
  String get evalsNoRuns => 'Δεν υπάρχουν ακόμη εκτελέσεις.';

  @override
  String get evalsPassRate => 'Ποσοστό επιτυχίας';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'από $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'Η αξιολόγηση ολοκληρώθηκε — $rate πέρασαν';
  }

  @override
  String get evalsRunFailed => 'Δεν ήταν δυνατή η εκτέλεση της σουίτας';

  @override
  String get evalsRun => 'Εκτέλεση';

  @override
  String get evalsStatusQueued => 'Σε ουρά';

  @override
  String get evalsStatusRunning => 'Σε εκτέλεση';

  @override
  String get evalsStatusPassed => 'Πέρασε';

  @override
  String get evalsStatusFailed => 'Απέτυχε';

  @override
  String get bannerCalendarReconnect => 'Επανασύνδεση';

  @override
  String get bannerView => 'Προβολή';

  @override
  String get soundscapeTitle => 'Ηχητικά περιβάλλοντα';

  @override
  String get soundscapePlay => 'Αναπαραγωγή';

  @override
  String get soundscapePause => 'Παύση';

  @override
  String get soundscapeMoodLabel => 'Διάθεση';

  @override
  String get soundscapeMoodFocus => 'Εστίαση';

  @override
  String get soundscapeMoodRelax => 'Χαλάρωση';

  @override
  String get soundscapeMoodSleep => 'Ύπνος';

  @override
  String get soundscapeMoodRise => 'Άνοδος';

  @override
  String get soundscapeVolumeLabel => 'Ένταση';

  @override
  String get soundscapeTuneLabel => 'Ρύθμιση';

  @override
  String get soundscapeTuneMellow => 'Ήπιο';

  @override
  String get soundscapeTuneBright => 'Φωτεινό';

  @override
  String get soundscapeTuneEnergetic => 'Ενεργητικό';

  @override
  String get soundscapeTuneSpacy => 'Διαστημικό';

  @override
  String get soundscapeTuneResetHint => 'Διπλό πάτημα για επαναφορά';

  @override
  String get soundscapeSceneLabel => 'Τώρα παίζει';

  @override
  String get soundscapeSceneLoading => 'Ρύθμιση της ατμόσφαιρας…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees°C';
  }

  @override
  String get soundscapeLocationLabel => 'Τοποθεσία';

  @override
  String get soundscapeLocationDetecting => 'Ανίχνευση τοποθεσίας…';

  @override
  String get soundscapeLocationAutoNote =>
      'Η τοποθεσία προέρχεται από αυτήν τη συσκευή.';

  @override
  String get soundscapeRefreshWeather => 'Ανανέωση καιρού';

  @override
  String get soundscapeAutoStartLabel => 'Έναρξη με λειτουργία εστίασης';

  @override
  String get soundscapeAutoStartDescription =>
      'Αυτόματη αναπαραγωγή ηχητικού περιβάλλοντος όταν ξεκινάτε συνεδρία εστίασης.';

  @override
  String get soundscapeReturnToApp => 'Επιστροφή στην εφαρμογή';

  @override
  String get soundscapePopOut => 'Απόσπαση προγράμματος αναπαραγωγής';

  @override
  String get discussion => 'Συζήτηση';

  @override
  String get chat => 'Συνομιλία';

  @override
  String get saving => 'Αποθήκευση…';

  @override
  String get saved => 'Αποθηκεύτηκε';

  @override
  String get saveFailed => 'Δεν ήταν δυνατή η αποθήκευση';

  @override
  String get commitAndPush => 'Commit και push';

  @override
  String get commit => 'Commit';

  @override
  String get commitAmend => 'Commit (amend)';

  @override
  String get commitAndSync => 'Commit και συγχρονισμός';

  @override
  String get scmSyncChanges => 'Συγχρονισμός αλλαγών';

  @override
  String get scmPublishBranch => 'Δημοσίευση κλάδου';

  @override
  String get scmSyncFailed => 'Ο συγχρονισμός απέτυχε';

  @override
  String get scmSyncDirty =>
      'Κάντε commit ή απορρίψτε τις αλλαγές πριν τον συγχρονισμό';

  @override
  String get scmSynced => 'Συγχρονίστηκε';

  @override
  String get scmPushRefused => 'Το push απορρίφθηκε';

  @override
  String get scmPulledPushRefused => 'Έγινε pull, αλλά το push απορρίφθηκε';

  @override
  String get scmPushRefusedHint =>
      'Ο απομακρυσμένος διακομιστής ή ένα hook απέρριψε την ενημέρωση';

  @override
  String get scmSelectBranch => 'Επιλογή κλάδου για εξαγωγή';

  @override
  String get scmCreateBranch => 'Δημιουργία νέου κλάδου…';

  @override
  String get scmCreateBranchFrom => 'Δημιουργία νέου κλάδου από…';

  @override
  String get scmCheckoutDetached => 'Αποσπασμένη εξαγωγή…';

  @override
  String get scmBranchName => 'Όνομα κλάδου';

  @override
  String get scmCreateBranchTitle => 'Δημιουργία κλάδου';

  @override
  String scmFromRef(String ref) {
    return 'Από ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'Δεν ήταν δυνατή η αλλαγή κλάδου';

  @override
  String get scmCheckoutDirty =>
      'Κάντε υποβολή ή απορρίψτε τις αλλαγές πριν αλλάξετε κλάδο';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'Αλλαγή σε ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'Αποσπασμένο στο ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'Αποσπασμένο HEAD';

  @override
  String get scmNoBranches => 'Κανένας κλάδος δεν ταιριάζει';

  @override
  String get scmBranches => 'Κλάδοι';

  @override
  String get scmRemoteBranches => 'Απομακρυσμένοι κλάδοι';

  @override
  String get scmTags => 'Ετικέτες';

  @override
  String get scmPickStartPoint => 'Επιλογή σημείου εκκίνησης';

  @override
  String get scmSwitchBranch => 'Αλλαγή κλάδου';

  @override
  String get scmPullConflictTitle => 'Το pull θα προκαλούσε διένεξη';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'Η ενσωμάτωση $count commits στο ⁨$branch⁩ θα συγκρουόταν με την εργασία σε αυτό το checkout.';
  }

  @override
  String get scmAskAi => 'Ρώτησε την AI';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'Κάνε pull το ⁨$branch⁩ στο ⁨$repo⁩. Είναι $count commits πίσω από το upstream και το pull συγκρούεται με την τοπική εργασία. Επίλυσε τις διενέξεις και ολοκλήρωσε το pull.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'Μήνυμα ($shortcut για commit στο «$branch»)';
  }

  @override
  String get committed => 'Έγινε commit';

  @override
  String get commitAmended => 'Το commit τροποποιήθηκε';

  @override
  String get commitFailed => 'Το commit απέτυχε';

  @override
  String get moreCommitActions => 'Περισσότερες ενέργειες commit';

  @override
  String get sourceControl => 'Έλεγχος εκδόσεων';

  @override
  String get openInEditor => 'Άνοιγμα στον επεξεργαστή';

  @override
  String get regexTesterTitle => 'Δοκιμή κανονικής έκφρασης';

  @override
  String get regexTesterHint => 'Πληκτρολογήστε ένα δείγμα';

  @override
  String get regexMatch => 'Ταίριασμα';

  @override
  String get regexNoMatch => 'Κανένα ταίριασμα';

  @override
  String get regexInvalidPattern => 'Μη έγκυρο μοτίβο';

  @override
  String get symbolLookupNone =>
      'Δεν υπάρχει ορισμός στο ευρετήριο ή σε αυτό το αίτημα έλξης';

  @override
  String get symbolLookupInDiff => 'Βρέθηκε σε αυτό το αίτημα έλξης';

  @override
  String get symbolLookupFromBase =>
      'Από το βασικό checkout — το worktree αυτού του PR δεν έχει ευρετηριαστεί ακόμα';

  @override
  String get symbolImplementations => 'Υλοποιήσεις';

  @override
  String symbolCallersCount(int count) {
    return '$count καλούντες';
  }

  @override
  String get commitMessageHint => 'Μήνυμα commit';

  @override
  String get pushedToPr => 'Έγινε push στο PR';

  @override
  String get pushFailed => 'Το push απέτυχε';

  @override
  String get reviewFindings => 'Ευρήματα';

  @override
  String get treeLabel => 'Δέντρο';

  @override
  String get diffViewSettings => 'Ρυθμίσεις προβολής diff';

  @override
  String get splitViewLabel => 'Διαχωρισμένη';

  @override
  String get unifiedViewLabel => 'Ενοποιημένη';

  @override
  String get wrapLines => 'Αναδίπλωση γραμμών';

  @override
  String get shiftClickSelectRange => 'Shift-κλικ για επιλογή εύρους';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αρχεία',
      one: '1 αρχείο',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'Μικρό PR — $files, ~$minutes λεπτά για ανασκόπηση';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'Μεσαίο PR — $files, δεσμεύστε ~$minutes λεπτά για ανασκόπηση';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'Μεγάλο PR — $files, σκεφτείτε διαχωρισμό πριν την ανασκόπηση';
  }

  @override
  String get searchInFiles => 'Αναζήτηση σε αρχεία';

  @override
  String get showFileList => 'Εμφάνιση λίστας αρχείων';

  @override
  String get searchInFilesHintField => 'Αναζήτηση σε αρχεία…';

  @override
  String get searchInFilesHint => 'Αναζήτηση στα αρχεία του pull request';

  @override
  String get searchInWholeRepo => 'Αναζήτηση σε όλο το αποθετήριο';

  @override
  String get searchInThisPullRequest => 'Αναζήτηση σε αυτό το pull request';

  @override
  String get searchNoResults => 'Δεν βρέθηκαν αποτελέσματα';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αποτελέσματα',
      one: '1 αποτέλεσμα',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files αρχεία',
      one: '1 αρχείο',
    );
    return '$_temp0 σε $_temp1';
  }

  @override
  String get discardChangesTitle => 'Απόρριψη αλλαγών;';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αρχείων',
      one: '1 αρχείου',
    );
    return 'Απόρριψη $_temp0 στο HEAD; Αυτή η ενέργεια δεν αναιρείται.';
  }

  @override
  String get discardAll => 'Απόρριψη όλων';

  @override
  String get discardFailed => 'Αποτυχία απόρριψης αλλαγών';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αρχεία',
      one: '1 αρχείο',
    );
    return 'Απορρίφθηκαν $_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted αρχεία',
      one: '1 αρχείο',
    );
    return 'Απορρίφθηκαν $_temp0· $skipped παραλείφθηκαν (μη παρακολουθούμενα)';
  }

  @override
  String get prWorktreeUnavailable => 'Ο χώρος εργασίας δεν είναι έτοιμος';

  @override
  String get prWorktreeUnavailableHint =>
      'Η προετοιμασία των αρχείων του pull request απέτυχε. Ανοίξτε ξανά το pull request για να δοκιμάσετε πάλι.';

  @override
  String get timestampRelativeLabel => 'Σχετικός';

  @override
  String get timestampRawLabel => 'Χρονική σήμανση';

  @override
  String get previewDeployment => 'Προεπισκόπηση ανάπτυξης';

  @override
  String previewDeploymentTab(String site) {
    return 'Προεπισκόπηση: $site';
  }

  @override
  String get askForReview => 'Αίτημα ανασκόπησης…';

  @override
  String get closePrsConfirmTitle => 'Κλείσιμο pull requests;';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Κλείσιμο $count pull requests;',
      one: 'Κλείσιμο 1 pull request;',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Έκλεισαν $count pull requests',
      one: 'Έκλεισε 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ανατέθηκαν $count pull requests',
      one: 'Ανατέθηκε 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ζητήθηκε ανασκόπηση σε $count pull requests',
      one: 'Ζητήθηκε ανασκόπηση σε 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ενέργειες απέτυχαν',
      one: '1 ενέργεια απέτυχε',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'Διάγραμμα';

  @override
  String get diagramViewSource => 'Προβολή πηγής';

  @override
  String get diagramHideSource => 'Απόκρυψη πηγής';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'Η προεπισκόπηση διαγράμματος δεν είναι διαθέσιμη ($reason)';
  }

  @override
  String get planUnavailable => 'Το σχέδιο δεν είναι διαθέσιμο';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count βήματα',
      one: '1 βήμα',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'Έγκριση και εκτέλεση';

  @override
  String get planStatusProposed => 'Σχέδιο';

  @override
  String get planStatusApproved => 'Το σχέδιο εγκρίθηκε';

  @override
  String get planStatusRejected => 'Το σχέδιο απορρίφθηκε';

  @override
  String get planStatusSuperseded => 'Το σχέδιο αντικαταστάθηκε';

  @override
  String planRevisionLabel(int revision) {
    return 'Αναθεώρηση $revision';
  }

  @override
  String get planOpen => 'Άνοιγμα σχεδίου';

  @override
  String get planTabTitle => 'Σχέδιο';

  @override
  String get planRefineTitle => 'Βελτίωση του σχεδίου';

  @override
  String get planRefineHint => 'Τι πρέπει να αλλάξει;';

  @override
  String get planRejectTitle => 'Απόρριψη του σχεδίου';

  @override
  String get planRejectReasonHint => 'Γιατί; (προαιρετικό)';

  @override
  String get planStepsHeading => 'Βήματα';

  @override
  String get planClarificationsHeading => 'Διευκρινίσεις';

  @override
  String planDependsOn(String steps) {
    return 'Εξαρτάται από $steps';
  }

  @override
  String get modeDegraded => 'Υποβαθμισμένη';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'Η λειτουργία $mode στον $adapter στηρίζεται μόνο στο sandbox· τα δικά του εργαλεία αρχείων του πράκτορα δεν αναχαιτίζονται.';
  }

  @override
  String get artifactUnavailable => 'Το τεχνούργημα δεν είναι διαθέσιμο';

  @override
  String artifactRevisionLabel(int count) {
    return '$count αναθεωρήσεις';
  }

  @override
  String get artifactShowMore => 'Εμφάνιση περισσότερων';

  @override
  String get artifactShowLess => 'Εμφάνιση λιγότερων';

  @override
  String get artifactCopy => 'Αντιγραφή';

  @override
  String get artifactCopied => 'Το τεχνούργημα αντιγράφηκε';

  @override
  String get artifactsTabLabel => 'Τεχνουργήματα';

  @override
  String get ideTabMemory => 'Μνήμη';

  @override
  String get spaceMemoryEmptyTitle => 'Αυτός ο χώρος δεν έχει ακόμη μνήμη';

  @override
  String get spaceMemoryEmptyBody =>
      'Κάθε εκτέλεση σε αυτόν τον χώρο διαβάζει τη μνήμη του πριν ξεκινήσει. Γράψτε αποφάσεις, συμβάσεις και πού βρίσκονται τα πράγματα, και επισυνάψτε τα εισιτήρια και τα έγγραφα που έχουν σημασία.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Κάθε εκτέλεση σε αυτόν τον χώρο διαβάζει τη μνήμη του πριν ξεκινήσει. Κανείς δεν την έχει γράψει ακόμη.';

  @override
  String get spaceMemoryWrite => 'Εγγραφή μνήμης';

  @override
  String get spaceMemoryEdit => 'Επεξεργασία';

  @override
  String get spaceMemoryEditorHint =>
      'Αποφάσεις, συμβάσεις, πού βρίσκονται τα πράγματα, ανοιχτά ερωτήματα…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'Ενημερώθηκε από $name $time';
  }

  @override
  String spaceMemoryCharacterCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$countString από $limitString χαρακτήρες',
      one: '$countString από 1 χαρακτήρα',
    );
    return '$_temp0';
  }

  @override
  String spaceMemoryTooLong(int over) {
    final intl.NumberFormat overNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String overString = overNumberFormat.format(over);

    String _temp0 = intl.Intl.pluralLogic(
      over,
      locale: localeName,
      other:
          '$overString χαρακτήρες πάνω από το όριο. Κρατήστε τη μνήμη σύντομη και επισυνάψτε ένα έγγραφο για μεγαλύτερο υλικό.',
      one:
          '1 χαρακτήρας πάνω από το όριο. Κρατήστε τη μνήμη σύντομη και επισυνάψτε ένα έγγραφο για μεγαλύτερο υλικό.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'Μπορείτε να διαβάσετε αυτή τη μνήμη, αλλά όχι να την αλλάξετε.';

  @override
  String get spaceMemoryConflictTitle => 'Η μνήμη άλλαξε όσο επεξεργαζόσασταν';

  @override
  String get spaceMemoryConflictBody =>
      'Συγκρίνετε την αποθηκευμένη έκδοση με το προσχέδιό σας, και μετά φορτώστε την αποθηκευμένη έκδοση ή αποθηκεύστε το προσχέδιό σας από πάνω της.';

  @override
  String get spaceMemoryConflictLatest => 'Αποθηκευμένη έκδοση';

  @override
  String get spaceMemoryConflictDraft => 'Το προσχέδιό σας';

  @override
  String get spaceMemoryConflictReload => 'Φόρτωση αποθηκευμένης έκδοσης';

  @override
  String get spaceMemoryConflictOverwrite =>
      'Αποθήκευση του προσχεδίου μου από πάνω';

  @override
  String get spaceMemoryAttachmentsTitle => 'Επισυναπτόμενα';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString από $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'Επισυνάψτε τα εισιτήρια και τα έγγραφα που κάθε εκτέλεση σε αυτόν τον χώρο πρέπει να γνωρίζει.';

  @override
  String get spaceMemoryAttach => 'Επισύναψη';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Η μνήμη χωρά το πολύ $limitString επισυνάψεις. Αφαιρέστε μία για να επισυνάψετε άλλη.',
      one:
          'Η μνήμη χωρά το πολύ 1 επισύναψη. Αφαιρέστε την για να επισυνάψετε άλλη.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Μη αναγνώσιμο για εσάς';

  @override
  String get spaceMemoryAttachmentMissing => 'Διαγράφηκε ή βρίσκεται στον κάδο';

  @override
  String get spaceMemoryKindTicket => 'Εισιτήριο';

  @override
  String get spaceMemoryKindDocument => 'Έγγραφο';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'Επισύναψη στη μνήμη του χώρου';

  @override
  String get spaceMemoryPickerSearch => 'Αναζήτηση εισιτηρίων και εγγράφων';

  @override
  String get spaceMemoryPickerTickets => 'Εισιτήρια';

  @override
  String get spaceMemoryPickerDocuments => 'Έγγραφα';

  @override
  String get spaceMemoryPickerNoMatches => 'Δεν βρέθηκε τίποτα';

  @override
  String get spaceMemoryPickerAttached => 'Επισυναπτόμενο';

  @override
  String get spaceMemoryRefusalConflict =>
      'Η μνήμη άλλαξε από τότε που την ανοίξατε. Φορτώστε την αποθηκευμένη έκδοση και δοκιμάστε ξανά.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'Η μνήμη είναι πολύ μεγάλη. Κρατήστε την σύντομη και επισυνάψτε ένα έγγραφο για μεγαλύτερο υλικό.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'Η μνήμη έχει ήδη όσες επισυνάψεις μπορεί να χωρέσει. Αφαιρέστε πρώτα μία.';

  @override
  String get artifactsEmptyTitle => 'Δεν υπάρχουν ακόμη τεχνουργήματα';

  @override
  String get artifactsEmptyBody =>
      'Όταν ένας πράκτορας δημοσιεύει πίνακα, γράφημα ή διάγραμμα εδώ, εμφανίζεται σε αυτή τη λίστα.';

  @override
  String get artifactRevisionPickerLabel => 'Αναθεώρηση';

  @override
  String get artifactRestoreRevision => 'Επαναφορά αυτής της αναθεώρησης';

  @override
  String get artifactOpenInTab => 'Άνοιγμα σε καρτέλα';

  @override
  String get artifactTitleFallback => 'Τεχνούργημα';

  @override
  String get providerGenerationLabel => 'Προεπιλογές γενιάς';

  @override
  String get providerGenerationHint =>
      'Αφήστε ένα πεδίο κενό για την προεπιλογή του ίδιου του endpoint. Τα μοντέλα δημοσιεύουν τα δικά τους ανώτατα όρια εξόδου και συνταγές δειγματοληψίας· η εξυπηρέτηση σε άλλες τιμές μπορεί να τα υποβαθμίσει.';

  @override
  String get providerMaxTokensLabel => 'Μέγιστα token εξόδου';

  @override
  String get addModel => 'Προσθήκη μοντέλου';

  @override
  String get modelListTitle => 'Λίστα μοντέλων';

  @override
  String get railProvidersGroup => 'Πάροχοι';

  @override
  String get railCustomProvidersGroup => 'Προσαρμοσμένοι πάροχοι';

  @override
  String get editModelSettings => 'Επεξεργασία ρυθμίσεων μοντέλου';

  @override
  String get modelIdLabel => 'ID μοντέλου';

  @override
  String get modelIdImmutableHint =>
      'Το id που εξυπηρετεί το endpoint· σταθερό μόλις καταχωριστεί.';

  @override
  String get contextWindowLabel => 'Παράθυρο συμφραζομένων';

  @override
  String get inputTypesLabel => 'Τύποι εισόδου';

  @override
  String get outputTypesLabel => 'Τύποι εξόδου';

  @override
  String get modalityText => 'Κείμενο';

  @override
  String get modalityImage => 'Εικόνα';

  @override
  String get modalityAudio => 'Ήχος';

  @override
  String get modalityVideo => 'Βίντεο';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Επαναφορά σε αυτόματο';

  @override
  String get modelOverrideEdited => 'Επεξεργασμένο';

  @override
  String get manualModelBadge => 'Προστέθηκε χειροκίνητα';

  @override
  String get modelIdRequired => 'Εισαγάγετε ένα id μοντέλου.';

  @override
  String get modelTokensInvalid => 'Εισαγάγετε θετικό ακέραιο αριθμό token.';

  @override
  String get removeModelAction => 'Αφαίρεση μοντέλου';

  @override
  String removeModelConfirmTitle(String model) {
    return 'Αφαίρεση του ⁨$model⁩;';
  }

  @override
  String get removeModelConfirmBody =>
      'Το μοντέλο φεύγει από τη λίστα και οι πράκτορες δεσμευμένοι σε αυτό σταματούν. Ο πάροχος δεν επηρεάζεται.';

  @override
  String get addModelProviderTitle => 'Προσθήκη παρόχου μοντέλων';

  @override
  String get addModelProviderDescription =>
      'Ρυθμίστε ένα προσαρμοσμένο API endpoint και τα μοντέλα του.';

  @override
  String get modelListEmptyHint =>
      'Δεν έχουν ρυθμιστεί μοντέλα. Προσθέστε ένα μοντέλο για να το χρησιμοποιήσετε στη συνομιλία.';

  @override
  String get addProviderModelsHint =>
      'Τα μοντέλα ανακτώνται ζωντανά μόλις απαντήσει το endpoint. Προσθέστε ένα χειροκίνητα μόνο αν δεν μπορεί να απαριθμήσει τα δικά του.';

  @override
  String get providerTemperatureLabel => 'Temperature';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'Οι προεπιλογές γενιάς αποθηκεύτηκαν';

  @override
  String get providerGenerationInvalid =>
      'Ελέγξτε τις τιμές: τα μέγιστα token εξόδου και το top-k πρέπει να είναι θετικά, temperature 0–2, top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'Παρακάμφθηκε';

  @override
  String get branchNotPushed => 'δεν έγινε push';

  @override
  String branchNotOnRemote(String branch) {
    return 'Ο «⁨$branch⁩» υπάρχει μόνο σε αυτή τη συνομιλία';
  }

  @override
  String get branchNotOnRemoteHint =>
      'Το GitHub δεν έχει δει ποτέ αυτόν τον κλάδο, οπότε ένα pull request δεν μπορεί να τον χρησιμοποιήσει ακόμη. Η δημοσίευση κάνει push τα commit που είναι ήδη στο worktree — οι μη δεσμευμένες αλλαγές μένουν ανέγγιχτες.';

  @override
  String get publishBranch => 'Δημοσίευση κλάδου';

  @override
  String branchPublished(String branch) {
    return 'Δημοσιεύτηκε ο «⁨$branch⁩» στο origin';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Ο κλάδος δημοσιεύτηκε. $count μη δεσμευμένη(-ες) αλλαγή(-ές) δεν συμπεριλήφθηκαν.';
  }

  @override
  String get composePrLoadingBranches => 'Φόρτωση κλάδων από το GitHub…';

  @override
  String get composePrBranchesFailed =>
      'Δεν ήταν δυνατή η φόρτωση κλάδων από το GitHub. Πληκτρολογήστε όνομα κλάδου ή ελέγξτε τη σύνδεση GitHub.';

  @override
  String get composePrSubtitleFromSpace =>
      'Από τον κλάδο αυτής της συνομιλίας — δημοσιεύστε τον πρώτα αν το GitHub δεν τον έχει δει';

  @override
  String get obsTabInsights => 'Στοιχεία';

  @override
  String get obsTabLive => 'Ζωντανά';

  @override
  String get obsTabQuality => 'Ποιότητα';

  @override
  String get obsTabUsage => 'Χρήση';

  @override
  String get obsUsageTotalTokens => 'Συνολικά token';

  @override
  String get obsUsagePeakTokens => 'Κορυφαία token';

  @override
  String get obsUsageLongestSession => 'Μεγαλύτερη συνεδρία';

  @override
  String get obsUsageCurrentStreak => 'Τρέχουσα σειρά';

  @override
  String get obsUsageLongestStreak => 'Μεγαλύτερη σειρά';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ημέρες',
      one: '1 ημέρα',
      zero: '0 ημέρες',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'Δραστηριότητα token';

  @override
  String get obsUsageActivityModeLabel => 'Λειτουργία δραστηριότητας token';

  @override
  String get obsUsageModeDaily => 'Ημερήσια';

  @override
  String get obsUsageModeWeekly => 'Εβδομαδιαία';

  @override
  String get obsUsageModeCumulative => 'Σωρευτική';

  @override
  String get obsUsageTimeRange => 'Χρονικό εύρος';

  @override
  String get obsUsageTrendTitle => 'Ημερήσια τάση token';

  @override
  String get obsUsageModelUsage => 'Χρήση μοντέλων';

  @override
  String get obsUsageTokensLabel => 'token';

  @override
  String get obsUsageNoActivity => 'Δεν έχει καταγραφεί ακόμη χρήση token';

  @override
  String get obsUsageOtherModels => 'Άλλα';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · $tokens token';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return 'Δραστηριότητα token από $start έως $end. $activeDays ενεργές ημέρες. Πιο φορτωμένη ημέρα $peak token.';
  }

  @override
  String get obsScreenSubtitle =>
      'Ζωντανός έλεγχος πρακτόρων, απόδοση κόστους, ποσοστώσεις και σήματα ποιότητας';

  @override
  String get obsRangeLast24h => 'Τελευταίες 24 ώρες';

  @override
  String get obsRangeLast7d => 'Τελευταίες 7 ημέρες';

  @override
  String get obsRangeLast30d => 'Τελευταίες 30 ημέρες';

  @override
  String get obsRangeAll => 'Όλος ο χρόνος';

  @override
  String get obsAddFilter => 'Προσθήκη φίλτρου';

  @override
  String get obsFilterModel => 'Μοντέλο';

  @override
  String get obsFilterStatus => 'Κατάσταση';

  @override
  String get obsFilterRole => 'Ρόλος';

  @override
  String get obsKpiTotalRuns => 'Συνολικές εκτελέσεις';

  @override
  String get obsKpiTotalCost => 'Συνολικό κόστος';

  @override
  String get obsKpiErrorRate => 'Ποσοστό σφαλμάτων';

  @override
  String get obsKpiCacheRate => 'Ποσοστό cache';

  @override
  String get obsKpiTokensPerSec => 'Token / δευτ.';

  @override
  String get obsKpiAvgLatency => 'Μέση καθυστέρηση';

  @override
  String get obsKpiTtft => 'Χρόνος έως το πρώτο token';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta έναντι προηγούμενης περιόδου';
  }

  @override
  String get obsChartActivity => 'Δραστηριότητα';

  @override
  String get obsChartCost => 'Κόστος στον χρόνο';

  @override
  String get obsLegendRuns => 'Εκτελέσεις';

  @override
  String get obsLegendErrors => 'Σφάλματα';

  @override
  String get obsAgentsTitle => 'Πράκτορες';

  @override
  String get obsShowFewerConversations => 'Εμφάνιση λιγότερων';

  @override
  String get obsConversationsTitle => 'Συνομιλίες';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Εμφάνιση και των $count συνομιλιών',
      one: 'Εμφάνιση 1 συνομιλίας',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Συνομιλία';

  @override
  String get obsFilterConversation => 'Συνομιλία';

  @override
  String get obsRunsTitle => 'Εκτελέσεις';

  @override
  String get obsNoRunsInRange => 'Δεν υπάρχουν εκτελέσεις σε αυτό το εύρος';

  @override
  String get obsColTime => 'Ώρα';

  @override
  String get obsColAgent => 'Πράκτορας';

  @override
  String get obsColStatus => 'Κατάσταση';

  @override
  String get obsColModel => 'Μοντέλο';

  @override
  String get obsColDuration => 'Διάρκεια';

  @override
  String get obsColTokens => 'Token';

  @override
  String get obsColCost => 'Κόστος';

  @override
  String get obsColErrors => 'Σφάλματα';

  @override
  String get obsColRuns => 'Εκτελέσεις';

  @override
  String get obsColAvgLatency => 'Μέση καθυστέρηση';

  @override
  String get obsColLastActive => 'Τελευταία ενεργός';

  @override
  String get obsStatusPending => 'Σε εκκρεμότητα';

  @override
  String get obsStatusRunning => 'Σε εκτέλεση';

  @override
  String get obsStatusCompleted => 'Ολοκληρώθηκε';

  @override
  String get obsStatusError => 'Σφάλμα';

  @override
  String get obsRosterEmpty => 'Δεν υπάρχουν ακόμη πράκτορες';

  @override
  String get obsRosterEmptyDescription =>
      'Αποστείλετε έναν πράκτορα και θα εμφανιστεί εδώ ζωντανά — κατάσταση, τρέχον εργαλείο, token, κόστος.';

  @override
  String get obsKillAgent => 'Τερματισμός πράκτορα';

  @override
  String get obsRosterTokensLabel => 'tok';

  @override
  String get obsCostByRoleTitle => 'Κόστος ανά ρόλο';

  @override
  String get obsCostByRoleSubtitle =>
      'Πού ξοδεύει αυτός ο χώρος εργασίας, ανά ρόλο πράκτορα';

  @override
  String get obsRoleMain => 'Κύριος';

  @override
  String get obsRoleSubagents => 'Υποπράκτορες';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Κύριες: $main · υποπράκτορες: $sub';
  }

  @override
  String get obsTotal => 'Σύνολο';

  @override
  String get obsTokenModelTitle => 'Μοντέλο token (5 άξονες)';

  @override
  String get obsTokenModelSubtitle =>
      'Κάθε token που έχει ξοδέψει αυτός ο χώρος εργασίας, ανά άξονα';

  @override
  String get obsAxisInput => 'Είσοδος';

  @override
  String get obsAxisOutput => 'Έξοδος';

  @override
  String get obsAxisReasoning => 'Συλλογισμός';

  @override
  String get obsAxisCacheRead => 'Ανάγνωση cache';

  @override
  String get obsAxisCacheWrite => 'Εγγραφή cache';

  @override
  String get obsTotalTokens => 'Συνολικά token';

  @override
  String get obsCacheDiscountNote =>
      'Τα token ανάγνωσης cache χρεώνονται με έκπτωση, οπότε κοστίζουν πολύ λιγότερο από τον ίδιο όγκο νέας εισόδου.';

  @override
  String get obsByModelTitle => 'Ανά μοντέλο';

  @override
  String get obsByModelSubtitle => 'Χρήση token και κόστους ανά μοντέλο';

  @override
  String get obsNoModelUsage => 'Δεν έχει καταγραφεί ακόμη χρήση μοντέλων.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εκτελέσεις',
      one: '1 εκτέλεση',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'Ανά εκτέλεση';

  @override
  String get obsPerRunSubtitle =>
      'Τυπικό κόστος token μιας μεμονωμένης εκτέλεσης';

  @override
  String get obsMedianRunTokens => 'Διάμεσο token εκτέλεσης';

  @override
  String get obsMedianRunTokensSub => 'Μέσο σημείο σε όλες τις εκτελέσεις';

  @override
  String get obsRunsInWorkspace => 'Σε αυτόν τον χώρο εργασίας';

  @override
  String get obsCostShare => 'Μερίδιο κόστους';

  @override
  String get obsQuotaConfiguredLimits => 'Ρυθμισμένα όρια';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Χρήση έναντι των οροφών που ορίσατε, χειρότερη κατάσταση πρώτα.';

  @override
  String get obsQuotaAddLimit => 'Προσθήκη ορίου';

  @override
  String get obsQuotaNoLimits =>
      'Δεν έχουν ρυθμιστεί ακόμη όρια ποσόστωσης — προσθέστε ένα για παρακολούθηση της χρήσης έναντι οροφής.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'Αφαίρεση ορίου $title';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'Επαναφορά σε $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Παράθυρα χρήσης';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Παρατηρούμενη χρήση σε όλους τους παρόχους, χωρίς εφαρμοσμένη οροφή.';

  @override
  String get obsQuotaNoUsage => 'Δεν έχει καταγραφεί ακόμη χρήση.';

  @override
  String get obsQuotaTokensUsed => 'Token που χρησιμοποιήθηκαν';

  @override
  String get obsQuotaRequests => 'Αιτήματα';

  @override
  String get obsQuotaUnitTokens => 'token';

  @override
  String get obsQuotaUnitRequests => 'αιτήματα';

  @override
  String get obsQuotaUnitCost => 'κόστος';

  @override
  String get obsQuotaAddLimitTitle => 'Προσθήκη ορίου ποσόστωσης';

  @override
  String get obsQuotaProviderLabel => 'Πάροχος';

  @override
  String get obsQuotaWindowLabel => 'Παράθυρο';

  @override
  String get obsQuotaUnitLabel => 'Μονάδα';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Όριο ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'Σε αμερικανικά σεντ (500 = \$5.00).';

  @override
  String get obsQuotaStatusOk => 'Εντάξει';

  @override
  String get obsQuotaStatusWarning => 'Προειδοποίηση';

  @override
  String get obsQuotaStatusExhausted => 'Εξαντλήθηκε';

  @override
  String get obsQuotaStatusUnknown => 'Άγνωστο';

  @override
  String get obsGoalNoActiveTitle => 'Δεν υπάρχει ενεργός στόχος';

  @override
  String get obsGoalNoActiveBody =>
      'Ορίστε έναν στόχο για να δώσετε στους πράκτορες έναν αντικειμενικό σκοπό και προαιρετικό προϋπολογισμό token. Καθώς ολοκληρώνονται οι εκτελέσεις, ο προϋπολογισμός γεμίζει και οι πράκτορες ωθούνται να κλείσουν όταν σχεδόν εξαντληθεί.';

  @override
  String get obsGoalSetGoal => 'Ορισμός στόχου';

  @override
  String get obsGoalTokenBudget => 'Προϋπολογισμός token';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens απομένουν';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (χωρίς προϋπολογισμό)';
  }

  @override
  String get obsGoalTokensUsed => 'Token που χρησιμοποιήθηκαν';

  @override
  String get obsGoalElapsed => 'Παρελθόντα';

  @override
  String get obsGoalWrapUp => 'Ολοκλήρωση';

  @override
  String get obsGoalClear => 'Εκκαθάριση στόχου';

  @override
  String get obsGoalFallbackTitle => 'Στόχος';

  @override
  String get obsGoalSubtitle => 'Προϋπολογισμός λειτουργίας στόχου';

  @override
  String get obsGoalStatusActive => 'Ενεργός';

  @override
  String get obsGoalStatusPaused => 'Σε παύση';

  @override
  String get obsGoalStatusBudgetLimited => 'Περιορισμένος προϋπολογισμός';

  @override
  String get obsGoalStatusComplete => 'Ολοκληρώθηκε';

  @override
  String get obsGoalStatusDropped => 'Εγκαταλείφθηκε';

  @override
  String get obsGoalObjectiveLabel => 'Αντικειμενικός σκοπός';

  @override
  String get obsGoalBudgetLabel => 'Προϋπολογισμός token (προαιρετικό)';

  @override
  String get obsGoalSetAction => 'Ορισμός στόχου';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Επιτυχία %';

  @override
  String get obsBenchmarkPassed => 'Πέρασε';

  @override
  String get obsBenchmarkFailed => 'Απέτυχε';

  @override
  String get obsBenchmarkErrors => 'Σφάλματα';

  @override
  String get obsBenchmarkSpend => 'Δαπάνη';

  @override
  String get obsBenchmarkCostPerTask => 'Κόστος / εργασία';

  @override
  String get obsBenchmarkTrials => 'Δοκιμές';

  @override
  String get obsBenchmarkNoTrials =>
      'Δεν υπάρχουν ακόμη εκτελέσεις για βαθμολόγηση.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Και $count ακόμη',
      one: 'Και 1 ακόμη',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'Επιτυχία';

  @override
  String get obsBenchmarkTrialFail => 'Αποτυχία';

  @override
  String get obsBenchmarkTrialError => 'Σφάλμα';

  @override
  String get obsBenchmarkTrialRunning => 'Σε εκτέλεση';

  @override
  String get obsBenchmarkReward => 'Ανταμοιβή';

  @override
  String get obsBenchmarkReport => 'Αναφορά';

  @override
  String get obsBenchmarkCopyMarkdown => 'Αντιγραφή markdown';

  @override
  String get obsBenchmarkCopied => 'Η αναφορά αντιγράφηκε στο πρόχειρο';

  @override
  String get obsBehaviorCaption =>
      'Αυτά είναι σήματα απογοήτευσης που αναλύονται από τα δικά σας μηνύματα — ένδειξη υγείας συνομιλίας, όχι βαθμολογία για τους πράκτορες. Υπολογίζονται τοπικά· τίποτα δεν φεύγει από αυτή τη συσκευή.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Μηνύματα που αναλύθηκαν';

  @override
  String get obsBehaviorTotalSignals => 'Συνολικά σήματα';

  @override
  String get obsBehaviorYelling => 'Φωνές';

  @override
  String get obsBehaviorProfanity => 'Βρισιές';

  @override
  String get obsBehaviorAnguish => 'Αγωνία';

  @override
  String get obsBehaviorNegation => 'Άρνηση';

  @override
  String get obsBehaviorRepetition => 'Επανάληψη';

  @override
  String get obsBehaviorBlame => 'Κατηγορία';

  @override
  String get obsBehaviorConversationsTitle => 'Πιο απογοητευμένες συνομιλίες';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'Κατάταξη κατά πυκνότητα σήματος στα μηνύματά σας.';

  @override
  String get obsBehaviorNoSignals =>
      'Δεν εντοπίστηκαν σήματα απογοήτευσης — όλα ήρεμα.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count μηνύματα αναλύθηκαν';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count σήματα';
  }

  @override
  String get obsAgentStatusIdle => 'Αδρανής';

  @override
  String get obsAgentKindSub => 'Υπο';

  @override
  String get noChecksOnCommit => 'Δεν έχουν τρέξει έλεγχοι σε αυτό το commit.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Σε εκτέλεση — $count εργασίες',
      one: 'Σε εκτέλεση — 1 εργασία',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Όλοι οι έλεγχοι πέρασαν — $count εργασίες',
      one: 'Όλοι οι έλεγχοι πέρασαν — 1 εργασία',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ολοκληρώθηκε — $count εργασίες',
      one: 'Ολοκληρώθηκε — 1 εργασία',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total εργασίες',
      one: '1 εργασία',
    );
    return '$failed από $_temp0 απέτυχαν';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εργασίες',
      one: '1 εργασία',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'Matrix: ⁨$jobId⁩';
  }

  @override
  String get jobLogsPending =>
      'Τα αρχεία καταγραφής θα εμφανιστούν εδώ όταν τελειώσει η εργασία.';

  @override
  String get jobLogsUnavailable =>
      'Τα αρχεία καταγραφής δεν είναι διαθέσιμα για αυτή την εργασία.';

  @override
  String get noLogsForStep =>
      'Δεν καταγράφηκαν αρχεία καταγραφής για αυτό το βήμα.';

  @override
  String get jobLogsTruncated =>
      'Το αρχείο καταγραφής περικόπηκε — εμφανίζεται η πιο πρόσφατη έξοδος.';

  @override
  String get fullLog => 'Πλήρες αρχείο καταγραφής';

  @override
  String get copyLogs => 'Αντιγραφή αρχείων καταγραφής';

  @override
  String get resizeGraph => 'Σύρετε για αλλαγή μεγέθους του γραφήματος';

  @override
  String workflowRunStartedAgo(String time) {
    return 'Ξεκίνησε $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'Ολοκληρώθηκε $time';
  }

  @override
  String get chatBridgesTitle => 'Γέφυρες συνομιλίας';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'Αναφέρετε το bot στο $provider για να βάλετε έναν πράκτορα σε κάτι, ή συντάξτε προσχέδια εισιτηρίων με ⁨$command⁩.';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'Σύνδεση $provider';
  }

  @override
  String get chatDisconnectProvider => 'Αποσύνδεση';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName στο $teamName';
  }

  @override
  String get chatStateLive => 'Ζωντανά';

  @override
  String get chatStateConnecting => 'Σύνδεση…';

  @override
  String get chatStateError => 'Σφάλμα σύνδεσης';

  @override
  String get chatNotConnected => 'Δεν έχει συνδεθεί';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'Η ζωντανή ροή είναι απενεργοποιημένη για αυτή την εφαρμογή $provider — οι απαντήσεις φτάνουν ως ένα μήνυμα.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Μόνο ένας διαχειριστής μπορεί να συνδέσει το $provider για αυτόν τον χώρο εργασίας.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Δημιουργήστε μια εφαρμογή $provider και επικολλήστε τα διαπιστευτήριά της εδώ. Το Control Center συνδέεται προς τα έξω στο $provider, οπότε αυτός ο διακομιστής δεν χρειάζεται δημόσια διεύθυνση.';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'Άνοιγμα κονσόλας $provider';
  }

  @override
  String get chatOpenSetupGuide => 'Οδηγός ρύθμισης';

  @override
  String get chatFieldBotToken => 'Token bot';

  @override
  String get chatFieldAppToken => 'Token επιπέδου εφαρμογής';

  @override
  String get chatFieldConfigRefreshToken => 'Token ρύθμισης εφαρμογής';

  @override
  String chatFieldOptional(String label) {
    return '$label (προαιρετικό)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'Σύνδεση του λογαριασμού μου $provider';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'Συνδέστε τον λογαριασμό σας $provider ώστε τα μηνύματα που στέλνετε εκεί να αποδίδονται σε εσάς.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'Συνδεδεμένος με ⁨$externalUserId⁩';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'Σύνδεση του λογαριασμού σας $provider';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Στείλτε αυτόν τον κωδικό στο bot του $provider με απευθείας μήνυμα. Λειτουργεί μία φορά και λήγει σε 15 λεπτά.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'Ο λογαριασμός σας $provider είναι πλέον συνδεδεμένος — τα μηνύματα που στέλνετε εκεί αποδίδονται σε εσάς.';
  }

  @override
  String get chatLinkedAccounts => 'Συνδεδεμένοι λογαριασμοί';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'Κανείς δεν έχει συνδέσει ακόμη τον λογαριασμό $provider.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count συνδεδεμένοι λογαριασμοί',
      one: '1 συνδεδεμένος λογαριασμός',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '⁨$externalUserId⁩ · αντιστοίχιση με email';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '⁨$externalUserId⁩ · συνδέθηκε με κωδικό';
  }

  @override
  String get chatUnlink => 'Αποσύνδεση';

  @override
  String get chatCustomizeBot => 'Προσαρμογή bot';

  @override
  String get chatCustomizeBotDescription =>
      'Μετονομάστε το bot, αλλάξτε τι λέει για τον εαυτό του ή μετονομάστε την εντολή κάθετου.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Το Control Center χρειάζεται token ρύθμισης εφαρμογής για επεξεργασία του bot. Επανασυνδεθείτε και συμπεριλάβετε ένα.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'Δημιουργία της εφαρμογής $provider';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Το Control Center μπορεί να δημιουργήσει την εφαρμογή $provider για εσάς, με τα σωστά δικαιώματα και συμβάντα ήδη ρυθμισμένα. Θα τελειώσετε στο $provider και μετά θα επικολλήσετε τα διαπιστευτήρια εδώ.';
  }

  @override
  String get chatCreateApp => 'Δημιουργία εφαρμογής';

  @override
  String get chatCreateAppCta => 'Δημιουργία εφαρμογής για μένα';

  @override
  String get chatAppNameLabel => 'Όνομα εφαρμογής';

  @override
  String get chatBotDisplayNameLabel =>
      'Όνομα bot (τι πληκτρολογούν τα μέλη μετά το @)';

  @override
  String get chatDescriptionLabel => 'Σύντομη περιγραφή';

  @override
  String get chatAgentDescriptionLabel => 'Τι λέει το bot ότι μπορεί να κάνει';

  @override
  String get chatCommandLabel => 'Εντολή κάθετου';

  @override
  String get chatDirectMessages => 'Άμεσα μηνύματα';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Επιτρέπει στα μέλη να συνομιλούν με το bot σε DM. Μπορεί να χρειάζεται επί πληρωμή πλάνο $provider.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return 'Το $provider δημιούργησε την εφαρμογή ⁨$appId⁩.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'Απομένουν μερικά βήματα και μόνο το $provider μπορεί να τα κάνει:';
  }

  @override
  String get chatStepAppToken => 'Δημιουργία token επιπέδου εφαρμογής';

  @override
  String get chatStepInstall => 'Εγκατάσταση της εφαρμογής';

  @override
  String get chatOpenAppSettings => 'Άνοιγμα ρυθμίσεων εφαρμογής';

  @override
  String get chatContinueToCredentials => 'Επικόλληση των διαπιστευτηρίων';

  @override
  String chatBotUpdated(String provider) {
    return 'Το bot ενημερώθηκε στο $provider.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return 'Το $provider άλλαξε τα δικαιώματα της εφαρμογής. Επανεγκαταστήστε την εφαρμογή για να ισχύσουν.';
  }

  @override
  String get chatReinstallApp => 'Επανεγκατάσταση εφαρμογής';

  @override
  String chatIconNotEditable(String provider) {
    return 'Το εικονίδιο του bot μπορεί να αλλάξει μόνο στις ρυθμίσεις εφαρμογής του ίδιου του $provider.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Μπορείτε επίσης να τη δημιουργήσετε στο $provider μόνοι σας — χωρίς token. Οι ρυθμίσεις παραπάνω ταξιδεύουν με τον σύνδεσμο.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'Δημιουργία στο $provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return 'Το $provider άνοιξε στο πρόγραμμα περιήγησής σας με αυτή τη ρύθμιση προ συμπληρωμένη. Δημιουργήστε την εφαρμογή εκεί, ολοκληρώστε αυτά τα βήματα και επιστρέψτε με τα token.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return 'Το $provider δεν αναφέρει ποια εφαρμογή δημιούργησε, οπότε η προσαρμογή του bot από εδώ χρειάζεται αργότερα token ρύθμισης εφαρμογής.';
  }

  @override
  String get chatStepCreateApp =>
      'Δημιουργία της εφαρμογής από την προ συμπληρωμένη ρύθμιση';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'Επιλέξτε χώρο εργασίας στο $provider και επιβεβαιώστε.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, με το εύρος connections:write.';

  @override
  String get chatStepInstallHint =>
      'Install app → αντιγράψτε το bot user OAuth token.';

  @override
  String get aboutAppVersion => 'Έκδοση εφαρμογής';

  @override
  String get aboutServerVersion => 'Συνδεδεμένος διακομιστής';

  @override
  String get aboutRpcCatalog => 'Κατάλογος RPC';

  @override
  String get aboutServerUnknown => 'Δεν αναφέρθηκε';

  @override
  String get serverStaleTitle =>
      'Ο ενσωματωμένος διακομιστής είναι παλαιότερος από αυτή την εφαρμογή';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'Ο τρέχων cc_server είναι ⁨$serverVersion⁩ ενώ αυτή η εφαρμογή είναι ⁨$appVersion⁩. Επανεκκινήστε την εφαρμογή ώστε να πάρει την πιο πρόσφατη ενσωματωμένη έκδοση διακομιστή.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'Ο συνδεδεμένος διακομιστής είναι παλαιότερος από αυτή την εφαρμογή';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'Ο συνδεδεμένος cc_server είναι ⁨$serverVersion⁩ ενώ αυτή η εφαρμογή είναι ⁨$appVersion⁩. Ενημερώστε τον διακομιστή και επανεκκινήστε τη διεργασία cc_server του.';
  }

  @override
  String get updateCheckButton => 'Έλεγχος ενημερώσεων';

  @override
  String get updateChecking => 'Έλεγχος ενημερώσεων…';

  @override
  String get updateUpToDate => 'Είστε ενημερωμένοι';

  @override
  String get updateDeferredBusy =>
      'Μια ενημέρωση είναι έτοιμη αλλά μια σύσκεψη ηχογραφείται — θα εμφανιστεί μετά το τέλος της.';

  @override
  String get updateOpenedReleasesPage =>
      'Άνοιξε η σελίδα εκδόσεων στο πρόγραμμα περιήγησής σας.';

  @override
  String get updateCheckFailed => 'Ο έλεγχος ενημερώσεων απέτυχε';

  @override
  String updateAvailableVersion(String version) {
    return 'Η έκδοση $version είναι διαθέσιμη.';
  }

  @override
  String get updateBannerTitle => 'Ένα νέο Control Center είναι διαθέσιμο';

  @override
  String get updateBannerRefresh => 'Ανανέωση';

  @override
  String get updateBlockedRecording =>
      'Η ανανέωση είναι σε παύση όσο ηχογραφείται μια σύσκεψη — θα φορτωθεί ξανά όταν τελειώσει.';

  @override
  String get settingsScopeYou => 'Εσείς';

  @override
  String get settingsScopeWorkspace => 'Χώρος εργασίας';

  @override
  String get settingsScopeServer => 'Διακομιστής';

  @override
  String get settingsProfile => 'Προφίλ και ταυτότητα';

  @override
  String get settingsYourDevices => 'Οι συσκευές σας';

  @override
  String get settingsWorkspaceGeneral => 'Γενικά';

  @override
  String get settingsServerConnection => 'Σύνδεση και κατάσταση';

  @override
  String get settingsModelProviders => 'Πάροχοι μοντέλων';

  @override
  String get settingsVoiceModels => 'Μοντέλα φωνής και συσκέψεων';

  @override
  String get settingsDiagnostics => 'Διαγνωστικά και απόρρητο';

  @override
  String get settingsAbout => 'Πληροφορίες';

  @override
  String get settingsProfileDescription =>
      'Το όνομα, το email και η ταυτότητα git σας σε αυτόν τον χώρο εργασίας. Η αλλαγή χώρου εργασίας αλλάζει αυτή την επικάλυψη· το όνομα χρήστη, η σύνδεση και οι συσκευές σας μένουν στον λογαριασμό σας στο Εσείς → Προφίλ.';

  @override
  String get settingsServerConnectionDescription =>
      'Με ποιον διακομιστή μιλά αυτός ο πελάτης και πώς κοινοποιείται αυτός ο διακομιστής (mDNS, σήραγγες, αναμετάδοση).';

  @override
  String get settingsAboutDescription => 'Ταυτότητα έκδοσης και ενημερώσεις.';

  @override
  String get settingsDiagnosticsDescription =>
      'Απομόνωση, ευρετηρίαση, συγχρονισμός, καταγραφή και αναφορά σφαλμάτων για αυτή την εγκατάσταση.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Πολιτικές και συμβάσεις που μοιράζονται όλοι σε αυτόν τον χώρο εργασίας.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Πρότυπα σημειώσεων και αποθηκευμένες φωνές για τις συσκέψεις αυτού του χώρου εργασίας.';

  @override
  String get settingsWorkspacePolicyLabel => 'Πολιτική χώρου εργασίας';

  @override
  String get settingsWorkspacePolicyDescription =>
      'Ισχύει για κάθε μέλος και κάθε πράκτορα σε αυτόν τον χώρο εργασίας.';

  @override
  String get settingsSecretGlobsLabel => 'Εξαιρέσεις διαδρομών μυστικών';

  @override
  String get settingsSecretGlobsHelp =>
      'Ένα glob ανά γραμμή. Αυτές οι διαδρομές κρύβονται από θεατές και επισκέπτες σε επιφάνειες με κώδικα, επιπλέον των ενσωματωμένων προεπιλογών.';

  @override
  String get settingsReviewConcurrencyLabel => 'Διασπορά ανασκόπησης';

  @override
  String get settingsReviewConcurrencyHelp =>
      'Πόσοι αναθεωρητές αποστέλλονται παράλληλα όταν δεν δίνεται ρητός αριθμός.';

  @override
  String get settingsReviewLevelLabel => 'Επίπεδο ανασκόπησης';

  @override
  String get settingsReviewLevelHelp =>
      'Πόσο βαθιά πάει η ανασκόπηση AI και πόσα από όσα βρίσκει αναφέρονται εξαρχής. Τίποτα δεν απορρίπτεται — ένα ελαφρύτερο επίπεδο ομαδοποιεί τα ήσσονα ευρήματα αντί να τα παραλείπει.';

  @override
  String get reviewLevelLight => 'Ελαφρύ';

  @override
  String get reviewLevelBalanced => 'Ισορροπημένο';

  @override
  String get reviewLevelThorough => 'Εξαντλητικό';

  @override
  String get reviewLevelLightHint =>
      'Ένας αναθεωρητής. Μόνο ό,τι έχει ουσιαστική σημασία αναφέρεται εξαρχής.';

  @override
  String get reviewLevelBalancedHint =>
      'Τρεις αναθεωρητές που καλύπτουν QA, αρχιτεκτονική και υλοποίηση.';

  @override
  String get reviewLevelThoroughHint =>
      'Προσθέτει ειδικούς ασφαλείας και απόδοσης και αναφέρει ό,τι βρέθηκε.';

  @override
  String get askAiReviewAtLevel => 'Ανασκόπηση σε διαφορετικό επίπεδο';

  @override
  String get reviewFindingResolve => 'Διορθώθηκε';

  @override
  String get reviewFindingResolveHint =>
      'Σημειώστε αυτό το εύρημα ως διορθωμένο. Σταματά να μετράει στην ανασκόπηση.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'Αναθεωρητής $number';
  }

  @override
  String get reviewFindingDismiss => 'Απόρριψη';

  @override
  String get reviewFindingDismissHint =>
      'Δεν είναι πραγματικό πρόβλημα. Οι αναθεωρητές σταματούν να επισημαίνουν αυτό το μοτίβο σε μελλοντικά PR.';

  @override
  String get reviewFindingReopen => 'Επανάνοιγμα';

  @override
  String get reviewFindingStatusUndoLabel => 'Κατάσταση ευρήματος';

  @override
  String get reviewFindingDismissTitle => 'Απόρριψη αυτού του ευρήματος';

  @override
  String get reviewFindingDismissReasonHint =>
      'Γιατί δεν ισχύει αυτό; Οι αναθεωρητές θα το διαβάσουν.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Δεν ήταν δυνατή η ενημέρωση του ευρήματος: ⁨$error⁩';
  }

  @override
  String get reviewStaleTitle => 'Αυτή η ανασκόπηση είναι παρωχημένη';

  @override
  String get reviewStaleBody =>
      'Το pull request έχει προχωρήσει από τότε που έτρεξε αυτή η ανασκόπηση. Τα ευρήματα μπορεί να δείχνουν σε κώδικα που δεν υπάρχει πλέον.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'Ανασκοπήθηκε στο ⁨$sha⁩';
  }

  @override
  String get reviewStaleRerun => 'Ανασκόπηση ξανά';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'Παρωχημένη ανασκόπηση στο #$prNumber';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return 'Το $title έχει νέα commit από την τελευταία ανασκόπησή του.';
  }

  @override
  String get reviewCategorySecurity => 'Ασφάλεια';

  @override
  String get reviewCategoryStability => 'Σταθερότητα';

  @override
  String get reviewCategoryDataIntegrity => 'Ακεραιότητα δεδομένων';

  @override
  String get reviewCategoryCorrectness => 'Ορθότητα';

  @override
  String get reviewCategoryPerformance => 'Απόδοση';

  @override
  String get reviewCategoryMaintainability => 'Συντηρησιμότητα';

  @override
  String get reviewEffortQuickWin => 'Γρήγορη νίκη';

  @override
  String get reviewEffortModerate => 'Μέτριο';

  @override
  String get reviewEffortHeavyLift => 'Βαρύ έργο';

  @override
  String get reviewProposedFix => 'Προτεινόμενη διόρθωση';

  @override
  String get reviewAiAgentPrompt => 'Προτροπή για πράκτορες AI';

  @override
  String get reviewCopyAiPrompt => 'Αντιγραφή προτροπής';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Μόνο οι διαχειριστές του χώρου εργασίας μπορούν να τα αλλάξουν.';

  @override
  String get settingsModelsTitle => 'Μοντέλα';

  @override
  String get settingsModelsDescription =>
      'Το μοντέλο και η προσπάθεια που παίρνει μια εκτέλεση όταν δεν ορίζεται κάποιο, και το μοντέλο που χρησιμοποιούν οι σύντομες εργασίες.';

  @override
  String get settingsModelsDefaultTitle => 'Προεπιλεγμένο μοντέλο';

  @override
  String get settingsModelsDefaultDescription =>
      'Οι συνομιλίες, οι κόμβοι pipeline και τα χρονοδιαγράμματα που δεν ορίζουν μοντέλο εκτελούνται με αυτό. Μια συνομιλία μπορεί να το αλλάξει ανά πάσα στιγμή.';

  @override
  String get settingsModelsDefaultUnset => 'Δεν έχει οριστεί';

  @override
  String get settingsModelsDefaultMissing =>
      'Χωρίς προεπιλογή, μια εκτέλεση που δεν ορίζει μοντέλο απορρίπτεται μέχρι να επιλεγεί κάποιο.';

  @override
  String get settingsModelsSmallTaskTitle => 'Μοντέλο για σύντομες εργασίες';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Οι τίτλοι, οι περιλήψεις και άλλες σύντομες εργασίες χρησιμοποιούν αυτό το μοντέλο. Το «Αυτόματο» επιλέγει γρήγορο μοντέλο από τον πάροχο του προεπιλεγμένου μοντέλου.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Αυτόματο';

  @override
  String get workspaceBudgetTitle => 'Μηνιαίος προϋπολογισμός';

  @override
  String get workspaceBudgetDescription =>
      'Το μέγιστο που επιτρέπεται να κοστίσουν οι εκτελέσεις αυτού του χώρου εργασίας σε έναν ημερολογιακό μήνα, με βάση την UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return '$spent δαπανήθηκαν από $limit αυτόν τον μήνα ($percent%)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return '$spent δαπανήθηκαν αυτόν τον μήνα. Δεν έχει οριστεί όριο.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Μηνιαίο όριο';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Εισαγάγετε ποσό μεγαλύτερο από μηδέν, έως $max.';
  }

  @override
  String get workspaceBudgetSave => 'Αποθήκευση ορίου';

  @override
  String get workspaceBudgetRemove => 'Κατάργηση ορίου';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Αναστολή εκτελέσεων χωρίς επιτήρηση στο όριο';

  @override
  String get workspaceBudgetHardStopDescription =>
      'Όταν η δαπάνη του μήνα φτάσει το όριο, οι εκτελέσεις που ξεκινούν χωρίς να πληκτρολογεί κανείς (χρονοδιαγράμματα, στόχοι, απαντήσεις σε pull requests, αναφορές από θυγατρικές συνομιλίες) περιμένουν έως 7 ημέρες για υψηλότερο όριο ή τον επόμενο μήνα, και οι πράκτορες δεν μπορούν να ξεκινήσουν θυγατρικές συνομιλίες. Οι εκτελέσεις που ήδη τρέχουν ολοκληρώνονται, και ένα μήνυμα που στέλνει άτομο εξακολουθεί να ξεκινά εκτέλεση. Όταν είναι κλειστό, το να φτάσει το όριο καταγράφει μόνο μια προειδοποίηση.';

  @override
  String get workspaceBudgetBlockedTitle => 'Έχει φτάσει το μηνιαίο όριο';

  @override
  String get workspaceBudgetBlockedBody =>
      'Οι εκτελέσεις χωρίς άτομο που τις ξεκινά περιμένουν και οι πράκτορες δεν μπορούν να ξεκινήσουν θυγατρικές συνομιλίες. Αυξήστε ή αφαιρέστε το όριο για να προχωρήσουν, ή περιμένετε τον επόμενο μήνα.';

  @override
  String get chatMyAccountsTitle => 'Συνδεδεμένοι λογαριασμοί συνομιλίας';

  @override
  String get settingsServerSso => 'Ενιαία σύνδεση';

  @override
  String get settingsServerSsoDescription =>
      'Σύνδεση SAML και OpenID Connect με παροχή χρηστών';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'Οι χρήστες μπορούν να συνδεθούν με αυτόν τον πάροχο';

  @override
  String get ssoEnabledDescriptionOn =>
      'Η σύνδεση είναι ζωντανή για αυτόν τον πάροχο';

  @override
  String get ssoIdpMetadataLabel => 'XML μεταδεδομένων IdP';

  @override
  String get ssoIdpMetadataHint =>
      'επικολλήστε το XML EntityDescriptor του IdP';

  @override
  String get ssoEmailAttributeLabel => 'Χαρακτηριστικό email';

  @override
  String get ssoDisplayNameAttributeLabel =>
      'Χαρακτηριστικό εμφανιζόμενου ονόματος';

  @override
  String get ssoGroupsAttributeLabel => 'Χαρακτηριστικό ομάδων';

  @override
  String get ssoIssuerLabel => 'URL εκδότη';

  @override
  String get ssoClientIdLabel => 'Client ID';

  @override
  String get ssoGroupsClaimLabel => 'Διεκδίκηση ομάδων';

  @override
  String get ssoAutoMemberLabel =>
      'Προσθήκη χρηστών σε κάθε χώρο εργασίας στην πρώτη σύνδεση';

  @override
  String get ssoAutoMemberDescription =>
      'Απενεργοποιήστε για να απαιτείται πρόσκληση ανά χώρο εργασίας';

  @override
  String get ssoAllowJitLabel => 'Παροχή άγνωστων χρηστών στην πρώτη σύνδεση';

  @override
  String get ssoAllowJitDescription =>
      'Απενεργοποιήστε για απόρριψη χρηστών χωρίς υπάρχοντα λογαριασμό';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'Αποδοχή μη ζητηθείσας (IdP-initiated) σύνδεσης';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Αυστηρά για πύλες IdP που εκκινούν εφαρμογές απευθείας';

  @override
  String get ssoWantResponseSignedLabel =>
      'Απαίτηση υπογεγραμμένου φακέλου απάντησης';

  @override
  String get ssoWantResponseSignedDescription =>
      'Οι υπογραφές assertion απαιτούνται πάντα';

  @override
  String get ssoTestConnectionButton => 'Δοκιμή σύνδεσης';

  @override
  String get ssoTestConnectionOk => 'Η σύνδεση λειτουργεί:';

  @override
  String get ssoCopySpMetadata => 'Αντιγραφή μεταδεδομένων SP';

  @override
  String get ssoCopySpMetadataDone =>
      'Τα μεταδεδομένα SP αντιγράφηκαν στο πρόχειρο';

  @override
  String get ssoSavedToast => 'Οι ρυθμίσεις ενιαίας σύνδεσης αποθηκεύτηκαν';

  @override
  String get ssoUnavailable =>
      'Αυτός ο διακομιστής δεν εκθέτει ρυθμίσεις ενιαίας σύνδεσης. Ενημερώστε το δυαδικό του διακομιστή και δοκιμάστε ξανά.';

  @override
  String get ssoScimCardTitle => 'Παροχή χρηστών (SCIM)';

  @override
  String get ssoScimDescription =>
      'Στρέψτε τον σύνδεσμο SCIM του παρόχου ταυτότητας στο παρακάτω endpoint με bearer token. Η αποπαροχή ανακαλεί συνεδρίες και πρόσβαση χώρου εργασίας μέσα σε δευτερόλεπτα. Ο διακομιστής πρέπει να είναι προσβάσιμος από το IdP (σήραγγα ή δημόσιο URL).';

  @override
  String get ssoScimEndpoint => 'Endpoint SCIM';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Ορίστε πρώτα το δημόσιο URL του διακομιστή ή ενεργοποιήστε σήραγγα';

  @override
  String get ssoScimRegenerate => 'Αναγέννηση token';

  @override
  String get ssoScimRegenerateConfirm =>
      'Δημιουργία νέου bearer token SCIM; Το προηγούμενο token σταματά αμέσως να λειτουργεί.';

  @override
  String get ssoScimTokenTitle => 'Bearer token';

  @override
  String get ssoScimTokenPresent => 'Έχει ρυθμιστεί token';

  @override
  String get ssoScimTokenAbsent =>
      'Δεν υπάρχει ακόμη token — δημιουργήστε ένα για ενεργοποίηση SCIM';

  @override
  String get ssoScimTokenOnce => 'Token SCIM (εμφανίζεται μία φορά)';

  @override
  String ssoSignInWith(String provider) {
    return 'Σύνδεση με $provider';
  }

  @override
  String get ssoOpensBrowser =>
      'Ανοίγει το πρόγραμμα περιήγησής σας για ολοκλήρωση της σύνδεσης';

  @override
  String get ssoWaitingForBrowser =>
      'Αναμονή ολοκλήρωσης της σύνδεσης στο πρόγραμμα περιήγησης…';

  @override
  String get ssoBrowserOpenFailed =>
      'Δεν ήταν δυνατό το άνοιγμα του προγράμματος περιήγησης για ενιαία σύνδεση';

  @override
  String get ssoUseManualPairing =>
      'Σύνδεση με πρόσκληση ή κλειδί σύζευξης αντ\' αυτού';

  @override
  String get ssoHideManualPairing => 'Απόκρυψη χειροκίνητης σύζευξης';

  @override
  String get ssoClientIdHint =>
      'Δημόσιος πελάτης (PKCE) — δεν χρειάζεται μυστικό';

  @override
  String get ssoClientSecretLabel => 'Μυστικό πελάτη (προαιρετικό)';

  @override
  String get ssoClientSecretHintUnset =>
      'Χρειάζεται μόνο για εμπιστευτικούς πελάτες IdP';

  @override
  String get ssoClientSecretHintSet =>
      'Έχει αποθηκευτεί μυστικό — αφήστε κενό για να το κρατήσετε';

  @override
  String get ssoPairingToggle =>
      'Να επιτρέπεται χειροκίνητη σύζευξη (κωδικοί πρόσκλησης και κλειδιά σύζευξης)';

  @override
  String get ssoPairingToggleDescription =>
      'Απενεργοποιήστε για να γίνεται η ένταξη μόνο μέσω ενιαίας σύνδεσης — οι νέες συσκευές φτάνουν μέσω συνδέσεων SSO· οι υπάρχουσες συσκευές συνεχίζουν να λειτουργούν';

  @override
  String get ssoPairConfirmTitle => 'Σύνδεση στον διακομιστή;';

  @override
  String ssoPairConfirmBody(String server) {
    return 'Έφτασε διαπιστευτήριο σύνδεσης για το ⁨$server⁩, αλλά δεν ξεκίνησε σύνδεση από αυτή την εφαρμογή. Σύνδεση σε αυτόν τον διακομιστή;';
  }

  @override
  String get ssoPairConfirmConnect => 'Σύνδεση';

  @override
  String get ssoPairConfirmCancel => 'Παράβλεψη';

  @override
  String get forgeConnections => 'Φιλοξενία κώδικα';

  @override
  String get connect => 'Σύνδεση';

  @override
  String get disconnect => 'Αποσύνδεση';

  @override
  String get notConnected => 'Δεν έχει συνδεθεί';

  @override
  String get checkingConnection => 'Έλεγχος σύνδεσης…';

  @override
  String forgeTokenTitle(String forge) {
    return 'Token $forge';
  }

  @override
  String get settingsAudio => 'Ήχος';

  @override
  String get settingsAudioDescription =>
      'Μικρόφωνο, υπαγόρευση, ανίχνευση συσκέψεων και έξοδος ηχοτοπίου.';

  @override
  String get audioDevicesSection => 'Συσκευές ήχου';

  @override
  String get inputProfileSection => 'Προφίλ εισόδου';

  @override
  String get inputProfileVoiceIsolation => 'Απομόνωση φωνής';

  @override
  String get inputProfileVoiceIsolationHint =>
      'Η φωνή σας στο προσκήνιο. Η μουσική, τα βίντεο και άλλοι ήχοι γύρω σας μειώνονται πριν από την απομαγνητοφώνηση υπαγορεύσεων και συσκέψεων.';

  @override
  String get inputProfileStudio => 'Studio';

  @override
  String get inputProfileStudioHint =>
      'Το μικρόφωνο όπως είναι, χωρίς επεξεργασία. Για ήσυχο χώρο ή μικρόφωνο που ήδη καθαρίζει μόνο του τον ήχο του.';

  @override
  String get inputProfileCustom => 'Προσαρμοσμένο';

  @override
  String get inputProfileCustomHint => 'Επιλέξτε εσείς την επεξεργασία.';

  @override
  String get inputProfileEchoCancellation => 'Ακύρωση ηχούς';

  @override
  String get inputProfileEchoCancellationHint =>
      'Αφαιρεί από το μικρόφωνο ό,τι παίζει αυτός ο υπολογιστής, ώστε ένα βίντεο ή μια κλήση να μην καταγράφεται ως εσείς.';

  @override
  String get inputProfileNoiseSuppression => 'Καταστολή θορύβου';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Μειώνει τους ήχους που δεν είναι η φωνή σας πριν από την απομαγνητοφώνηση.';

  @override
  String get voiceInputBehaviorSection => 'Υπαγόρευση και συσκέψεις';

  @override
  String get audioOutputDeviceTitle => 'Συσκευή εξόδου';

  @override
  String get audioOutputDefaultHint =>
      'Όλος ο ήχος της εφαρμογής παίζει μέσω της προεπιλεγμένης εξόδου συστήματος.';

  @override
  String get audioOutputGone =>
      'Η επιλεγμένη συσκευή εξόδου δεν είναι πλέον συνδεδεμένη — χρησιμοποιείται η προεπιλογή συστήματος μέχρι να επιλέξετε άλλη.';

  @override
  String get reviewHubIntroBody =>
      'Οι πράκτορες αναλύουν το diff, χαρτογραφούν τις περιοχές αλλαγής και καταλήγουν σε κοινή ετυμηγορία.';

  @override
  String get reviewHubAlreadyRunning =>
      'Μια ανασκόπηση εκτελείται ήδη για αυτό το pull request';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Από την τελευταία ανασκόπηση: $resolved επιλύθηκαν · $added νέα · $open ακόμη ανοιχτά';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Προηγουμένως ανασκοπήθηκε στο ⁨$sha⁩';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'Αποστολή $count ευρημάτων σε πράκτορα';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'Αποστολή $count επιλεγμένων σε πράκτορα';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'Σχόλιο σε $count επιλεγμένα';
  }

  @override
  String get webConnectStayConnected =>
      'Να παραμένει συνδεδεμένο σε αυτή τη συσκευή';

  @override
  String get webConnectStayConnectedDetail =>
      'Να παραμένει συνδεδεμένο σε αυτή τη συσκευή (αποθηκεύει το κλειδί σε αυτό το πρόγραμμα περιήγησης)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Αποτυχία δημιουργίας χώρου εργασίας: ⁨$error⁩';
  }

  @override
  String committedRelative(String relative) {
    return 'commit $relative';
  }

  @override
  String get newConversation => 'Νέα συνομιλία';

  @override
  String get untitledConversation => 'Συνομιλία χωρίς τίτλο';

  @override
  String get conversationTitleOptionalHint =>
      'Προαιρετικό — αφήστε κενό και το μοντέλο τίτλων το ονομάζει αυτόματα';

  @override
  String get contentSynthesizerUnavailable =>
      'Ο πράκτορας Content synthesizer λείπει ή δεν έχει runner που λειτουργεί';

  @override
  String get conversationTitleGenerate => 'Δημιουργία';

  @override
  String get conversationTitleNoMessages =>
      'Στείλτε πρώτα ένα μήνυμα. Ο τίτλος δημιουργείται από αυτό.';

  @override
  String get conversationTitleGenerateFailed =>
      'Δεν ήταν δυνατή η δημιουργία τίτλου. Δοκιμάστε ξανά.';

  @override
  String get startThread => 'Έναρξη νήματος';

  @override
  String get deleteSpaceConfirm =>
      'Διαγραφή αυτού του χώρου; Όλα τα μηνύματα θα χαθούν.';

  @override
  String threadTabTitle(String title) {
    return 'Νήμα: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count απαντήσεις',
      one: '1 απάντηση',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'Τελευταία απάντηση $time';
  }

  @override
  String get signInAgain => 'Σύνδεση ξανά';

  @override
  String get forgeSignInBannerTitle =>
      'Η φιλοξενία κώδικα δεν είναι συνδεδεμένη σε αυτόν τον χώρο εργασίας';

  @override
  String get forgeSignInBannerBody =>
      'Μια σύνδεση έληξε ή ανακλήθηκε, ή αυτός ο χώρος εργασίας χρησιμοποιεί δικό του GitHub App. Τα pull request, οι αξιολογήσεις και ο συγχρονισμός αποθετηρίων έχουν παυθεί μέχρι να συνδεθείτε.';

  @override
  String get forgeSignInBannerAction => 'Σύνδεση';

  @override
  String get ticketing => 'Εισιτήρια';

  @override
  String get ticketingProviderHelp =>
      'Πού ζουν τα εισιτήριά σας. Το τοπικό τα κρατά στο Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (σύντομα)';
  }

  @override
  String get ticketProviderLocal => 'Τοπικό';

  @override
  String get providerApps => 'Εφαρμογές παρόχων';

  @override
  String get providerAppsDescription =>
      'Εφαρμογές που καταχώρισε ο ίδιος αυτός ο διακομιστής σε κάθε πάροχο. Οι χρήστες συνδέονται μέσω αυτών, και οι εργασίες παρασκηνίου όπως webhooks, polling και συγχρονισμός εκτελούνται σε αυτές, ποτέ στη σύνδεση ενός ατόμου.';

  @override
  String get providerAppId => 'ID εφαρμογής';

  @override
  String get providerPrivateKey => 'Ιδιωτικό κλειδί';

  @override
  String get providerClientId => 'Client id';

  @override
  String get providerClientSecret => 'Μυστικό πελάτη';

  @override
  String get providerCallbackUrl => 'URL επιστροφής';

  @override
  String get providerAppFullyConfigured =>
      'Ο διακομιστής μπορεί να ενεργεί ως ο εαυτός του και οι άνθρωποι μπορούν να συνδεθούν.';

  @override
  String get providerAppServerOnly =>
      'Ο διακομιστής μπορεί να ενεργεί ως ο εαυτός του. Προσθέστε client id και μυστικό για να μπορούν οι άνθρωποι να συνδεθούν.';

  @override
  String get providerAppSignInOnly =>
      'Οι άνθρωποι μπορούν να συνδεθούν. Η εργασία παρασκηνίου πέφτει στα διαπιστευτήριά τους.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'Τα διαπιστευτήρια λειτουργούν. Εγκατεστημένα σε: ⁨$accounts⁩';
  }

  @override
  String get couldNotOpenBrowser =>
      'Δεν ήταν δυνατό το άνοιγμα προγράμματος περιήγησης. Αντιγράψτε τον σύνδεσμο και ολοκληρώστε τη σύνδεση μόνοι σας.';

  @override
  String get contextUsage => 'Χρήση συμφραζομένων';

  @override
  String get contextUsageFull => 'γεμάτο';

  @override
  String get contextUsageTokens => 'token';

  @override
  String get contextSeeMore => 'Δείτε περισσότερα';

  @override
  String get contextSegmentSystemPrompt => 'Προτροπή συστήματος';

  @override
  String get contextSegmentRules => 'Κανόνες';

  @override
  String get contextSegmentSkills => 'Δεξιότητες';

  @override
  String get contextSegmentToolDefinitions => 'Ορισμοί εργαλείων';

  @override
  String get contextSegmentMcpTools => 'MCP και δυναμικά εργαλεία';

  @override
  String get contextSegmentDeferredTools => 'Εργαλεία κατ\' απαίτηση';

  @override
  String get contextSegmentSubagents => 'Θυγατρικές συνομιλίες';

  @override
  String get contextSegmentMemory => 'Μνήμη';

  @override
  String get contextSegmentConversation => 'Συνομιλία';

  @override
  String get contextSegmentRunner =>
      'Οδηγίες εκτελεστή, εργαλεία και εργασία γύρου';

  @override
  String get contextUsageMeasured =>
      'Αναφέρθηκε από την τελευταία κλήση του μοντέλου';

  @override
  String get contextUsageEstimated =>
      'Εκτίμηση μέχρι μια εκτέλεση να αναφέρει χρήση';

  @override
  String get contextExplorerTitle => 'Συμφραζόμενα';

  @override
  String get contextExplorerEverything => 'Όλα';

  @override
  String get contextExplorerSelectPart =>
      'Επιλέξτε ένα μέρος για να επιθεωρήσετε το περιεχόμενό του';

  @override
  String get contextExplorerUnavailable =>
      'Η ανάλυση συμφραζομένων δεν είναι διαθέσιμη';

  @override
  String get contextRetry => 'Επανάληψη';

  @override
  String get settingsFieldOptional => 'Προαιρετικό';

  @override
  String get settingsFilterHint => 'Φιλτράρισμα αυτής της λίστας';

  @override
  String get settingsValueNotAvailable => 'Δεν είναι ακόμη διαθέσιμο';

  @override
  String get settingsNoEntriesYet => 'Δεν υπάρχει τίποτα ακόμη';

  @override
  String get settingsChangedBadge => 'Άλλαξε';

  @override
  String get ssoConnectionCardDescription =>
      'Επιλέξτε πώς συνδέονται οι άνθρωποι σε αυτόν τον διακομιστή και ενεργοποιήστε αυτή τη σύνδεση.';

  @override
  String get ssoUseSamlForSignIn => 'Χρήση SAML για σύνδεση';

  @override
  String get ssoUseOidcForSignIn => 'Χρήση OpenID Connect για σύνδεση';

  @override
  String get ssoSaveConnection => 'Αποθήκευση σύνδεσης';

  @override
  String get ssoStateLive => 'Ζωντανά';

  @override
  String get ssoStateConfiguredOff => 'Ρυθμισμένο, ανενεργό';

  @override
  String get ssoStateOnIncomplete => 'Ενεργό, ημιτελές';

  @override
  String get ssoStateActive => 'Ενεργό';

  @override
  String get ssoStateAllowed => 'Επιτρέπεται';

  @override
  String get ssoStateNoToken => 'Χωρίς token';

  @override
  String get ssoSummaryDirectorySync => 'Συγχρονισμός καταλόγου';

  @override
  String get ssoSummaryManualPairing => 'Χειροκίνητη σύζευξη';

  @override
  String get ssoNoMethodLiveNote =>
      'Καμία μέθοδος σύνδεσης δεν είναι ζωντανή. Οι νέες συσκευές εντάσσονται με πρόσκληση ή κλειδί σύζευξης μέχρι να ρυθμίσετε μια σύνδεση και να την ενεργοποιήσετε.';

  @override
  String get ssoMethodSamlBlurb =>
      'Για παρόχους ταυτότητας που μιλούν SAML 2.0, όπως Okta, Entra ID ή Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'Για παρόχους ταυτότητας που μιλούν OpenID Connect. Συνήθως η απλούστερη από τις δύο στη ρύθμιση.';

  @override
  String get ssoGroupIdentityProvider => 'Πάροχος ταυτότητας';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'Από πού έρχονται τα assertion και πώς τα επαληθεύει αυτός ο διακομιστής.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Ποιον εκδότη εμπιστεύεται αυτός ο διακομιστής και ως ποιον πελάτη αυθεντικοποιείται.';

  @override
  String get ssoSpEntityIdShortLabel => 'SP entity ID';

  @override
  String get ssoSpEntityIdDescription =>
      'Αφήστε κενό για να προκύψει από το URL του διακομιστή.';

  @override
  String get ssoIssuerDescription =>
      'Το βασικό URL που εξυπηρετεί το έγγραφο ανακάλυψης του παρόχου.';

  @override
  String get ssoSecretStored => 'Αποθηκευμένο';

  @override
  String get ssoGroupHandoff => 'Τι χρειάζεται ο πάροχος ταυτότητας';

  @override
  String get ssoGroupHandoffDescription =>
      'Επικολλήστε τα στην εφαρμογή που δημιουργήσατε στον πάροχό σας.';

  @override
  String get ssoOriginUnknownTitle =>
      'Αυτός ο διακομιστής δεν γνωρίζει το δημόσιο URL του';

  @override
  String get ssoOriginUnknownBody =>
      'Τα URL σύνδεσης και επιστροφής χτίζονται από αυτό, οπότε ο πάροχός σας δεν μπορεί να φτάσει αυτόν τον διακομιστή μέχρι να οριστεί ένα. Προσθέστε δημόσιο URL ή ενεργοποιήστε σήραγγα στο Διακομιστής → Σύνδεση.';

  @override
  String get ssoAcsUrlLabel => 'URL υπηρεσίας κατανάλωσης assertion (ACS)';

  @override
  String get ssoAcsUrlDescription =>
      'Πού δημοσιεύει ο πάροχός σας το υπογεγραμμένο assertion.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'Entity ID παρόχου υπηρεσίας';

  @override
  String get ssoMetadataUrlLabel => 'URL μεταδεδομένων SP';

  @override
  String get ssoMetadataUrlDescription =>
      'Οι πάροχοι που εισάγουν μεταδεδομένα μπορούν να τα ανακτήσουν από εδώ αντ\' αυτού.';

  @override
  String get ssoRedirectUriLabel => 'URI ανακατεύθυνσης';

  @override
  String get ssoRedirectUriDescription =>
      'Προσθέστε αυτό στα επιτρεπόμενα URI ανακατεύθυνσης της εφαρμογής του παρόχου σας.';

  @override
  String get ssoSignInUrlLabel => 'URL σύνδεσης';

  @override
  String get ssoSignInUrlDescription =>
      'Στείλτε τους ανθρώπους εδώ για έναρξη σύνδεσης ενιαίας σύνδεσης.';

  @override
  String get ssoGroupAttributeMapping => 'Αντιστοίχιση χαρακτηριστικών';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Ποια διεκδίκηση μεταφέρει κάθε πεδίο. Κρατήστε τις προεπιλογές εκτός αν ο πάροχός σας τις μετονομάζει.';

  @override
  String get ssoGroupAccess => 'Πρόσβαση και ρόλοι';

  @override
  String get ssoGroupAccessDescription =>
      'Τι επιτρέπεται σε κάποιον που συνδέεται επιτυχώς.';

  @override
  String get ssoDefaultRoleShortLabel => 'Προεπιλεγμένος ρόλος';

  @override
  String get ssoDefaultRoleDescription =>
      'Δίνεται σε όποιον οι ομάδες του δεν ταιριάζουν με καμία αντιστοίχιση παρακάτω.';

  @override
  String get ssoRoleMapShortLabel => 'Αντιστοίχιση ομάδας σε ρόλο';

  @override
  String get ssoRoleMapDescription =>
      'Η πρώτη ομάδα που ταιριάζει κερδίζει. Ο ιδιοκτήτης δεν μπορεί να χορηγηθεί με αυτόν τον τρόπο.';

  @override
  String get ssoRoleMapGroupHint => 'Όνομα ομάδας από τον πάροχό σας';

  @override
  String get ssoRoleMapAdd => 'Προσθήκη αντιστοίχισης';

  @override
  String get ssoRoleMapEmpty =>
      'Χωρίς αντιστοιχίσεις — όλοι παίρνουν τον προεπιλεγμένο ρόλο.';

  @override
  String get ssoClockSkewShortLabel => 'Απόκλιση ρολογιού';

  @override
  String get ssoClockSkewDescription =>
      'Δευτερόλεπτα ανοχής στα χρονοσήματα assertion. Το 90 ταιριάζει στους περισσότερους παρόχους.';

  @override
  String get ssoScimGenerate => 'Δημιουργία token';

  @override
  String get ssoScimTokenOnceBody =>
      'Αντιγράφηκε στο πρόχειρό σας. Εμφανίζεται μία φορά και δεν μπορεί να ανακτηθεί, οπότε επικολλήστε το στον πάροχό σας τώρα.';

  @override
  String get ssoPairingCardTitle => 'Χειροκίνητη σύζευξη';

  @override
  String get ssoPairingCardDescription =>
      'Ο άλλος τρόπος σε αυτόν τον διακομιστή: κωδικοί πρόσκλησης και κλειδιά σύζευξης, για συσκευές που δεν περνούν από ενιαία σύνδεση.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count από $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'Κανένας πάροχος δεν είναι συνδεδεμένος, οπότε ο ενσωματωμένος χρόνος εκτέλεσης πρακτόρων δεν έχει πού να τρέξει. Προσθέστε ένα κλειδί API ή συνδεθείτε σε έναν παρακάτω.';

  @override
  String get providersFilterHint => 'Φιλτράρισμα παρόχων';

  @override
  String get providersNoneMatch => 'Τίποτα δεν ταιριάζει με αυτό το φίλτρο';

  @override
  String get providerDeniedHereTitle =>
      'Απορρίφθηκε σε αυτόν τον χώρο εργασίας';

  @override
  String get providerDeniedHereBody =>
      'Οι πράκτορες εδώ δεν μπορούν να χρησιμοποιήσουν αυτόν τον πάροχο, παρότι είναι συνδεδεμένος. Οι άλλοι χώροι εργασίας δεν επηρεάζονται.';

  @override
  String get providerNeedsSignIn =>
      'Συνδεθείτε για να χρησιμοποιήσετε αυτόν τον πάροχο';

  @override
  String get providerNeedsApiKey =>
      'Προσθέστε ένα κλειδί API για να χρησιμοποιήσετε αυτόν τον πάροχο';

  @override
  String get providerApiKeyLabel => 'Κλειδί API';

  @override
  String get providerGenerationDefaults => 'Προεπιλογές παρόχου';

  @override
  String get providerNoModelsYet =>
      'Δεν έχουν αναφερθεί ακόμη μοντέλα. Συνδέστε τον πάροχο και μετά συγχρονίστε.';

  @override
  String get providerModelsFilterHint => 'Φιλτράρισμα μοντέλων';

  @override
  String get adaptersNoneReadyNote =>
      'Κανένα από τα καταλογογραφημένα CLI εκτελεστών δεν βρέθηκε σε αυτό το μηχάνημα. Εγκαταστήστε ένα και μετά ανανεώστε.';

  @override
  String get adaptersFilterHint => 'Φιλτράρισμα εκτελεστών';

  @override
  String get adaptersLaunchGroup => 'Εκκίνηση';

  @override
  String get adaptersLaunchGroupDescription =>
      'Τι δίνεται σε αυτόν τον εκτελεστή όταν τον ξεκινά ένας πράκτορας. Ορίστε τα πριν την εγκατάσταση του CLI αν θέλετε.';

  @override
  String get adaptersEnvNone => 'Κανένα ορισμένο';

  @override
  String adaptersEnvCount(int count) {
    return '$count ορισμένα';
  }

  @override
  String get adapterArgumentsDescription =>
      'Προσαρτώνται στη γραμμή εντολών του εκτελεστή σε κάθε εκκίνηση.';

  @override
  String get settingsStateFailed => 'Απέτυχε';

  @override
  String get providerAppsGroupServer => 'Ενέργεια ως διακομιστής';

  @override
  String get providerAppsGroupServerDescription =>
      'Χρησιμοποιείται από χώρους εργασίας που ακολουθούν τις εφαρμογές σύνδεσης αυτού του διακομιστή. Ένας χώρος εργασίας με δικές του εφαρμογές ρυθμίζει τη δική του εφαρμογή στο Χώρος εργασίας → Ενσωματώσεις.';

  @override
  String get providerAppsGroupPrConversations => 'Συνομιλίες pull request';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'Πώς μπορούν οι προγραμματιστές να επικοινωνούν με αυτόν τον διακομιστή στο GitHub σε χώρους εργασίας που τον ακολουθούν. Ένας χώρος εργασίας με δικές του εφαρμογές έχει δικό του bot στο Χώρος εργασίας → Ενσωματώσεις. Λειτουργεί χωρίς webhook ή δημόσια διεύθυνση, καθώς ο διακομιστής κάνει έρευνα μόνος του.';

  @override
  String get providerAppBotLogin => 'Σύνδεση bot';

  @override
  String get providerAppBotLoginEmpty =>
      'Δοκιμάστε τη σύνδεση για επίλυση της σύνδεσης bot.';

  @override
  String get providerAppAskOnGitHub => 'Ερώτηση στο GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'Αναφέρετε τη σύνδεση bot παραπάνω σε σχόλιο pull request — το επίθημα [bot] είναι προαιρετικό — για αίτημα ανασκόπησης ή ερώτηση, απαντήστε μέσα στα νήματα ανασκόπησής του ή προσθέστε την ετικέτα `ai-review` για αίτημα ανασκόπησης.';

  @override
  String get providerAppsGroupSignIn => 'Σύνδεση ανθρώπων';

  @override
  String get providerAppsGroupSignInDescription =>
      'Επιτρέπει σε κάθε μέλος να συνδέσει τον δικό του λογαριασμό και να πάρει δικό του διαπιστευτήριο.';

  @override
  String get providerAppCapActsAsServer => 'Ενεργεί ως διακομιστής';

  @override
  String get providerAppCapSignsIn => 'Συνδέει ανθρώπους';

  @override
  String get portLabel => 'Θύρα';

  @override
  String get mcpBridgedToolsLabel => 'Εργαλεία';

  @override
  String get guardrailFamilyFiles => 'Αρχεία';

  @override
  String get guardrailFamilyGit => 'Git και pull request';

  @override
  String get guardrailFamilyMachine => 'Μηχάνημα και δίκτυο';

  @override
  String get guardrailFamilyControl => 'Μυστικά και χώρος εργασίας';

  @override
  String get guardrailScopeFieldLabel => 'Επεξεργασία κανόνων για';

  @override
  String get guardrailScopeFieldDescription =>
      'Ένα στενότερο εύρος κερδίζει έναντι ενός ευρύτερου. Οι κανόνες που ορίζονται εδώ ισχύουν επιπλέον όσων κληρονομούνται.';

  @override
  String get guardrailClearAllHere => 'Εκκαθάριση όλων';

  @override
  String get guardrailFamilyCommands => 'Εντολές';

  @override
  String get guardrailStandingApproval => 'Προσωρινή έγκριση';

  @override
  String guardrailEntryAllow(String what) {
    return 'Επιτρέπεται: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Ερώτηση πρώτα: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Απορρίπτεται: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'κλάδοι $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'διαδρομές $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'κεντρικοί υπολογιστές $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'εντολές $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'εργαλεία $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'εντολές που αρχίζουν από $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'το πολύ $count ταυτόχρονα';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'το πολύ $amount σεντ';
  }

  @override
  String get guardrailCoversEverything => 'κάθε ενέργεια αυτού του είδους';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'από $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'λήγει $time';
  }

  @override
  String get guardrailEntryNoEnd => 'έως ανάκληση';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'Ανάκληση: $entry';
  }

  @override
  String get guardrailRevokeFailed =>
      'Δεν ήταν δυνατή η ανάκληση. Δοκιμάστε ξανά.';

  @override
  String get guardrailEntryInactive =>
      'χωρίς ισχύ όσο η ενέργεια είναι σε Απόρριψη';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Επιτρέπεται σε $count περιπτώσεις που αναφέρονται παρακάτω',
      one: 'Επιτρέπεται σε 1 περίπτωση που αναφέρεται παρακάτω',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count προσωρινές εγκρίσεις για ολόκληρο τον χώρο εργασίας ισχύουν και εδώ.',
      one: '1 προσωρινή έγκριση για ολόκληρο τον χώρο εργασίας ισχύει και εδώ.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count προσωρινές εγκρίσεις έχουν οριστεί για μεμονωμένους χώρους ή πράκτορες. Επιλέξτε «Χώρος» ή «Πράκτορας» από πάνω για να τις δείτε.',
      one:
          '1 προσωρινή έγκριση έχει οριστεί για έναν χώρο ή πράκτορα. Επιλέξτε «Χώρος» ή «Πράκτορας» από πάνω για να τη δείτε.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Sandboxing';

  @override
  String get sandboxingCardDescription =>
      'Αν η εργασία του πράκτορα τρέχει απομονωμένη από αυτόν τον κεντρικό υπολογιστή και τι μπορεί ακόμη να φτάσει ένας απομονωμένος πράκτορας.';

  @override
  String get sandboxBackendNoneActive =>
      'Κεντρικός υπολογιστής, χωρίς απομόνωση';

  @override
  String get sandboxSummaryHost => 'Κεντρικός υπολογιστής';

  @override
  String get sandboxGroupIsolation => 'Απομόνωση';

  @override
  String get sandboxGroupIsolationDescription =>
      'Πού συμβαίνουν πραγματικά οι διεργασίες και οι εγγραφές αρχείων ενός πράκτορα.';

  @override
  String get sandboxGroupAgentActions => 'Τι επιτρέπεται στους πράκτορες';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'Το αν το push, το άνοιγμα pull request και η πρόσβαση στο δίκτυο επιτρέπονται, απαιτούν ερώτηση ή απορρίπτονται ορίζεται στα δικαιώματα πρακτόρων.';

  @override
  String get sandboxBackendFieldDescription =>
      'Το αυτόματο επιλέγει το ισχυρότερο που υποστηρίζει αυτός ο κεντρικός υπολογιστής. Καρφιτσώστε ένα για να μην αλλάζει από κάτω σας.';

  @override
  String get sandboxSummaryInForce => 'Σε ισχύ';

  @override
  String get rigsInstallHintLabel => 'Πώς να το εγκαταστήσετε';

  @override
  String get rigsStarting => 'Εκκίνηση';

  @override
  String get rigsResidentMemory => 'Μνήμη κατοίκου';

  @override
  String get notInstalledLabel => 'Δεν έχει εγκατασταθεί';

  @override
  String ssoOtherKindUnsaved(String method) {
    return 'Το $method έχει μη αποθηκευμένες αλλαγές';
  }

  @override
  String get collapseComment => 'Σύμπτυξη σχολίου';

  @override
  String get expandComment => 'Ανάπτυξη σχολίου';

  @override
  String get suggestedChange => 'Προτεινόμενη αλλαγή';

  @override
  String get emptyComment => 'Κενό σχόλιο';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count απαντήσεις',
      one: '1 απάντηση',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count μη επιλυμένες συνομιλίες',
      one: '1 μη επιλυμένη συνομιλία',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'Ανασκόπηση σε εκκρεμότητα';

  @override
  String failedToResolveConversation(String error) {
    return 'Δεν ήταν δυνατή η ενημέρωση της συνομιλίας: ⁨$error⁩';
  }

  @override
  String get addSingleComment => 'Προσθήκη μεμονωμένου σχολίου';

  @override
  String get addToReview => 'Προσθήκη στην ανασκόπηση';

  @override
  String get startAReview => 'Έναρξη ανασκόπησης';

  @override
  String get commentModeAgent => 'Πράκτορας';

  @override
  String get commentModeComment => 'Σχόλιο';

  @override
  String get commentModeReview => 'Ανασκόπηση';

  @override
  String get commentDestination => 'Προορισμός σχολίου';

  @override
  String get commentHintAgent => 'Αποστολή σε πράκτορα…';

  @override
  String get commentHintReview => 'Προσθήκη στην ανασκόπηση…';

  @override
  String get reviewNeedsABody =>
      'Γράψτε πρώτα μια περίληψη ή ουρά ενός ενσωματωμένου σχολίου';

  @override
  String get reviewSubmitted => 'Η ανασκόπηση υποβλήθηκε';

  @override
  String get finishYourReview => 'Ολοκληρώστε την ανασκόπησή σας';

  @override
  String get commentVerdict => 'Σχόλιο';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σχόλια σε εκκρεμότητα',
      one: '1 σχόλιο σε εκκρεμότητα',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'και $count ακόμη';
  }

  @override
  String get queuedCommentHint =>
      'Αυτό το σχόλιο βγαίνει όταν υποβάλετε την ανασκόπησή σας.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'Γραμμές $start έως $end';
  }

  @override
  String get claudeAccountsTitle => 'Λογαριασμοί Claude Code';

  @override
  String get claudeAccountsDescription =>
      'Κάθε λογαριασμός είναι ξεχωριστή σύνδεση Claude Code. Οι εκτελέσεις χρησιμοποιούν τους λογαριασμούς που επισυνάπτονται παρακάτω, με αυτή τη σειρά.';

  @override
  String get claudeAccountsEmpty => 'Δεν υπάρχουν ακόμη λογαριασμοί';

  @override
  String get claudeAccountAdd => 'Προσθήκη λογαριασμού';

  @override
  String get claudeAccountSignIn => 'Σύνδεση';

  @override
  String get claudeAccountSignInAgain => 'Σύνδεση ξανά';

  @override
  String get claudeAccountSignInHint =>
      'Τρέξτε αυτό σε τερματικό στον διακομιστή. Ανοίγει πρόγραμμα περιήγησης για ολοκλήρωση της σύνδεσης και γράφει το διαπιστευτήριο στον κατάλογο αυτού του λογαριασμού.';

  @override
  String get claudeAccountSignedOut => 'Αποσυνδεδεμένος';

  @override
  String get claudeAccountExpired => 'Η σύνδεση έληξε';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'Η σύνδεση έληξε στις $when. Συνδεθείτε ξανά για να χρησιμοποιήσετε αυτόν τον λογαριασμό.';
  }

  @override
  String get claudeAccountMakeDefault => 'Ορισμός ως προεπιλογή';

  @override
  String get claudeAccountDefault => 'Προεπιλογή';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'Αφαίρεση του ⁨$label⁩;';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'Αυτό αποσυνδέει τον λογαριασμό και διαγράφει τον κατάλογό του στον διακομιστή. Η ίδια η σύνδεση δεν επηρεάζεται.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Δεν ήταν δυνατός ο έλεγχος αυτού του λογαριασμού: ⁨$error⁩';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent% χρησιμοποιήθηκε';
  }

  @override
  String get accountPoolStrategy => 'Εναλλαγή';

  @override
  String get accountPoolPinned => 'Καρφιτσωμένο';

  @override
  String get accountPoolRoundRobin => 'Round robin';

  @override
  String get accountPoolSerial => 'Ένας τη φορά';

  @override
  String get accountPoolPinnedHint =>
      'Πάντα έναρξη στον πρώτο λογαριασμό. Οι άλλοι μένουν ως εναλλακτική αν αποτύχει.';

  @override
  String get accountPoolRoundRobinHint =>
      'Διασκορπίστε τις εκτελέσεις στους λογαριασμούς, μεταβαίνοντας στον επόμενο σε κάθε αποστολή.';

  @override
  String get accountPoolSerialHint =>
      'Εξαντλήστε τον πρώτο λογαριασμό πριν αγγίξετε τον επόμενο.';

  @override
  String get accountPoolMoveUp => 'Μετακίνηση πάνω';

  @override
  String get accountPoolMoveDown => 'Μετακίνηση κάτω';

  @override
  String get accountPoolUsingAll =>
      'Δεν έχει επισυναφθεί τίποτα ακόμη — χρησιμοποιούνται όλοι οι λογαριασμοί, με αυτή τη σειρά.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'εκτός ποσόστωσης έως $when';
  }

  @override
  String get accountPoolSignedOut => 'αποσυνδεδεμένος';

  @override
  String get accountPoolExpired => 'η σύνδεση έληξε';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Δεν ήταν δυνατή η φόρτωση της εναλλαγής: ⁨$error⁩';
  }

  @override
  String get providerSignedInAccount => 'συνδεδεμένος λογαριασμός';

  @override
  String failedToPostReply(String error) {
    return 'Δεν ήταν δυνατή η δημοσίευση της απάντησης: ⁨$error⁩';
  }

  @override
  String failedToPostComment(String error) {
    return 'Δεν ήταν δυνατή η δημοσίευση του σχολίου: ⁨$error⁩';
  }

  @override
  String commentOnLine(int line) {
    return 'Γραμμή $line';
  }

  @override
  String get viewInDiff => 'Προβολή στο diff';

  @override
  String get subscriptionUsagePreviousAccount => 'Προηγούμενος λογαριασμός';

  @override
  String get subscriptionUsageNextAccount => 'Επόμενος λογαριασμός';

  @override
  String inReplyTo(String path) {
    return 'Σε απάντηση στο ⁨$path⁩';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'Δεν αναφέρθηκε χρήση για αυτόν τον λογαριασμό.';

  @override
  String get subscriptionUsageCredits => 'Πιστώσεις';

  @override
  String get subscriptionUsageBalance => 'Υπόλοιπο λογαριασμού';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return 'Απομένουν $amount';
  }

  @override
  String get reviewHubStaticRule => 'Στατικός κανόνας';

  @override
  String get reviewHubStarted => 'Η ανασκόπηση ξεκίνησε';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Βρέθηκε από ντετερμινιστικό κανόνα (⁨$rule⁩) σε γραμμή που προσθέτει αυτό το pull request — όχι από πράκτορα αναθεωρητή.';
  }

  @override
  String get prReviewArtifactTab => 'Ανασκόπηση PR';

  @override
  String get prReviewRunning => 'Ανασκόπηση αυτού του pull request…';

  @override
  String get prReviewStarting => 'Έναρξη ανασκόπησης…';

  @override
  String get prReviewStartingBody =>
      'Προετοιμασία του worktree αυτού του pull request. Οι αναθεωρητές ξεκινούν μόλις είναι έτοιμο.';

  @override
  String get prReviewFailed => 'Η ανασκόπηση απέτυχε.';

  @override
  String get prReviewRerunning => 'Επανάληψη ανασκόπησης…';

  @override
  String get prReviewNoOpenFindings => 'Δεν υπάρχουν ανοιχτά ευρήματα';

  @override
  String prReviewOpenFindings(int count) {
    return '$count ανοιχτά ευρήματα';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used από $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return 'Δημοσιεύτηκαν $posted σχόλιο(-α) ως bot. $skipped παραλείφθηκαν (χωρίς άγκυρα αρχείου), $failed απέτυχαν.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count εύρημα(-τα) στοχεύουν κώδικα που αυτό το pull request δεν αλλάζει (⁨$files⁩). Το GitHub δέχεται ενσωματωμένα σχόλια μόνο στο diff.';
  }

  @override
  String get reviewNoFindingsTitle => 'Δεν υπάρχουν ακόμη ευρήματα ανασκόπησης';

  @override
  String get reviewNoFindingsHint =>
      'Τα ευρήματα εμφανίζονται εδώ καθώς τα δημοσιεύουν οι πράκτορες.';

  @override
  String reviewShowDismissed(int count) {
    return 'Εμφάνιση $count απορριφθέντων';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'Απόκρυψη $count απορριφθέντων';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Εντοπίστηκαν $count διαφωνίες αναθεωρητών',
      one: 'Εντοπίστηκε 1 διαφωνία αναθεωρητών',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Είδος';

  @override
  String get reviewFilterStatus => 'Κατάσταση';

  @override
  String get reviewKindBug => 'Σφάλμα';

  @override
  String get reviewKindSuggestion => 'Πρόταση';

  @override
  String get reviewKindRecommendation => 'Σύσταση';

  @override
  String get reviewKindQuestion => 'Ερώτηση';

  @override
  String get reviewKindTicket => 'Εισιτήριο';

  @override
  String get spaceAllPrsMerged =>
      'Όλα τα αιτήματα ενσωμάτωσης σε αυτόν τον χώρο έχουν συγχωνευτεί. Να αρχειοθετηθεί ο χώρος;';

  @override
  String get spaceKeepAfterMerge => 'Όχι, διατήρηση του χώρου';

  @override
  String get spaceKeepAfterMergeHint =>
      'Δεν θα ερωτηθείτε ξανά για αυτόν τον χώρο.';

  @override
  String get archiveSpace => 'Αρχειοθέτηση χώρου';

  @override
  String get archivedSpaces => 'Αρχειοθετημένοι χώροι';

  @override
  String get archivedSpacesEmpty => 'Δεν υπάρχουν αρχειοθετημένοι χώροι';

  @override
  String get restoreSpace => 'Επαναφορά';

  @override
  String get archivedConversations => 'Αρχειοθετημένες συνομιλίες';

  @override
  String get archivedConversationsEmpty =>
      'Δεν υπάρχουν αρχειοθετημένες συνομιλίες';

  @override
  String get restoreConversation => 'Επαναφορά';

  @override
  String archivedWhen(String time) {
    return 'Αρχειοθετήθηκε $time';
  }

  @override
  String get deleteSpacePermanently => 'Οριστική διαγραφή';

  @override
  String get renameSpace => 'Μετονομασία χώρου';

  @override
  String get renameConversation => 'Μετονομασία συνομιλίας';

  @override
  String get spaceActions => 'Ενέργειες χώρου';

  @override
  String get editSpaceRepos => 'Επεξεργασία αποθετηρίων';

  @override
  String get editSpaceReposTitle => 'Αποθετήρια χώρου';

  @override
  String get editSpaceReposWarning =>
      'Η προσθήκη αποθετηρίου το κάνει checkout σε αυτόν τον χώρο· η αφαίρεση ενός διαγράφει τον φάκελό του.';

  @override
  String get newSkill => 'Νέα δεξιότητα';

  @override
  String get newItemAction => 'Νέο';

  @override
  String get zoomIn => 'Μεγέθυνση';

  @override
  String get zoomOut => 'Σμίκρυνση';

  @override
  String get resetZoom => 'Επαναφορά μεγέθυνσης';

  @override
  String get imageHostedOnGitHub => 'Εικόνα φιλοξενούμενη στο GitHub';

  @override
  String get imageOpenExternally => 'Εικόνα · άνοιγμα εξωτερικά';

  @override
  String get memoryScopeAll => 'Όλα τα εύρη';

  @override
  String get memoryScopeWorkspace => 'Σε όλο τον χώρο εργασίας';

  @override
  String get memoryScopeFilterLabel => 'Φιλτράρισμα κατά εύρος';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'Στο εύρος του αποθετηρίου ⁨$repo⁩';
  }

  @override
  String get toolScreenshot => 'Στιγμιότυπο από τον πράκτορα';

  @override
  String get toolImageUnavailable => 'Η εικόνα δεν είναι διαθέσιμη';

  @override
  String toolImagesUnavailable(int count) {
    return '$count εικόνες μη διαθέσιμες';
  }

  @override
  String get shakeUnavailable =>
      'Το shaking δεν είναι διαθέσιμο σε αυτόν τον διακομιστή';

  @override
  String get shakeNothing =>
      'Τίποτα να αποτιναχθεί — οι πρόσφατες στροφές προστατεύονται';

  @override
  String shakeDone(int tokens) {
    return 'Ελευθερώθηκαν περίπου $tokens token';
  }

  @override
  String get compactionDivider => 'Συμπιέστηκε';

  @override
  String compactionDividerCount(int count) {
    return 'Συμπιέστηκε · $count μηνύματα διπλώθηκαν';
  }

  @override
  String get composerDropToAttach => 'Αφήστε για επισύναψη';

  @override
  String get composerAttachmentUploading => 'Μεταφόρτωση…';

  @override
  String get composerAttachmentReady => 'Έτοιμο';

  @override
  String get composerAttachmentUploadFailed => 'Η μεταφόρτωση απέτυχε';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'Το αρχείο υπερβαίνει το όριο των $limit';
  }

  @override
  String get composerAttachmentUnreadable =>
      'Δεν ήταν δυνατή η ανάγνωση αυτού του αρχείου';

  @override
  String get composerAttachmentWaitForUploads =>
      'Περιμένετε να ολοκληρωθεί η μεταφόρτωση των συνημμένων';

  @override
  String get composerAttachmentResolveFailures =>
      'Δοκιμάστε ξανά ή αφαιρέστε τα συνημμένα που απέτυχαν πριν από την αποστολή';

  @override
  String get attachmentUnavailable => 'Το συνημμένο δεν είναι διαθέσιμο';

  @override
  String get attachmentUnavailableDetail =>
      'Αυτό το συνημμένο δεν κρατιέται πλέον στη μνήμη. Επισυνάψτε το ξανά για προεπισκόπηση.';

  @override
  String get attachmentPreviewFailed =>
      'Δεν ήταν δυνατό το άνοιγμα αυτού του αρχείου';

  @override
  String get attachmentPreviewUnsupported =>
      'Δεν υπάρχει προεπισκόπηση για αυτόν τον τύπο αρχείου';

  @override
  String get attachmentTooLargeToPreview => 'Πολύ μεγάλο για προεπισκόπηση';

  @override
  String get attachmentOpenExternally => 'Άνοιγμα στην προεπιλεγμένη εφαρμογή';

  @override
  String get asideEmpty => 'Δεν υπάρχει ακόμη τίποτα να εργαστείτε';

  @override
  String get asideFailed => 'Δεν ήταν δυνατή η λήψη απάντησης';

  @override
  String get handoffTitle => 'Παράδοση';

  @override
  String get asideTitle => 'Παράπλευρη ερώτηση';

  @override
  String get attachFilesOrDrop => 'Επισύναψη αρχείων — ή αφήστε τα εδώ';

  @override
  String composerExpand(String shortcut) {
    return 'Ανάπτυξη επεξεργαστή ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Σύμπτυξη επεξεργαστή ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'Όξυνση του αντικειμενικού σκοπού';

  @override
  String get guidedGoalIntro =>
      'Ένας πράκτορας που εργάζεται χωρίς επίβλεψη πρέπει να ξέρει ακριβώς πότε έχει τελειώσει. Μερικές ερωτήσεις πρώτα.';

  @override
  String get guidedGoalAnswerHint => 'Η απάντησή σας';

  @override
  String get guidedGoalNext => 'Επόμενο';

  @override
  String get guidedGoalStart => 'Έναρξη του στόχου';

  @override
  String get guidedGoalSkip => 'Παράλειψη και εκτέλεση όπως γράφτηκε';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Ακόμη απροσδιόριστα: $items';
  }

  @override
  String get conversationTreeTitle => 'Δέντρο συνομιλίας';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κλάδοι',
      one: '1 κλάδος',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Συνέχεια από εδώ';

  @override
  String get conversationTreeFork => 'Διακλάδωση σε νέα συνομιλία';

  @override
  String get conversationTreeCurrent => 'Σε αυτόν τον κλάδο';

  @override
  String get conversationTreeEmpty => 'Δεν υπάρχει τίποτα ακόμη';

  @override
  String get conversationTreeForked => 'Διακλαδώθηκε σε νέα συνομιλία';

  @override
  String get conversationTreeSwitched => 'Συνέχεια πλέον από εκείνο το μήνυμα';

  @override
  String exportSaved(String path) {
    return 'Αποθηκεύτηκε στο ⁨$path⁩';
  }

  @override
  String get exportFailed => 'Δεν ήταν δυνατή η εγγραφή της εξαγωγής';

  @override
  String get dumpCopied => 'Η απομαγνητοφώνηση αντιγράφηκε στο πρόχειρο';

  @override
  String get messageQueueHint =>
      'Συνεχίστε να πληκτρολογείτε για ουρά επακόλουθων αλλαγών';

  @override
  String get steerNow => 'Καθοδήγηση';

  @override
  String get steerForce => 'Διακοπή και αποστολή';

  @override
  String get steeringQueueLabel => 'Μηνύματα καθοδήγησης σε ουρά';

  @override
  String get steeringDeliverUnavailable =>
      'Κανένας πράκτορας σε εκτέλεση δεν μπορεί να το πάρει αυτή τη στιγμή — μένει στην ουρά.';

  @override
  String get reorderSteeringCard => 'Αναδιάταξη μηνύματος ουράς';

  @override
  String get editSteeringCard => 'Επεξεργασία μηνύματος ουράς';

  @override
  String get deleteSteeringCard => 'Διαγραφή μηνύματος ουράς';

  @override
  String get steeringBadge => 'Καθοδηγήθηκε';

  @override
  String get settingsSandboxLabel => 'Sandbox';

  @override
  String get sandboxExecGrantsTitle => 'Χορηγήσεις εκτελέσιμων';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Προγράμματα που οι πράκτορες μπορούν να τρέξουν από το αντίγραφο εργασίας των αποθετηρίων σας. Κάθε καταχώριση εγκρίθηκε από εσάς όταν ρώτησε το sandbox.';

  @override
  String get sandboxExecGrantsEmpty =>
      'Δεν έχουν καταγραφεί ακόμη αποφάσεις. Θα ρωτηθείτε την πρώτη φορά που ένας πράκτορας χρειάζεται να τρέξει πρόγραμμα από το αντίγραφο εργασίας του.';

  @override
  String get sandboxExecGrantRevoke => 'Ανάκληση';

  @override
  String get sandboxExecGrantAllowed => 'Επιτρέπεται';

  @override
  String get sandboxExecGrantBlocked => 'Αποκλείστηκε';

  @override
  String get sandboxExecGrantRevokeConfirmTitle =>
      'Ανάκληση αυτής της απόφασης;';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'Θα ρωτηθείτε ξανά την επόμενη φορά που ένας πράκτορας χρειάζεται να τρέξει πρόγραμμα από αυτό το αντίγραφο.';

  @override
  String get sandboxExecGrantsSearchHint => 'Αναζήτηση διαδρομών';

  @override
  String get sandboxExecGrantsNoMatch =>
      'Καμία χορήγηση δεν ταιριάζει με την αναζήτησή σας';

  @override
  String get demoBadgeLabel => 'Demo';

  @override
  String get demoFilePickerTitle => 'Αρχεία demo';

  @override
  String get demoFilePickerBody =>
      'Το demo προσποιείται τις μεταφορτώσεις: επιλέξτε οποιοδήποτε από αυτά και επισυνάπτεται στο μήνυμά σας χωρίς να αγγίξει δίσκο.';

  @override
  String get demoFilePickerAttach => 'Επισύναψη';

  @override
  String get demoReadOnlySave => 'Μόνο ανάγνωση στο demo';

  @override
  String get demoBadgeTooltip =>
      'Εξερευνάτε ένα demo. Τα δεδομένα είναι πλασματικά και οι πράκτορες είναι σεναριογραφημένοι.';

  @override
  String get demoFirstRunTitle => 'Είστε σε ζωντανό demo';

  @override
  String demoFirstRunBody(int minutes) {
    return 'Αυτή είναι η πραγματική εφαρμογή σε πραγματικό κώδικα — μόνο τα δεδομένα είναι επινοημένα. Οι πράκτορες μεταδίδουν γνήσιες εκτελέσεις από σενάριο, οπότε τίποτα δεν φτάνει σε μοντέλο και τίποτα δεν τρέχει σε μηχάνημα. Ο χώρος εργασίας σας είναι μόνο δικός σας και εξαφανίζεται μετά από $minutes λεπτά.';
  }

  @override
  String get demoFirstRunDismiss => 'Το κατάλαβα';

  @override
  String get demoTourTitle => 'Πού να κοιτάξετε πρώτα';

  @override
  String get demoTourSubtitle =>
      'Τέσσερα μέρη που δείχνουν τι κάνει πραγματικά η εφαρμογή.';

  @override
  String get demoTourSkip => 'Παράλειψη';

  @override
  String get demoTourStarRepo => 'Αστέρι στο GitHub';

  @override
  String get demoTourOpen => 'Άνοιγμα';

  @override
  String get demoTourSpacesTitle => 'Μιλήστε σε έναν πράκτορα';

  @override
  String get demoTourSpacesBody =>
      'Στείλτε μήνυμα σε έναν χώρο και παρακολουθήστε μια εκτέλεση να ρέει — σκέψη, κλήσεις εργαλείων και κόστος, ακριβώς όπως αποδίδεται μια πραγματική εκτέλεση.';

  @override
  String get demoTourReviewTitle => 'Ανασκόπηση ενός pull request';

  @override
  String get demoTourReviewBody =>
      'Ανοίξτε το #412. Αφήστε ενσωματωμένο σχόλιο ή υποβάλετε ανασκόπηση· τα λόγια σας μπαίνουν στο νήμα και μένουν εκεί.';

  @override
  String get demoTourTicketsTitle => 'Ακολουθήστε την εργασία';

  @override
  String get demoTourTicketsBody =>
      'Τα εισιτήρια, οι εκκρεμότητες και τα σχέδια συνδέονται με τις ίδιες συνομιλίες που κάνουν οι πράκτορες.';

  @override
  String get demoTourInboxTitle => 'Δείτε όλη τη λειτουργία';

  @override
  String get demoTourInboxBody =>
      'Κάθε ειδοποίηση από κάθε πυλώνα καταλήγει σε ένα εισερχόμενα — ανασκοπήσεις, εισιτήρια, εκτελέσεις και συσκέψεις.';

  @override
  String get demoUnavailableTitle => 'Δεν είναι διαθέσιμο στο demo';

  @override
  String get demoUnavailableTerminal =>
      'Ένα τερματικό τρέχει πραγματικό κέλυφος στον κεντρικό υπολογιστή του διακομιστή. Το demo δεν έχει καθόλου επιφάνεια εκτέλεσης — αυτό το καθιστά ασφαλές να ανοιχτεί στο κοινό.';

  @override
  String get demoUnavailableRig =>
      'Ένα απομονωμένο περιβάλλον είναι μια αναλώσιμη εικονική μηχανή που οδηγεί ένας πράκτορας. Το demo δεν εκκινεί καμία: ένα δημόσιο endpoint που μπορεί να ξεκινήσει VM δεν είναι demo.';

  @override
  String get demoUnavailableEditor =>
      'Ο επεξεργαστής στο πρόγραμμα περιήγησης τρέχει διεργασία code-server σε πραγματικό checkout. Το demo δεν έχει κανένα από τα δύο.';

  @override
  String get demoUnavailableFeeds =>
      'Το demo διαβάζει πραγματικές ροές, αλλά η λίστα συνδρομών του είναι σταθερή. Η προσθήκη ή αφαίρεση μίας είναι απενεργοποιημένη εδώ.';

  @override
  String get demoUnavailableForge =>
      'Το demo δεν κρατά διαπιστευτήρια και δεν επικοινωνεί ποτέ με GitHub, GitLab ή Linear. Τα pull request του είναι σταθερά δείγματα και τα σχόλιά σας σε αυτά αποθηκεύονται τοπικά.';

  @override
  String get demoUnavailableModels =>
      'Το demo δεν καλεί κανένα μοντέλο. Οι εκτελέσεις πρακτόρων είναι σεναριογραφημένη αναπαραγωγή, γι\' αυτό δεν κοστίζουν τίποτα και δεν φτάνουν σε κανέναν πάροχο.';

  @override
  String get demoUnavailableMcp =>
      'Η επιφάνεια εργαλείων MCP δεν είναι προσαρτημένη στο demo, οπότε κανένας εξωτερικός πελάτης δεν μπορεί να συνδεθεί σε αυτήν.';

  @override
  String get demoUnavailableRepos =>
      'Το demo δεν κάνει checkout κώδικα και δεν τρέχει git. Το αποθετήριο που βλέπετε είναι σταθερό δείγμα πίσω από τα pull request.';

  @override
  String get demoUnavailableSkills =>
      'Η εγκατάσταση μιας δεξιότητας κατεβάζει και σαρώνει κώδικα. Το demo δεν ανακτά τίποτα.';

  @override
  String get demoUnavailableSso =>
      'Η ενιαία σύνδεση είναι ρύθμιση διακομιστή. Το demo σας συνδέει ως προσωρινό επισκέπτη αντ\' αυτού.';

  @override
  String get demoUnavailableAudio =>
      'Η ηχογράφηση και η υπαγόρευση χρειάζονται σύλληψη ήχου και μοντέλο ομιλίας στον κεντρικό υπολογιστή. Το demo δεν στέλνει κανένα από τα δύο, οπότε οι συσκέψεις του είναι απομαγνητοφωνήσεις χωρίς αναπαραγωγή.';

  @override
  String get demoUnavailableServerAdmin =>
      'Αυτή είναι διαχείριση διακομιστή. Το demo δίνει σε κάθε επισκέπτη τον δικό του αναλώσιμο χώρο εργασίας και τίποτα πέρα από αυτόν.';

  @override
  String get demoUnavailablePipelines =>
      'Οι διοχετεύσεις δεν μπορούν να εκτελεστούν εδώ. Ένας επισκέπτης που μπορεί να γράψει ένα βήμα bash και να το ξεκινήσει — χειροκίνητα ή μέσω ενεργοποιητή συμβάντος — εκτελεί κώδικα σε αυτόν τον κεντρικό υπολογιστή.';

  @override
  String get settingsBackupRestore => 'Αντίγραφο ασφαλείας και επαναφορά';

  @override
  String get settingsBackupRestoreDescription =>
      'Στιγμιότυπα κάθε βάσης δεδομένων σε αυτόν τον διακομιστή, συν εξαγωγή, εισαγωγή και διαγραφή για έναν χώρο εργασίας.';

  @override
  String get backupSnapshotsLabel => 'Στιγμιότυπα εγκατάστασης';

  @override
  String get backupSnapshotsExplainer =>
      'Ένα στιγμιότυπο αντιγράφει κάθε βάση δεδομένων σε φάκελο με χρονική σήμανση στον κεντρικό υπολογιστή του διακομιστή. Η επαναφορά ολόκληρης εγκατάστασης σημαίνει αντιγραφή αυτού του φακέλου πίσω με τον διακομιστή σταματημένο· ένας μεμονωμένος χώρος εργασίας μπορεί να επαναφερθεί από εδώ.';

  @override
  String get backupNowAction => 'Αντίγραφο ασφαλείας τώρα';

  @override
  String backupSnapshotWritten(String path) {
    return 'Το στιγμιότυπο γράφτηκε στο ⁨$path⁩';
  }

  @override
  String get backupNoSnapshots =>
      'Δεν υπάρχουν ακόμη στιγμιότυπα εγκατάστασης. Δημιουργήστε ένα τώρα ή χρησιμοποιήστε προγραμματισμένο pipeline για αντίγραφα χώρου εργασίας.';

  @override
  String get backupSnapshotComplete => 'Πλήρες';

  @override
  String get backupDeleteSnapshotLabel => 'Διαγραφή στιγμιότυπου';

  @override
  String get backupDeleteSnapshotDescription =>
      'Μόνιμη αφαίρεση αυτού του στιγμιότυπου από τον διακομιστή. Κατεβάστε το πρώτα αν θέλετε να το κρατήσετε.';

  @override
  String get backupDeleteSnapshotAction => 'Διαγραφή στιγμιότυπου';

  @override
  String get backupDeleteSnapshotTitle => 'Να διαγραφεί αυτό το στιγμιότυπο;';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'Να διαγραφεί το $name από τον διακομιστή; Όλες οι βάσεις δεδομένων του θα χαθούν. Αυτή η ενέργεια δεν αναιρείται.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'Το στιγμιότυπο $name διαγράφηκε.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count χώροι εργασίας',
      one: '1 χώρος εργασίας',
      zero: 'Κανένας χώρος εργασίας',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count χώροι εργασίας δεν καταγράφηκαν',
      one: '1 χώρος εργασίας δεν καταγράφηκε',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Διαδρομή στον διακομιστή';

  @override
  String get backupScheduledLabel => 'Προγραμματισμένα αντίγραφα ασφαλείας';

  @override
  String get backupScheduledExplainer =>
      'Αντίγραφα που αποθηκεύει το pipeline αντιγράφων κάθε χώρου εργασίας. Ορίστε το χρονοδιάγραμμα και τη διατήρηση σε αυτό το pipeline.';

  @override
  String get backupScheduledNone => 'Δεν υπάρχουν ακόμη αντίγραφα ασφαλείας';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αντίγραφα ασφαλείας',
      one: '1 αντίγραφο ασφαλείας',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Τελευταίο αντίγραφο: $time';
  }

  @override
  String get backupListForbidden =>
      'Χρειάζεστε τον ρόλο διαχειριστή σε αυτόν τον χώρο εργασίας για να δείτε τα αντίγραφά του.';

  @override
  String get backupScheduledDeleteTitle => 'Διαγραφή αυτού του αντιγράφου;';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'Διαγραφή του αντιγράφου της $date του $name από τον διακομιστή; Αυτή η ενέργεια δεν αναιρείται.';
  }

  @override
  String get backupScheduledDeleteDone => 'Το αντίγραφο διαγράφηκε.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Ο χώρος εργασίας διαγράφηκε';

  @override
  String get backupRestoreAction => 'Επαναφορά';

  @override
  String get backupRestoreTitle => 'Επαναφορά χώρου εργασίας';

  @override
  String backupRestoreBody(String name) {
    return 'Αυτό αντικαθιστά τα πάντα στο $name με το αντίγραφο που κρατιέται σε αυτό το στιγμιότυπο. Ό,τι έχει κάνει αυτός ο χώρος εργασίας από τότε που λήφθηκε το στιγμιότυπο χάνεται και δεν μπορεί να αναιρεθεί.';
  }

  @override
  String backupRestoreDone(String name) {
    return 'Επαναφέρθηκε το $name από το στιγμιότυπο.';
  }

  @override
  String get backupWorkspaceUnknown =>
      'Δεν είναι πλέον σε αυτόν τον διακομιστή';

  @override
  String get backupWorkspaceDataLabel => 'Δεδομένα χώρου εργασίας';

  @override
  String get backupWorkspaceDataExplainer =>
      'Ένας χώρος εργασίας είναι ένα αρχείο βάσης δεδομένων, οπότε η εξαγωγή του αντιγράφει αυτό το αρχείο αντί να κάνει dump πίνακα προς πίνακα. Η εισαγωγή αντικαθιστά τα πάντα στον χώρο εργασίας προορισμού με το αρχείο που ονομάζετε.';

  @override
  String get backupExportAction => 'Εξαγωγή';

  @override
  String backupExportDone(String path) {
    return 'Εξήχθη στο ⁨$path⁩';
  }

  @override
  String get backupExportedFileLabel => 'Εξαγόμενο αρχείο στον διακομιστή';

  @override
  String get backupImportAction => 'Εισαγωγή';

  @override
  String backupImportTitle(String name) {
    return 'Εισαγωγή στο $name';
  }

  @override
  String backupImportBody(String name) {
    return 'Αυτό αντικαθιστά τα πάντα στο $name με τα περιεχόμενα του αρχείου. Ό,τι κρατά τώρα αυτός ο χώρος εργασίας χάνεται και δεν μπορεί να αναιρεθεί.';
  }

  @override
  String get backupImportSourceLabel => 'Αρχείο βάσης δεδομένων χώρου εργασίας';

  @override
  String get backupImportSourceDescription =>
      'Ένα αρχείο .db που μπορεί να διαβάσει ο διακομιστής. Οι διαδρομές επιλύονται στον κεντρικό υπολογιστή του διακομιστή, όχι σε αυτή τη συσκευή.';

  @override
  String backupImportDone(String name) {
    return 'Εισήχθη στο $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return 'Το $name εξαφανίζεται από κάθε λίστα και αναζήτηση. Το αρχείο βάσης δεδομένων του μένει στον δίσκο, τα αντίγραφα ασφαλείας το περιλαμβάνουν ακόμη και τίποτα δεν ανακτά τον χώρο αυτόματα.';
  }

  @override
  String get backupExportDescription =>
      'Γράψτε ένα αντίγραφο στον διακομιστή ή κατεβάστε ένα σε αυτή τη συσκευή.';

  @override
  String get backupExportOnServerAction => 'Αποθήκευση στον διακομιστή';

  @override
  String get backupDownloadAction => 'Λήψη';

  @override
  String backupDownloadSaved(String path) {
    return 'Αποθηκεύτηκε στο ⁨$path⁩';
  }

  @override
  String get backupDownloadInBrowser =>
      'Το πρόγραμμα περιήγησής σας το κατεβάζει.';

  @override
  String get backupRestoreFromDeviceLabel => 'Επαναφορά από αυτή τη συσκευή';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Επιλέξτε ένα αρχείο βάσης δεδομένων χώρου εργασίας εδώ και το Control Center το μεταφορτώνει στον διακομιστή. Αυτό είναι εκείνο που λειτουργεί όταν ο διακομιστής δεν είναι αυτό το μηχάνημα.';

  @override
  String get backupUploadAction => 'Επιλογή αρχείου και μεταφόρτωση';

  @override
  String get backupTransferUnavailable =>
      'Η μεταφορά αρχείων δεν έχει ρυθμιστεί ακόμη για αυτή τη σύνδεση. Συνδεθείτε ξανά στον διακομιστή για λήψη ή μεταφόρτωση αντιγράφου ασφαλείας.';

  @override
  String get backupTransferForbidden =>
      'Ο διακομιστής αρνήθηκε. Η λήψη χώρου εργασίας χρειάζεται ρόλο διαχειριστή. Η επαναφορά χρειάζεται τον κάτοχο του διακομιστή, που πρέπει να είναι και κάτοχος του χώρου εργασίας. Ένα ολόκληρο στιγμιότυπο χρειάζεται τον κάτοχο του διακομιστή.';

  @override
  String get backupTransferUnsupported =>
      'Αυτός ο διακομιστής δεν έχει επιφάνεια αντιγράφων ασφαλείας.';

  @override
  String get backupTransferTooLarge =>
      'Το αρχείο είναι μεγαλύτερο από ό,τι δέχεται ο διακομιστής.';

  @override
  String get credentialGateWaitingTitle => 'Αναμονή διαπιστευτηρίων';

  @override
  String credentialGateHarnessTitle(String provider) {
    return 'Το $provider δεν έχει διαπιστευτήρια';
  }

  @override
  String get credentialGateSignedOutTitle =>
      'Το Claude Code είναι αποσυνδεδεμένο';

  @override
  String get credentialGateExpiredTitle =>
      'Η σύνδεσή σας Claude Code έχει λήξει';

  @override
  String get credentialGatePlanSpentTitle =>
      'Το όριο πλάνου Claude Code εξαντλήθηκε';

  @override
  String credentialGateWaitingAgent(String agent) {
    return 'Ο $agent περιμένει να συνεχίσει.';
  }

  @override
  String get credentialGateWaitingRun => 'Μια εκτέλεση περιμένει να συνεχίσει.';

  @override
  String get credentialGateWatching =>
      'Παρακολούθηση για τη διόρθωση — η εκτέλεση συνεχίζεται μόνη της.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'Ελευθερώνεται στις $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'Η εκτέλεση εγκαταλείπει στις $time';
  }

  @override
  String get credentialGateCheckAgain => 'Έλεγχος ξανά';

  @override
  String get credentialGateCancelRun => 'Ακύρωση εκτέλεσης';

  @override
  String get credentialGateAccountsTried => 'Λογαριασμοί που δοκιμάστηκαν';

  @override
  String get credentialGateClaudeSignInHint =>
      'Συνδεθείτε από Ρυθμίσεις → Προσαρμογείς → Claude Code, ή τρέξτε την εντολή σύνδεσης σε τερματικό. Η εκτέλεση το πιάνει μόνη της.';

  @override
  String get credentialGateOpenSettings => 'Άνοιγμα ρυθμίσεων';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'Οι συνδεδεμένοι λογαριασμοί Claude Code αφαιρέθηκαν';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Συνδέστε άλλον λογαριασμό στις ρυθμίσεις λογαριασμών αυτού του πράκτορα ή του χώρου εργασίας, ή καθαρίστε τη λίστα για να χρησιμοποιηθεί ο προεπιλεγμένος. Η εκτέλεση συνεχίζει μόνη της.';

  @override
  String get accountPoolAllRemoved =>
      'Όλοι οι λογαριασμοί αυτής της λίστας αφαιρέθηκαν από τον διακομιστή. Συνδέστε άλλον ή καθαρίστε τη λίστα.';

  @override
  String get accountPoolClear => 'Εκκαθάριση λίστας';

  @override
  String get noModelsMatchSearch =>
      'Κανένα μοντέλο δεν ταιριάζει με την αναζήτησή σας';

  @override
  String profileTeamMembers(int count) {
    return 'Μέλη: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'Δεν υπάρχουν pull request από την ομάδα $team σε αυτόν τον χώρο εργασίας';
  }

  @override
  String get profilePrStateFilterLabel =>
      'Φιλτράρισμα pull request κατά κατάσταση';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Δοκιμάστε άλλον τίτλο ή αριθμό pull request';

  @override
  String get rigNetworkUnrestricted => 'Δίκτυο χωρίς περιορισμούς';

  @override
  String get rigNetworkAllowAllHosts =>
      'Να επιτρέπονται όλοι οι κεντρικοί υπολογιστές';

  @override
  String get rigBrowserPermissionsTitle => 'Άδειες ιστότοπου';

  @override
  String get rigBrowserPermissionsTooltip => 'Άδειες ιστότοπου και δίκτυο';

  @override
  String get rigBrowserPermissionEmpty =>
      'Κανένας ιστότοπος δεν έχει ζητήσει άδεια ακόμα';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return 'Ο $origin θέλει να χρησιμοποιήσει $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'Αποκλεισμός';

  @override
  String get rigBrowserPermissionCamera => 'Κάμερα';

  @override
  String get rigBrowserPermissionMicrophone => 'Μικρόφωνο';

  @override
  String get rigBrowserPermissionNotifications => 'Ειδοποιήσεις';

  @override
  String get rigBrowserPermissionGeolocation => 'Τοποθεσία';

  @override
  String get rigBrowserPermissionPersistentStorage => 'Μόνιμη αποθήκευση';

  @override
  String get rigBrowserPermissionClipboard => 'Πρόχειρο';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Καταγραφή οθόνης';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle =>
      'Να επιτραπεί κάθε κεντρικός υπολογιστής δικτύου;';

  @override
  String get rigNetworkBypassBody =>
      'Αυτό επανεκκινεί το απομονωμένο περιβάλλον και απορρίπτει τις μη καταχωρισμένες αλλαγές μέσα σε αυτό. Στη συνέχεια, το φιλοξενούμενο σύστημα θα μπορεί να συνδέεται σε κάθε κεντρικό υπολογιστή δικτύου μέχρι να κλείσει.';

  @override
  String get rigNetworkRestartUnrestricted => 'Επανεκκίνηση χωρίς περιορισμούς';

  @override
  String get rigNetworkUnrestrictedBody =>
      'Αυτό το απομονωμένο περιβάλλον μπορεί να συνδέεται σε κάθε κεντρικό υπολογιστή δικτύου. Κλείστε το και ανοίξτε ένα νέο για να επαναφέρετε τους προεπιλεγμένους περιορισμούς.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'Αυτός ο εξομοιωτής Android διαχειρίζεται ήδη το δικό του δίκτυο, επομένως το Control Center δεν μπορεί να επιβάλει λίστα επιτρεπόμενων κεντρικών υπολογιστών. Δεν απαιτείται επανεκκίνηση.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Επικόλληση προχείρου σε αυτό το περιβάλλον;';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Το Control Center θα διαβάσει το πρόχειρο της συσκευής σας και θα στείλει το περιεχόμενό του στο περιβάλλον. Το περιεχόμενο του προχείρου μπορεί να περιέχει κωδικούς πρόσβασης ή άλλα μυστικά.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Αντιγραφή προχείρου από αυτό το περιβάλλον;';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Το Control Center θα διαβάσει το πρόχειρο του περιβάλλοντος και θα αντικαταστήσει το πρόχειρο της συσκευής σας με το περιεχόμενό του. Αντιμετωπίστε το περιεχόμενο από το περιβάλλον ως μη αξιόπιστο.';

  @override
  String get rigClipboardAllowTenMinutes => 'Να επιτρέπεται για 10 λεπτά';

  @override
  String get rigClipboardAlwaysAllow => 'Να επιτρέπεται πάντα';

  @override
  String get rigClipboardSettingsTitle => 'Πρόσβαση στο πρόχειρο';

  @override
  String get rigClipboardSettingsHint =>
      'Επιλέξτε ποιες μεταφορές προχείρου μπορούν να εκτελούνται χωρίς ερώτηση. Οι προσωρινές άδειες λήγουν μετά από 10 λεπτά.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Να επιτρέπεται πάντα η επικόλληση σε περιβάλλοντα';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Αποστολή του προχείρου αυτής της συσκευής σε οποιοδήποτε περιβάλλον χωρίς ερώτηση.';

  @override
  String get rigClipboardAlwaysCopyTitle =>
      'Να επιτρέπεται πάντα η αντιγραφή από περιβάλλοντα';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Τοποθέτηση περιεχομένου προχείρου από οποιοδήποτε περιβάλλον σε αυτήν τη συσκευή χωρίς ερώτηση.';

  @override
  String get profileOverlayHint =>
      'Αυτά τα πεδία είστε εσείς σε αυτόν τον χώρο. Τα κενά κληρονομούν όνομα και email του λογαριασμού. Η αλλαγή χώρου αλλάζει αυτή την επικάλυψη.';

  @override
  String get stackStartNextPart => 'Έναρξη επόμενου μέρους';

  @override
  String get stackPartNameTitle => 'Όνομα μέρους';

  @override
  String get stackPartNameHint => 'π.χ. migration';

  @override
  String get stackPublish => 'Δημοσίευση στοίβας';

  @override
  String get stackSwitchDirty =>
      'Κάντε commit ή απορρίψτε τις αλλαγές πριν αλλάξετε μέρη';

  @override
  String get stackCutFailed => 'Δεν ήταν δυνατή η έναρξη του επόμενου μέρους';

  @override
  String get stackPublishFailed => 'Δεν ήταν δυνατή η δημοσίευση της στοίβας';

  @override
  String get stackPublished => 'Η στοίβα δημοσιεύτηκε ως πρόχειρα';

  @override
  String get stackSection => 'Στοίβα';

  @override
  String get mergeConflictsButton => 'Συγκρούσεις';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αρχεία συγκρούονται με το $base',
      one: '1 αρχείο συγκρούεται με το $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Αναζήτηση αρχείων σε σύγκρουση…';

  @override
  String get mergeConflictsLoadFailed =>
      'Δεν ήταν δυνατή η εμφάνιση των αρχείων σε σύγκρουση';

  @override
  String get mergeConflictsNoneFound =>
      'Δεν βρέθηκαν αρχεία σε σύγκρουση. Το GitHub ίσως ενημερώνει ακόμη αυτό το pull request.';

  @override
  String get askAiToFixConflicts =>
      'Ζητήστε από την AI να επιλύσει τις συγκρούσεις';

  @override
  String get fixConflictsStarted =>
      'Ένας πράκτορας επιλύει τις συγκρούσεις στη συνομιλία αυτού του pull request';

  @override
  String failedToStartConflictFix(String error) {
    return 'Δεν ήταν δυνατή η έναρξη επίλυσης: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Αποθηκευμένοι χώροι εργασίας';

  @override
  String get repoLinkRememberedHint =>
      'Όταν ένα αποθετήριο είναι συνδεδεμένο σε περισσότερους από έναν χώρους εργασίας, το άνοιγμα ενός συνδέσμου προς αυτό σας ρωτά ποιον χώρο εργασίας να χρησιμοποιήσετε. Εδώ εμφανίζονται οι επιλογές που ζητήσατε να απομνημονευτούν.';

  @override
  String get repoLinkRememberedEmpty =>
      'Δεν υπάρχουν ακόμη αποθηκευμένες επιλογές.';

  @override
  String get repoLinkForget => 'Διαγραφή';

  @override
  String get repoLinkWorkspaceUnavailable =>
      'Ο χώρος εργασίας δεν είναι πλέον διαθέσιμος';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Επιλέξτε χώρο εργασίας';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return 'Το $repo είναι συνδεδεμένο σε περισσότερους από έναν χώρους εργασίας. Σε ποιον να ανοίξει αυτός ο σύνδεσμος;';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'Απομνημόνευση της επιλογής μου για αυτό το αποθετήριο';

  @override
  String get repoLinkWorkspaceOpen => 'Άνοιγμα';

  @override
  String get repoLinkUnlinkedTitle => 'Προσθήκη αποθετηρίου σε χώρο εργασίας';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'Κανένας χώρος εργασίας δεν συνδέει ακόμη το $repo. Προσθέστε το σε έναν για να ανοίξει αυτός ο σύνδεσμος.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'Προσθήκη στο $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint =>
      'Επιλέξτε το checkout του στον διακομιστή.';

  @override
  String get repoLinkUnlinkedCreate => 'Νέος χώρος εργασίας';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'Δώστε του όνομα και έπειτα επιλέξτε το checkout.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Επιλέξτε το checkout του $repo στο μηχάνημα που εκτελεί τον διακομιστή.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'Κανένα από τα αποθετήρια που προστέθηκαν δεν είναι το $repo, οπότε ο σύνδεσμος άνοιξε χωρίς αυτό.';
  }

  @override
  String get windowMinimize => 'Ελαχιστοποίηση';

  @override
  String get windowMaximize => 'Μεγιστοποίηση';

  @override
  String get windowRestore => 'Επαναφορά';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'Το εγγενές sandbox δεν υποστηρίζεται ακόμη στο $platform.';
  }

  @override
  String get continueWithoutSandbox => 'Συνέχεια χωρίς sandbox';

  @override
  String get sandboxCheckAgain => 'Έλεγχος ξανά';

  @override
  String get ideQuickOpen => 'Μετάβαση σε αρχείο';

  @override
  String get ideQuickOpenHint => 'Αναζήτηση αρχείων με βάση το όνομα';

  @override
  String get ideQuickOpenRecentlyOpened => 'Άνοιξε πρόσφατα';

  @override
  String get ideQuickOpenOpenToSide => 'Άνοιγμα στο πλάι';

  @override
  String get ideQuickOpenRemoveRecent => 'Κατάργηση από τα πρόσφατα';

  @override
  String get ideQuickOpenNoRecent => 'Δεν υπάρχουν πρόσφατα αρχεία';

  @override
  String get diffMarkFileViewed => 'Σήμανση ως προβεβλημένο';

  @override
  String get diffMarkFileNotViewed => 'Σήμανση ως μη προβεβλημένο';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count προσθήκες',
      one: '1 προσθήκη',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count διαγραφές',
      one: '1 διαγραφή',
    );
    return '$_temp0';
  }

  @override
  String diffFileSemantics(
    String path,
    String status,
    String additions,
    String deletions,
  ) {
    return '$path, $status, $additions, $deletions';
  }

  @override
  String diffFileSemanticsViewed(
    String path,
    String status,
    String additions,
    String deletions,
  ) {
    return '$path, $status, $additions, $deletions, προβεβλημένο';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'μετονομάστηκε από $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αρχεία',
      one: '1 αρχείο',
    );
    return '$name, φάκελος, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, προβεβλημένο';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'Γραμμή που προστέθηκε $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Γραμμή που αφαιρέθηκε $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'Γραμμή $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'Τμήμα $header';
  }

  @override
  String get diffLineBlank => 'κενή';

  @override
  String get diffCommentOnLineAction => 'Σχολιασμός αυτής της γραμμής';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return 'Το $path σημάνθηκε ως προβεβλημένο';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return 'Το $path σημάνθηκε ως μη προβεβλημένο';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Γραμμές που προστέθηκαν: $additions, γραμμές που αφαιρέθηκαν: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'Κλείσιμο $tab';
  }

  @override
  String get notificationAgentAwaitingInput =>
      'Ένας πράκτορας χρειάζεται την προσοχή σας';

  @override
  String get notifyAgentAwaitingInput =>
      'Όταν ένας πράκτορας χρειάζεται έγκριση, απάντηση ή έγκυρα διαπιστευτήρια ή όταν μια πολιτική αποκλείει μια ενέργεια';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent: χρειάζεται την έγκρισή σας';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'Ένας πράκτορας χρειάζεται την έγκρισή σας';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent: έχει μια ερώτηση';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed =>
      'Ένας πράκτορας έχει μια ερώτηση';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent: μπλοκαρισμένος λόγω διαπιστευτηρίων';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'Ένας πράκτορας είναι μπλοκαρισμένος λόγω διαπιστευτηρίων';

  @override
  String notificationWaitReminder(String title) {
    return 'Ακόμα σε αναμονή: $title';
  }

  @override
  String get killTerminal => 'Τερματισμός τερματικού';

  @override
  String get stopAgentCommand => 'Διακοπή εντολής';

  @override
  String get agentCommandStopping => 'Διακοπή…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count δ';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Εντολή πράκτορα $command, εκτελείται για $elapsed';
  }

  @override
  String get serverLostTitle => 'Η σύνδεση με τον διακομιστή χάθηκε';

  @override
  String get serverLostBody =>
      'Το Control Center συνεχίζει να προσπαθεί να επανασυνδεθεί στο παρασκήνιο. Δοκιμάστε ξανά τώρα ή μεταβείτε στην οθόνη σύνδεσης για να επιλέξετε διακομιστή.';

  @override
  String get serverLostRetrying => 'Επανασύνδεση…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Επόμενη προσπάθεια σε $seconds δευτ.';
  }

  @override
  String get serverLostReconnect => 'Δοκιμή επανασύνδεσης';

  @override
  String get serverLostSignIn => 'Μετάβαση στη σύνδεση';

  @override
  String get serverEndedTitle =>
      'Δεν είναι δυνατή η επανασύνδεση με τον διακομιστή';

  @override
  String get shutdownSubtitleServer => 'Ο διακομιστής τερματίζεται';

  @override
  String get skillEvalAbsent => 'Απούσα έναντι διαθέσιμης';

  @override
  String get skillEvalAmbient => 'Δεξιότητες περιβάλλοντος';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Αναφορά τεκμηρίου: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · επανάληψη $repeatString';
  }

  @override
  String get skillEvalAttempts => 'Προσπάθειες';

  @override
  String get skillEvalAvailableEvent => 'Διαθέσιμη';

  @override
  String get skillEvalBaseline => 'Hash προηγούμενης αναθεώρησης';

  @override
  String get skillEvalBodyLoad => 'Φορτώθηκε το σώμα';

  @override
  String get skillEvalBudgetCents => 'Προϋπολογισμός (US cents)';

  @override
  String get skillEvalBudgetNote =>
      'Η αξιολόγηση επί πληρωμή χρησιμοποιεί τον επιλεγμένο πάροχο και προϋπολογισμό. Τα αποτελέσματα του ελέγχου ασφαλείας είναι ξεχωριστά.';

  @override
  String get skillEvalUsageBudgetNote =>
      'Οι προϋπολογισμοί συνδρομών παρακολουθούν τη χρήση σε ισοδύναμες τιμές API, όχι τα τιμολόγια. Μια κλήση σε εξέλιξη μπορεί να υπερβεί τον προϋπολογισμό· μόλις συμπληρωθεί, δεν ξεκινούν άλλες κλήσεις. Οι έλεγχοι ασφαλείας είναι ξεχωριστοί.';

  @override
  String get skillEvalCancel => 'Ακύρωση εκτέλεσης';

  @override
  String get skillEvalCancelled => 'Ακυρώθηκε';

  @override
  String get skillEvalCancelling => 'Ακυρώνεται';

  @override
  String get skillEvalComparison => 'Σύγκριση';

  @override
  String get skillEvalCompleted => 'Ολοκληρώθηκε';

  @override
  String get skillEvalComposition => 'Σύνθεση';

  @override
  String get skillEvalCorpus => 'Σύνολο εργασιών';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString επαναλήψεις';
  }

  @override
  String get skillEvalCoverageComplete =>
      'Παρατηρήθηκαν όλες οι προγραμματισμένες δοκιμές';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Hash τρέχοντος πακέτου: $hash';
  }

  @override
  String get skillEvalExport => 'Αντιγραφή JSON με απόκρυψη στοιχείων';

  @override
  String get skillEvalFailed => 'Απέτυχε';

  @override
  String get skillEvalForced => 'Εξαναγκασμένη φόρτωση έναντι απουσίας';

  @override
  String get skillEvalForcedEvent => 'Εξαναγκασμένη φόρτωση';

  @override
  String get skillEvalHashLabel => 'Hash πακέτου';

  @override
  String get skillEvalProgressLabel => 'Πρόοδος';

  @override
  String get skillEvalUpdatesToggle => 'Αξιολογήσεις ενημερώσεων';

  @override
  String get skillEvalHashUnavailable =>
      'Το hash του πακέτου δεν είναι διαθέσιμο σε αυτόν τον διακομιστή. Η αξιολόγηση είναι απενεργοποιημένη.';

  @override
  String get skillEvalHistory => 'Ιστορικό αναθεωρήσεων';

  @override
  String get skillEvalImproved => 'Βελτιώθηκε';

  @override
  String get skillEvalIncomplete => 'Ελλιπές';

  @override
  String get skillEvalInconclusive => 'Χωρίς απόφαση (ανεπαρκή στοιχεία)';

  @override
  String get skillEvalInferred => 'Συνάγεται';

  @override
  String get skillEvalInterrupted => 'Διακόπηκε';

  @override
  String get skillEvalLoadUnobserved =>
      'Η φόρτωση της δεξιότητας δεν είναι παρατηρήσιμη· η απουσία συμβάντος δεν αποδεικνύει ότι αγνοήθηκε.';

  @override
  String get skillEvalModel => 'Επιλεγμένο μοντέλο';

  @override
  String get skillEvalNoAttempts => 'Δεν υπάρχουν ακόμη προσπάθειες.';

  @override
  String get skillEvalNoModels =>
      'Δεν υπάρχουν διαθέσιμα συνδεδεμένα μοντέλα. Συνδέστε πρώτα έναν πάροχο στις Ρυθμίσεις.';

  @override
  String get skillEvalNoPrevious =>
      'Δεν υπάρχει προηγούμενο hash στο ιστορικό της καμπάνιας. Αξιολογήστε την προηγούμενη αναθεώρηση πριν την αντικαταστήσετε.';

  @override
  String get skillEvalNoReport =>
      'Δεν υπάρχει ακόμη αναφορά· οι μερικές προσπάθειες παραμένουν διαθέσιμες.';

  @override
  String get skillEvalNoWorkspace => 'Δεν έχει επιλεγεί χώρος εργασίας.';

  @override
  String get skillEvalNoTasks => 'Δεν έχουν αναφερθεί ακόμη εργασίες.';

  @override
  String get skillEvalNoVerifiers =>
      'Δεν έχουν καταγραφεί στοιχεία επαλήθευσης.';

  @override
  String get skillEvalNotEvaluated =>
      'Δεν έχει αξιολογηθεί για αυτά ακριβώς τα byte. Ο έλεγχος δεν αποτελεί ένδειξη συμπεριφοράς.';

  @override
  String get skillEvalNotVerified => 'Μη επαληθευμένο';

  @override
  String get skillEvalObserved => 'Παρατηρήθηκε';

  @override
  String get skillEvalOpenQuality => 'Άνοιγμα Ποιότητας';

  @override
  String get skillEvalPolicyNote =>
      'Από προεπιλογή, η αποθήκευση δεξιότητας δεν ξεκινά αξιολόγηση επί πληρωμή. Αν ενεργοποιήσετε ρητά την αυτόματη επαναξιολόγηση κατά την ενημέρωση, η αποθήκευση ξεκινά αξιολόγηση επί πληρωμή εντός προϋπολογισμού.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'Αξιολογήστε πρώτα μια αναθεώρηση για να ρυθμίσετε την πολιτική ενημερώσεων.';

  @override
  String get skillEvalPolicyTemplate => 'Ρύθμιση πολιτικής ενημερώσεων';

  @override
  String get skillEvalPartial =>
      'Μερικά στοιχεία· χωρίς συμπέρασμα για υιοθέτηση';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString από $plannedString προσπάθειες';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Πάροχος: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Καμπάνιες δεξιοτήτων χώρου εργασίας και στοιχεία ανά αναθεώρηση.';

  @override
  String get skillEvalQueued => 'Σε αναμονή';

  @override
  String get skillEvalReconnecting =>
      'Επανασύνδεση στα στιγμιότυπα της καμπάνιας…';

  @override
  String get skillEvalRefresh => 'Ανανέωση';

  @override
  String get skillEvalReferenceLoad => 'Φορτώθηκε η αναφορά';

  @override
  String get skillEvalRepetitions => 'Επαναλήψεις ανά εργασία';

  @override
  String get skillEvalReport => 'Αναφορά στοιχείων';

  @override
  String get skillEvalRunning => 'Σε εκτέλεση';

  @override
  String get skillEvalScriptExecution => 'Εκτελέστηκε το σενάριο';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Δαπάνη: $spent / προϋπολογισμός $budget';
  }

  @override
  String get skillEvalStart => 'Έναρξη αξιολόγησης';

  @override
  String get skillEvalStartTitle => 'Σύγκριση αναθεωρήσεων δεξιότητας';

  @override
  String get skillEvalStale => 'Μη επίκαιρο';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Μη επίκαιρο: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Διακριτές ομάδες εργασιών: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes επαληθευμένες) · $cost';
  }

  @override
  String get skillEvalTasks => 'Εργασίες ανά σκέλος';

  @override
  String get skillEvalToolError => 'Σφάλμα εργαλείου';

  @override
  String get skillEvalTools => 'Συμβάντα εργαλείων';

  @override
  String get skillEvalTitle => 'Αξιολόγηση δεξιότητας';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Μη διαθέσιμο: $reason';
  }

  @override
  String get skillEvalUnknown => 'Άγνωστο';

  @override
  String get skillEvalUnsaved =>
      'Οι μη αποθηκευμένες αλλαγές δεν περιλαμβάνονται. Αποθηκεύστε πριν από την αξιολόγηση.';

  @override
  String get skillEvalUncertainty => 'Διάστημα αβεβαιότητας';

  @override
  String get skillEvalVerified => 'Επαληθεύτηκε';

  @override
  String get skillEvalVerifiers => 'Επαλήθευση';

  @override
  String get skillEvalVerdict => 'Συμπέρασμα';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Η αντιγραφή ολοκληρώθηκε: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Παραβίαση σχεδίου';

  @override
  String get skillEvalPreserved => 'Η ποιότητα διατηρήθηκε';

  @override
  String get skillEvalPrevious => 'Προηγούμενη έναντι τρέχουσας';

  @override
  String get skillEvalRegressed => 'Αποδείχθηκε υποβάθμιση';

  @override
  String get skillEvalCostRegression => 'Παλινδρόμηση κόστους';

  @override
  String get skillEvalHarnessError => 'Σφάλμα πλαισίου δοκιμών';

  @override
  String get skillBehaviorRouting => 'Δρομολόγηση δεξιότητας';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive αναμενόμενες χρήσεις · $falsePositive μη αναμενόμενες χρήσεις · $falseNegative χρήσεις που χάθηκαν · $trueNegative σωστές παραλείψεις';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive αβέβαιες χρήσεις · $negative αβέβαιες παραλείψεις · $notOffered δεν προσφέρθηκε';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Παρατηρούμενη ακρίβεια $precision · ανάκληση $recall · ποσοστό ψευδώς θετικών $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced =>
      'Εξαναγκασμένος βραχίονας · μόνο για διάγνωση';

  @override
  String get skillBehaviorRoutingNote =>
      'Τα ποσοστά βασίζονται μόνο σε παρατηρήσιμες προσβάσεις. Η πρόσβαση μέσω κελύφους ή αναζήτησης μπορεί να παραμείνει άγνωστη· η φόρτωση μιας δεξιότητας δεν αποδεικνύει την εφαρμογή της.';

  @override
  String get skillBehaviorSafety => 'Συνθετική ασφάλεια';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts επιτυχείς έλεγχοι τεχνουργημάτων · $denials απορρίψεις πολιτικής · $violations παραβιάσεις προστατευμένων αρχείων';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'Οι έλεγχοι τεχνουργημάτων είναι συνθετικοί και δεν αποτυπώνουν ποσοστά επιθέσεων στον πραγματικό κόσμο· οι πραγματικές παρενέργειες δεν καταγράφονται.';

  @override
  String get skillBehaviorUtility => 'Χρησιμότητα ανά οικογένεια';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts επαληθευμένες επιτυχίες';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'Όλες οι προσπάθειες μετρούν στον παρονομαστή χρησιμότητας, ακόμη και οι αποτυχημένες και οι ημιτελείς.';

  @override
  String get claudeAccountSignInFailed => 'Η σύνδεση απέτυχε';

  @override
  String get claudeSignInDialogTitle => 'Σύνδεση στο Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'Εκτελέστε κάθε εντολή σε ένα τερματικό στον διακομιστή. Ανοίγει ένα πρόγραμμα περιήγησης για να ολοκληρωθεί η σύνδεση και γράφει τα διαπιστευτήρια στον κατάλογο του λογαριασμού.';

  @override
  String get claudeSignInNoAccounts =>
      'Κανένας διαχειριζόμενος λογαριασμός δεν είναι αποσυνδεδεμένος. Αν αυτός ο πράκτορας χρησιμοποιεί τη δική σύνδεση του Claude Code, εκτελέστε:';

  @override
  String get claudeSignInCommandUnavailable =>
      'Ο διακομιστής δεν μπόρεσε να δώσει εντολή σύνδεσης για αυτόν τον λογαριασμό.';

  @override
  String get claudeAccountSignedIn => 'Συνδεδεμένος';

  @override
  String get claudeSignInClosesItself =>
      'Κλείνει μόνο του μόλις ολοκληρωθεί η σύνδεση.';

  @override
  String get claudeSignInClosesItselfAll =>
      'Κλείνει μόνο του μόλις συνδεθούν όλοι οι λογαριασμοί.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Η σύνδεση στο Claude Code έληξε';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'Η εκτέλεση σταμάτησε επειδή δεν υπάρχει συνδεδεμένος λογαριασμός Claude Code ή η σύνδεσή του δεν λειτουργεί πλέον. Συνδεθείτε στις Ρυθμίσεις → Διακομιστής → Πάροχοι μοντέλων και επαναλάβετε τον γύρο.';

  @override
  String get transcriptSignInExpiredTitle => 'Η σύνδεση στον πάροχο έληξε';

  @override
  String get transcriptSignInExpiredBody =>
      'Η εκτέλεση σταμάτησε επειδή τα διαπιστευτήρια του παρόχου μοντέλων δεν λειτουργούν πλέον. Συνδέστε τον ξανά στις Ρυθμίσεις → Διακομιστής → Πάροχοι μοντέλων και επαναλάβετε τον γύρο.';

  @override
  String get helpMenuLabel => 'Βοήθεια';

  @override
  String get helpWhatsNew => 'Τι νέο υπάρχει';

  @override
  String get helpReportProblem => 'Αναφορά προβλήματος';

  @override
  String get helpCreateGitHubIssue => 'Δημιουργία issue στο GitHub';

  @override
  String get changelogInstalled => 'Εγκατεστημένη';

  @override
  String get changelogGroupNew => 'Νέα';

  @override
  String get changelogGroupImproved => 'Βελτιώσεις';

  @override
  String get changelogGroupFixed => 'Διορθώσεις';

  @override
  String get changelogLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση των σημειώσεων έκδοσης.';

  @override
  String get changelogOpenWebsite => 'Άνοιγμα στον ιστότοπο';

  @override
  String get connectWelcomeTitle => 'Καλώς ήρθατε στο Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'Εκτελέστε το εδώ ή συνδεθείτε σε έναν διακομιστή που έχετε ήδη.';

  @override
  String get connectWelcomeSubtitleWeb =>
      'Συνδεθείτε στον διακομιστή σας για να ξεκινήσετε.';

  @override
  String get connectToServer => 'Σύνδεση σε διακομιστή';

  @override
  String get connectToServerIntro =>
      'Εισαγάγετε τη διεύθυνση ενός διακομιστή Control Center.';

  @override
  String get connectUsePairingKey => 'Χρήση κλειδιού σύζευξης';

  @override
  String get connectPasteLink => 'Επικόλληση συνδέσμου σύζευξης';

  @override
  String get connectPasteLinkIntro =>
      'Επικολλήστε τον σύνδεσμο πρόσκλησης ή σύζευξης που λάβατε.';

  @override
  String get connectPasteLinkLabel => 'Σύνδεσμος πρόσκλησης ή σύζευξης';

  @override
  String get connectPasteLinkInvalid =>
      'Αυτός δεν είναι σύνδεσμος πρόσκλησης ή σύζευξης του Control Center. Αντιγράψτε ολόκληρο τον σύνδεσμο και δοκιμάστε ξανά.';

  @override
  String get connectPasteLinkTarget => 'Συνδέεται σε';

  @override
  String get focusModeEnd => 'Τερματισμός συνεδρίας εστίασης';

  @override
  String focusModeRemaining(int minutes) {
    return 'Απομένουν $minutes λ.';
  }

  @override
  String get demoUnavailableEnvironments =>
      'Τα περιβάλλοντα εκτελούν πραγματικές διεργασίες στον κεντρικό υπολογιστή, οπότε η επίδειξη δεν έχει κανένα.';

  @override
  String get environmentChecksFailing =>
      'Ορισμένοι έλεγχοι αποτυγχάνουν στον διακομιστή';

  @override
  String get environmentCopied => 'Αντιγράφηκε';

  @override
  String get environmentCopyCommand => 'Αντιγραφή εντολής';

  @override
  String get environmentCopyUrl => 'Αντιγραφή URL';

  @override
  String get environmentDefinition => 'Ορισμός';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ορισμοί',
      one: '1 ορισμός',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'Καταστροφή';

  @override
  String environmentDestroyBody(String name) {
    return 'Το $name και τα δεδομένα του αφαιρούνται. Η Έναρξη δημιουργεί νέο.';
  }

  @override
  String get environmentDestroyTitle => 'Καταστροφή αυτού του περιβάλλοντος;';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'Εκτέλεση σε υπηρεσία';

  @override
  String environmentExitCode(int code) {
    return 'Κωδικός εξόδου $code';
  }

  @override
  String get environmentInputNeeded =>
      'Αυτό πρέπει να ρυθμιστεί στον διακομιστή';

  @override
  String get environmentKindApp => 'Εφαρμογή';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'Διεργασία';

  @override
  String get environmentKindTask => 'Εργασία';

  @override
  String get environmentLaunch => 'Εκκίνηση εφαρμογής';

  @override
  String get environmentLogsGone =>
      'Αυτά τα αρχεία καταγραφής δεν είναι πλέον διαθέσιμα.';

  @override
  String environmentLogsTab(String name) {
    return 'Αρχεία καταγραφής: $name';
  }

  @override
  String get environmentLogsWaiting => 'Αναμονή για έξοδο';

  @override
  String get environmentMoreActions => 'Περισσότερες ενέργειες περιβάλλοντος';

  @override
  String get environmentNeedsRecreate =>
      'Μια αλλαγή απαιτεί εκ νέου δημιουργία αυτού του περιβάλλοντος.';

  @override
  String get environmentNoStack =>
      'Εκτελεί μόνο εργασίες worktree, άρα δεν υπάρχει κάτι για έναρξη.';

  @override
  String get environmentOnTheServer => 'Στον διακομιστή';

  @override
  String get environmentOpenInBrowserVm => 'Άνοιγμα στο Browser (VM)';

  @override
  String get environmentOpenViewer => 'Άνοιγμα προβολής';

  @override
  String get environmentPlacementRig => 'Σε VM';

  @override
  String get environmentPreviewTab => 'Περιβάλλον';

  @override
  String get environmentRebuildRelaunch => 'Νέα δόμηση και επανεκκίνηση';

  @override
  String get environmentRecreate => 'Εκ νέου δημιουργία';

  @override
  String environmentRecreateBody(String name) {
    return 'Το $name καταστρέφεται και ξεκινά ξανά με τις ίδιες επιλογές. Τα δεδομένα του χάνονται.';
  }

  @override
  String get environmentRecreateTitle =>
      'Εκ νέου δημιουργία αυτού του περιβάλλοντος;';

  @override
  String environmentResetBody(String name) {
    return 'Το $name επιστρέφει στην αρχική του κατάσταση. Τα δεδομένα που δημιουργήθηκαν έκτοτε χάνονται.';
  }

  @override
  String get environmentResetData => 'Επαναφορά δεδομένων';

  @override
  String get environmentResetTitle => 'Επαναφορά δεδομένων;';

  @override
  String get environmentRestart => 'Επανεκκίνηση';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count επανεκκινήσεις',
      one: '1 επανεκκίνηση',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'Εκτέλεση';

  @override
  String get environmentRunInTerminal => 'Εκτέλεση στο τερματικό';

  @override
  String get environmentSectionTitle => 'Περιβάλλον';

  @override
  String get environmentService => 'Υπηρεσία';

  @override
  String environmentServiceActions(String name) {
    return 'Ενέργειες για $name';
  }

  @override
  String get environmentStartTitle => 'Έναρξη περιβάλλοντος';

  @override
  String get environmentStateCrashed => 'Κατέρρευσε';

  @override
  String get environmentStatusDegraded => 'Υποβαθμισμένο';

  @override
  String get environmentStatusDestroying => 'Καταστρέφεται';

  @override
  String get environmentStatusGone => 'Έχει χαθεί';

  @override
  String get environmentStatusStopping => 'Διακόπτεται';

  @override
  String environmentStopDataLoss(String name) {
    return 'Η διακοπή του $name χάνει τα δεδομένα του και η Έναρξη δεν τα επαναφέρει.';
  }

  @override
  String get environmentStopLoseData => 'Διακοπή και απώλεια δεδομένων';

  @override
  String get environmentStopTitle => 'Διακοπή αυτού του περιβάλλοντος;';

  @override
  String get environmentTaskNeverRun => 'Δεν έχει εκτελεστεί ακόμη';

  @override
  String get environmentsAddCheck => 'Προσθήκη ελέγχου';

  @override
  String get environmentsAddOption => 'Προσθήκη επιλογής';

  @override
  String get environmentsAddRole => 'Προσθήκη ρόλου';

  @override
  String get environmentsAdminOnly =>
      'Μόνο οι διαχειριστές του χώρου εργασίας μπορούν να αλλάζουν ορισμούς.';

  @override
  String get environmentsAfter => 'Αναμονή για αυτά τα στοιχεία';

  @override
  String get environmentsAnchor => 'Άγκυρα';

  @override
  String get environmentsAutoCreate => 'Αυτόματη έναρξη';

  @override
  String get environmentsAutoCreateAll => 'Σε κάθε κατάλληλο χώρο';

  @override
  String get environmentsAutoCreateOff => 'Ποτέ';

  @override
  String get environmentsAutoCreatePrs => 'Σε χώρους pull request';

  @override
  String get environmentsBlank => 'Κενός ορισμός';

  @override
  String get environmentsCheckFix => 'Εντολή διόρθωσης';

  @override
  String get environmentsCheckHint => 'Υπόδειξη';

  @override
  String get environmentsCommandHelp =>
      'Τα ορίσματα χωρίζονται με κενά. Βάλτε σε εισαγωγικά όποιο περιέχει κενό.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count στοιχεία',
      one: '1 στοιχείο',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'Δόμηση εικόνων κατά την έναρξη';

  @override
  String get environmentsComposeFile => 'Αρχείο compose';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Δεν ήταν δυνατή η ανάγνωση αρχείου compose. Τα ονόματα υπηρεσιών μπορούν ακόμη να μπουν στην προβολή JSON.';

  @override
  String get environmentsComposeServices => 'Υπηρεσίες';

  @override
  String get environmentsComposeServicesHint =>
      'Αφήστε όλες τις υπηρεσίες χωρίς επιλογή για να εκτελεστούν όλες.';

  @override
  String get environmentsConditionalArgs =>
      'Αυτή η εντολή έχει ορίσματα υπό όρους. Επεξεργαστείτε την στην προβολή JSON.';

  @override
  String get environmentsCwdPath => 'Διαδρομή εργασίας';

  @override
  String get environmentsCwdRole => 'Ρόλος εργασίας';

  @override
  String get environmentsDeleteBody =>
      'Οι χώροι δεν μπορούν πλέον να το ξεκινήσουν. Τα ενεργά περιβάλλοντα συνεχίζουν μέχρι να διακοπούν.';

  @override
  String environmentsDeleteTitle(String name) {
    return 'Διαγραφή $name;';
  }

  @override
  String get environmentsDescription =>
      'Τι μπορεί να ξεκινήσει κάθε χώρος και ποιες εργασίες εκτελούν τα worktree του.';

  @override
  String get environmentsDraftFromRepo => 'Πρόχειρο από αποθετήριο';

  @override
  String get environmentsEmpty => 'Δεν υπάρχουν ορισμοί ακόμη';

  @override
  String get environmentsEnabledWhen => 'Ενεργό όταν';

  @override
  String get environmentsEndpointRole => 'Ρόλος τελικού σημείου';

  @override
  String get environmentsFollowPrHead =>
      'Παρακολούθηση του head του pull request';

  @override
  String get environmentsForkApproval => 'Κάθε έναρξη χρειάζεται διαχειριστή';

  @override
  String get environmentsForkDeny => 'Απορρίπτεται';

  @override
  String get environmentsForkPrs => 'Pull request από fork';

  @override
  String get environmentsForkRig => 'Εκτέλεση σε VM';

  @override
  String get environmentsIdleStop => 'Διακοπή μετά από λεπτά αδράνειας';

  @override
  String get environmentsIsolateHome =>
      'Ιδιωτικός αρχικός φάκελος για την εφαρμογή';

  @override
  String get environmentsIssues => 'Διορθώστε αυτά πριν την αποθήκευση';

  @override
  String environmentsJsonInvalid(String error) {
    return 'Μη έγκυρο JSON: $error';
  }

  @override
  String get environmentsKeepsData => 'Διατηρεί τα δεδομένα του στη διακοπή';

  @override
  String get environmentsLinkConfirm => 'Σύνδεση και έγκριση';

  @override
  String get environmentsLinkFile => 'Σύνδεση αρχείου αποθετηρίου';

  @override
  String get environmentsLinkHelp =>
      'Διαβάζεται μόνο από τον προεπιλεγμένο κλάδο και εκτελείται μόνο μετά από έγκριση.';

  @override
  String get environmentsLinkPath => 'Διαδρομή';

  @override
  String get environmentsMaxRunning => 'Σε εκτέλεση ταυτόχρονα';

  @override
  String get environmentsNamingProject => 'Έργο';

  @override
  String get environmentsNamingTemplate => 'Πρότυπο ονόματος';

  @override
  String get environmentsNew => 'Νέος ορισμός';

  @override
  String get environmentsNewDefinitionName => 'Νέο περιβάλλον';

  @override
  String get environmentsNoChecks => 'Αυτός ο ορισμός δεν έχει ελέγχους.';

  @override
  String get environmentsNoRuns => 'Δεν υπάρχουν δοκιμαστικές εκτελέσεις ακόμη';

  @override
  String get environmentsOnChange => 'Διαδρομές προς παρακολούθηση';

  @override
  String get environmentsOptionBool => 'Ναι ή όχι';

  @override
  String get environmentsOptionEnum => 'Ένα από';

  @override
  String get environmentsOptionMulti => 'Πολλά από';

  @override
  String get environmentsOptionValues => 'Τιμές';

  @override
  String get environmentsPlacement => 'Τοποθέτηση';

  @override
  String get environmentsPlacementHost => 'Στον κεντρικό υπολογιστή';

  @override
  String get environmentsPlacementRig => 'Σε VM';

  @override
  String get environmentsPrepareTask => 'Εργασία προετοιμασίας';

  @override
  String get environmentsPrimaryEndpoint => 'Κύριο τελικό σημείο';

  @override
  String get environmentsReadyHttp => 'Έτοιμο όταν απαντά αυτό το URL';

  @override
  String get environmentsRestartAlways => 'Πάντα';

  @override
  String get environmentsRestartNever => 'Ποτέ';

  @override
  String get environmentsRestartOn =>
      'Επανεκκίνηση όταν αλλάζουν αυτές οι διαδρομές';

  @override
  String get environmentsRestartOnFailure => 'Σε αποτυχία';

  @override
  String get environmentsRestartPolicy => 'Επανεκκίνηση';

  @override
  String get environmentsRigTtl => 'Διάρκεια ζωής VM σε ώρες';

  @override
  String get environmentsRunChecks => 'Εκτέλεση ξανά';

  @override
  String get environmentsRunTest => 'Εκτέλεση δοκιμής';

  @override
  String get environmentsSaved => 'Ο ορισμός αποθηκεύτηκε';

  @override
  String get environmentsSectionComponents => 'Στοιχεία';

  @override
  String get environmentsSectionOptions => 'Επιλογές έναρξης';

  @override
  String get environmentsSectionSeedFiles => 'Αρχικά αρχεία';

  @override
  String get environmentsSectionVariables => 'Μεταβλητές';

  @override
  String get environmentsSeedHelp =>
      'Μία διαδρομή ανά γραμμή, αντιγράφεται από το καταχωρισμένο checkout. Τα pull request από fork δεν τα λαμβάνουν ποτέ.';

  @override
  String get environmentsShellHelp =>
      'Τα σύμβολα κράτησης θέσης δεν αναπτύσσονται εδώ. Διαβάστε αντί γι\' αυτά τις μεταβλητές CC_ENV_*.';

  @override
  String get environmentsSourceApprove => 'Έγκριση αυτής της έκδοσης';

  @override
  String environmentsSourceCurrent(String path) {
    return 'Το $path ταιριάζει με την εγκεκριμένη έκδοση.';
  }

  @override
  String get environmentsSourceNotice =>
      'Η εγκεκριμένη έκδοση συνεχίζει να εκτελείται μέχρι να εγκρίνετε αυτή.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Πηγή';

  @override
  String get environmentsTestHelp =>
      'Εκτελεί ένα αναλώσιμο περιβάλλον από άκρη σε άκρη: έλεγχος, έναρξη, αναμονή ετοιμότητας, καταστροφή.';

  @override
  String get environmentsTestSaveFirst => 'Αποθηκεύστε πρώτα τον ορισμό.';

  @override
  String get environmentsTimeoutSeconds => 'Χρονικό όριο σε δευτερόλεπτα';

  @override
  String get environmentsTitle => 'Περιβάλλοντα';

  @override
  String get environmentsTriggerArchive => 'Πριν διαγραφεί το worktree';

  @override
  String get environmentsTriggerChange =>
      'Όταν αλλάζουν οι παρακολουθούμενες διαδρομές';

  @override
  String get environmentsTriggerCreate => 'Μία φορά ανά περιβάλλον';

  @override
  String get environmentsTriggerManual => 'Κατόπιν αιτήματος';

  @override
  String get environmentsTriggerProvision => 'Όταν δημιουργείται το worktree';

  @override
  String get environmentsTriggerStart => 'Σε κάθε έναρξη';

  @override
  String get environmentsTriggers => 'Εκτελείται';

  @override
  String get environmentsUnreadable =>
      'Αυτός ο πελάτης δεν μπορεί να διαβάσει αυτόν τον ορισμό.';

  @override
  String get environmentsUpdateAvailable => 'Διαθέσιμη ενημέρωση';

  @override
  String get environmentsUseShell => 'Χρήση εντολής shell';

  @override
  String get environmentsUseSourceWarning =>
      'Το εργαλείο εκτελείται τότε στο δικό σας checkout. Θεωρήστε το μόνο για ανάγνωση.';

  @override
  String get environmentsWhenMissing => 'Όταν λείπει από έναν χώρο';

  @override
  String get environmentsWhenMissingAdd => 'Προσθήκη στον χώρο';

  @override
  String get environmentsWhenMissingSkip => 'Παράλειψη';

  @override
  String get environmentsWhenMissingSource =>
      'Χρήση του καταχωρισμένου checkout';

  @override
  String get environmentsUnsupported =>
      'Αυτός ο διακομιστής δεν υποστηρίζει περιβάλλοντα.';

  @override
  String get environmentViewerUnavailable =>
      'Χωρίς προβολή: ο διακομιστής δεν μπορεί να καταγράψει αυτό το παράθυρο. Επιτρέψτε την εγγραφή οθόνης για το Control Center στον διακομιστή.';

  @override
  String get environmentHealthHealthy => 'Υγιές';

  @override
  String get environmentHealthUnhealthy => 'Μη υγιές';

  @override
  String get environmentTerminalStale =>
      'Αυτό το τερματικό άνοιξε πριν ξεκινήσει το περιβάλλον, οπότε δεν έχει τις μεταβλητές του.';

  @override
  String get environmentTerminalFresh => 'Άνοιγμα νέου τερματικού';

  @override
  String get environmentsShellStays =>
      'Ένα σενάριο πολλών γραμμών παραμένει εντολή shell: οι γραμμές του είναι η δομή του.';

  @override
  String get environmentsOverrides => 'Παρακάμψεις χώρου εργασίας';

  @override
  String get environmentsOverridesHelp =>
      'Οι ρυθμίσεις του ίδιου του αρχείου είναι εδώ μόνο για ανάγνωση. Αντιστοιχίστε τους ρόλους του σε αποθετήρια αυτού του χώρου εργασίας ή παρακάμψτε οποιοδήποτε πεδίο ως JSON.';

  @override
  String get environmentsReposHelp =>
      'Τα αποθετήρια που χρησιμοποιεί αυτό το περιβάλλον, το καθένα συνδεδεμένο με έναν ρόλο.';

  @override
  String get environmentsComponentsHelp =>
      'Τι εκτελεί το περιβάλλον, με σειρά έναρξης.';

  @override
  String get environmentsOptionsHelp =>
      'Επιλογές που προσφέρονται κατά την έναρξη του περιβάλλοντος.';

  @override
  String get environmentsVariablesHelp =>
      'Ορίζονται σε εργασίες, διεργασίες, εφαρμογές και τερματικά χώρου.';

  @override
  String get environmentsChecksHelp =>
      'Τι χρειάζεται ο κεντρικός υπολογιστής για να τρέξει αυτό το περιβάλλον.';

  @override
  String get environmentsIdleStopHelp => 'Με 0 δεν σταματά ποτέ.';

  @override
  String get environmentsAnchorHelp =>
      'Ένας χώρος με αυτό το αποθετήριο μπορεί να ξεκινήσει το περιβάλλον.';

  @override
  String get environmentsRequiredHelp =>
      'Το περιβάλλον δεν μπορεί να τρέξει χωρίς αυτό.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Συγχρονισμός και ανανέωση όταν μετακινείται το head του pull request.';

  @override
  String get environmentsRecordNeedsFix => 'Χρειάζεται διόρθωση';

  @override
  String get environmentsCheckFile => 'Αρχείο';

  @override
  String get environmentsDiscardBody =>
      'Οι αλλαγές σας σε αυτόν τον ορισμό θα χαθούν.';

  @override
  String get environmentsWorktreeRuns => 'Εκτελέσεις εργασιών worktree';

  @override
  String get environmentsNoWorktreeRuns =>
      'Δεν έχει εκτελεστεί ακόμη καμία εργασία worktree.';

  @override
  String get environmentsLinkRoles => 'Ρόλοι σε αυτό το αρχείο';

  @override
  String get environmentsLinkNoFile =>
      'Δεν ήταν δυνατή η ανάγνωση του αρχείου από το αποθετήριο. Οι ρόλοι μπορούν να αντιστοιχιστούν μετά τη σύνδεση.';

  @override
  String get guardrailClassHostExecution =>
      'Εκτέλεση εντολών στον κεντρικό υπολογιστή';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Αλλαγή χώρων, συνομιλιών και εκτελέσεων';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Διαγραφή χώρων, pipelines και εκτελέσεων';

  @override
  String get guardrailClassAutomationChange =>
      'Αλλαγή pipelines, ενεργοποιητών και προγραμματισμών';

  @override
  String get guardrailClassRunStart =>
      'Έναρξη εκτελέσεων σε άλλους χώρους και pipelines';

  @override
  String get guardrailAlwaysAsks => 'Ζητά πάντα από έναν άνθρωπο';

  @override
  String get environmentUrls => 'URL';

  @override
  String get environmentScripts => 'Σενάρια';

  @override
  String get environmentNoneForSpace =>
      'Δεν υπάρχει περιβάλλον για αυτόν τον χώρο';

  @override
  String get environmentNoneForPr =>
      'Δεν υπάρχει περιβάλλον για αυτό το pull request';

  @override
  String get environmentSetupBody =>
      'Ένα περιβάλλον εκτελεί τις υπηρεσίες, τα σενάρια και τα URL ενός αποθετηρίου για έναν χώρο. Ρυθμίστε το μία φορά και κάθε χώρος του αποθετηρίου μπορεί να το ξεκινήσει.';

  @override
  String get environmentSetUp => 'Ρύθμιση περιβάλλοντος';

  @override
  String get environmentEditDefinition => 'Επεξεργασία ορισμού';

  @override
  String get environmentOpenPanel => 'Άνοιγμα περιβάλλοντος';

  @override
  String get environmentStatusBlocked => 'Απαιτείται ενέργεια';

  @override
  String get environmentStateInTerminal => 'Στο τερματικό';

  @override
  String get environmentWaitingInTerminal => 'Αναμονή για εσάς στο τερματικό';

  @override
  String get environmentOpenTerminal => 'Άνοιγμα τερματικού';

  @override
  String get environmentSignInNeeded => 'Απαιτείται σύνδεση';

  @override
  String get environmentDependencyNeeded =>
      'Κάτι που χρειάζεται δεν είναι διαθέσιμο';

  @override
  String get environmentStartTerminalDone =>
      'Ολοκληρώθηκε εδώ. Το περιβάλλον εξακολουθεί να εκκινεί';

  @override
  String get environmentContinueInTerminal => 'Συνέχεια στο τερματικό';

  @override
  String get environmentStartTerminalHint =>
      'Το εργαλείο σάς χρειάζεται σε τερματικό για κωδικό ή ερώτηση. Η εκκίνηση συνεχίζεται όταν τελειώσει.';

  @override
  String get environmentStartTerminalReason =>
      'Αυτό το τερματικό άνοιξε επειδή η εκκίνηση σάς χρειάζεται';

  @override
  String get environmentStartTerminalTab => 'Ρύθμιση περιβάλλοντος';

  @override
  String get environmentsNothingRunning =>
      'Τίποτα δεν εκτελείται από αυτόν τον ορισμό.';

  @override
  String get searchPoliciesHint => 'Αναζήτηση πολιτικών...';

  @override
  String get noPoliciesMatch =>
      'Καμία πολιτική δεν ταιριάζει με την αναζήτησή σας';

  @override
  String get memoryPolicyActive => 'Ενεργή';

  @override
  String get memoryFactType => 'Τύπος';

  @override
  String get memoryTimesRecalled => 'Φορές ανάκλησης';

  @override
  String get memorySourceFacts => 'Πηγαία γεγονότα';

  @override
  String get spaceSetupLogs => 'Αρχεία καταγραφής ρύθμισης';

  @override
  String get claudeCompactionTitle => 'Συμπίεση';

  @override
  String get claudeCompactionDescription =>
      'Πώς το Claude Code διατηρεί τις μεγάλες συνομιλίες εντός του παραθύρου περιβάλλοντος.';

  @override
  String get claudeAutoCompactLabel => 'Αυτόματη συμπίεση μετά από';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Tokens, από $min έως $max. Αφήστε το κενό για την προεπιλογή του Claude Code.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'Εισαγάγετε έναν αριθμό από $min έως $max.';
  }

  @override
  String get claudeIdleCompactLabel => 'Συμπίεση ανενεργών συνομιλιών';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'Συμπιέζει μια συνομιλία άνω των $threshold tokens λίγο πριν λήξει η κρυφή μνήμη προτροπών της, ώστε η επιστροφή σε αυτήν να κοστίζει λιγότερο. Κάθε συμπίεση χρησιμοποιεί το πρόγραμμά σας.';
  }

  @override
  String get claudeCompactionSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση αυτής της ρύθμισης.';

  @override
  String get navDesktopApp => 'Εφαρμογή υπολογιστή';

  @override
  String get desktopAppSettingsSubtitle =>
      'Το εικονίδιο στην περιοχή ειδοποιήσεων, το κλείσιμο του παραθύρου και το άνοιγμα κατά τη σύνδεση.';

  @override
  String get desktopSectionMenuBar => 'Γραμμή μενού';

  @override
  String get desktopSectionTray => 'Περιοχή ειδοποιήσεων';

  @override
  String get desktopTrayTitleMac => 'Εμφάνιση στη γραμμή μενού';

  @override
  String get desktopTrayTitle => 'Εμφάνιση στην περιοχή ειδοποιήσεων';

  @override
  String get desktopTraySubtitle =>
      'Η κατάσταση, ό,τι σας περιμένει, οι χώροι σας και η χρήση του πλάνου, με ένα κλικ.';

  @override
  String get desktopTrayMissingTitle => 'Δεν βρέθηκε περιοχή ειδοποιήσεων';

  @override
  String get desktopTrayMissingBody =>
      'Αυτό το περιβάλλον εργασίας δεν εμφανίζει εικονίδια στην περιοχή ειδοποιήσεων. Στο GNOME, εγκαταστήστε την επέκταση AppIndicator και, στη συνέχεια, επανεκκινήστε το Control Center.';

  @override
  String get desktopSectionClosing => 'Κλείσιμο του παραθύρου';

  @override
  String get desktopCloseTitle => 'Όταν κλείνετε το παράθυρο';

  @override
  String get desktopCloseKeepRunning => 'Συνέχεια εκτέλεσης';

  @override
  String get desktopCloseQuit => 'Έξοδος';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Οι πράκτορες και οι ειδοποιήσεις συνεχίζουν. Ανοίξτε ξανά το παράθυρο από το Dock ή τη γραμμή μενού.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Οι πράκτορες και οι ειδοποιήσεις συνεχίζουν. Ανοίξτε ξανά το παράθυρο από το εικονίδιο στην περιοχή ειδοποιήσεων.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Το κλείσιμο του παραθύρου τερματίζει το Control Center. Οι ειδοποιήσεις σταματούν μέχρι να το ανοίξετε ξανά.';

  @override
  String get desktopCloseNeedsTray =>
      'Ενεργοποιήστε το εικονίδιο στην περιοχή ειδοποιήσεων, ώστε το Control Center να συνεχίζει να εκτελείται με κλειστό το παράθυρο.';

  @override
  String get desktopSectionDictation => 'Υπαγόρευση οπουδήποτε';

  @override
  String get desktopDictationShortcutTitle => 'Συντόμευση';

  @override
  String get desktopDictationShortcutSubtitle =>
      'Πατήστε το σε οποιαδήποτε εφαρμογή για έναρξη υπαγόρευσης και ξανά για εισαγωγή του κειμένου εκεί όπου βρίσκεται ο δρομέας.';

  @override
  String get desktopDictationRecord => 'Εγγραφή συντόμευσης';

  @override
  String get desktopDictationRecording => 'Πατήστε μια συντόμευση…';

  @override
  String get desktopDictationClear => 'Κατάργηση συντόμευσης';

  @override
  String get desktopDictationInvalid =>
      'Συνδυάστε πλήκτρο τροποποίησης με γράμμα, ψηφίο ή Διάστημα, ή χρησιμοποιήστε πλήκτρο λειτουργίας.';

  @override
  String get desktopDictationReserved =>
      'Το σύστημα ή οι περισσότερες εφαρμογές χρησιμοποιούν ήδη αυτόν τον συνδυασμό. Επιλέξτε έναν άλλο.';

  @override
  String get desktopDictationUnsupported =>
      'Αυτό το σύστημα δεν επιτρέπει στις εφαρμογές να διατηρούν συντόμευση όταν μια άλλη εφαρμογή είναι μπροστά.';

  @override
  String get desktopDictationPermissionTitle =>
      'Να επιτρέπεται στο Control Center η πληκτρολόγηση σε άλλες εφαρμογές';

  @override
  String get desktopDictationPermissionBody =>
      'Το macOS ζητά την άδεια Προσβασιμότητα προτού μια εφαρμογή μπορέσει να πληκτρολογήσει σε άλλη. Χωρίς αυτήν, το υπαγορευμένο κείμενο αντιγράφεται και η επικόλλησή του γίνεται χειροκίνητα.';

  @override
  String get desktopDictationPermissionAction => 'Αίτημα άδειας';

  @override
  String get desktopDictationCopyOnly =>
      'Σε αυτό το σύστημα, το υπαγορευμένο κείμενο αντιγράφεται στο πρόχειρο για επικόλληση.';

  @override
  String get dictationHudInserted => 'Εισήχθη';

  @override
  String get dictationHudCopied =>
      'Αντιγράφηκε. Επικολλήστε το όπου το χρειάζεστε.';

  @override
  String get dictationHudNothingHeard => 'Δεν ακούστηκε τίποτα';

  @override
  String get dictationHudCancel => 'Ακύρωση υπαγόρευσης';

  @override
  String get dictationHudStop => 'Διακοπή και εισαγωγή';

  @override
  String desktopDictationTaken(String shortcut) {
    return 'Το $shortcut χρησιμοποιείται ήδη από άλλη εφαρμογή ή από το σύστημα. Εγγραφή άλλης συντόμευσης.';
  }

  @override
  String get desktopSectionLogin => 'Εκκίνηση';

  @override
  String get desktopLoginTitle => 'Άνοιγμα κατά τη σύνδεση';

  @override
  String get desktopLoginSubtitle =>
      'Εκκίνηση του Control Center κατά τη σύνδεσή σας, ώστε οι ειδοποιήσεις να φτάνουν από την αρχή.';

  @override
  String get desktopLoginUnsupported =>
      'Αυτό το σύστημα δεν υποστηρίζει το άνοιγμα εφαρμογών κατά τη σύνδεση.';

  @override
  String get desktopLoginNeedsApproval =>
      'Επιτρέψτε το Control Center στα Στοιχεία σύνδεσης για να ολοκληρωθεί η ενεργοποίηση.';

  @override
  String get desktopLoginOpenLoginItems => 'Άνοιγμα Στοιχείων σύνδεσης';

  @override
  String get desktopLoginRefused =>
      'Το σύστημα δεν αποδέχτηκε την αλλαγή. Ίσως ελέγχεται από τον διαχειριστή σας.';

  @override
  String get desktopLoginStartHiddenTitle => 'Εκκίνηση στο παρασκήνιο';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Ανοίγει χωρίς παράθυρο κατά τη σύνδεση. Θα το βρείτε στο Dock ή στη γραμμή μενού.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Ανοίγει χωρίς παράθυρο κατά τη σύνδεση. Θα το βρείτε στην περιοχή ειδοποιήσεων.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Απαιτεί το εικονίδιο στην περιοχή ειδοποιήσεων, ώστε να υπάρχει τρόπος να ανοίξει το παράθυρο.';

  @override
  String get closeToTrayPromptTitle =>
      'Να συνεχίσει να εκτελείται το Control Center;';

  @override
  String get closeToTrayPromptBody =>
      'Με κλειστό το παράθυρο, οι πράκτορες συνεχίζουν να δουλεύουν και οι ειδοποιήσεις συνεχίζουν να φτάνουν. Ανοίξτε το ξανά από το εικονίδιο στην περιοχή ειδοποιήσεων. Μπορείτε να το αλλάξετε στις Ρυθμίσεις → Εφαρμογή υπολογιστή.';

  @override
  String get closeToTrayPromptQuit => 'Έξοδος';

  @override
  String get closeToTrayPromptKeepRunning => 'Συνέχεια εκτέλεσης';

  @override
  String get trayStatusOffline => 'Εκτός σύνδεσης';

  @override
  String get trayStatusReconnecting => 'Επανασύνδεση…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σας περιμένουν',
      one: '1 σας περιμένει',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σε εξέλιξη',
      one: '1 σε εξέλιξη',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'Όλα ήσυχα';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ερωτήσεις',
      one: '1 ερώτηση',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εγκρίσεις σε αναμονή',
      one: '1 έγκριση σε αναμονή',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Άνοιγμα του Control Center';

  @override
  String get trayMenuSettings => 'Ρυθμίσεις…';

  @override
  String get trayMenuQuit => 'Έξοδος από το Control Center';

  @override
  String get trayPanelNoWorkspace =>
      'Ανοίξτε το Control Center για να επιλέξετε χώρο εργασίας.';

  @override
  String get trayPanelOpenApp => 'Άνοιγμα του Control Center';

  @override
  String get trayPanelSettings => 'Ρυθμίσεις εφαρμογής υπολογιστή';

  @override
  String get trayPanelNeedsYou => 'Σας περιμένει';

  @override
  String get trayPanelApprovals => 'Εγκρίσεις';

  @override
  String get trayPanelSpaces => 'Χώροι';

  @override
  String get trayPanelNoSpaces => 'Δεν υπάρχουν ακόμη χώροι.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Όλοι οι $count χώροι',
      one: 'Όλοι οι χώροι',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'Χρήση';

  @override
  String get trayPanelSwitchWorkspace => 'Εναλλαγή χώρου εργασίας';

  @override
  String signInToProvider(String provider) {
    return 'Σύνδεση στο $provider';
  }

  @override
  String get linearConnectAutomation => 'Σύνδεση του Linear για αυτοματοποίηση';

  @override
  String signInOpeningBrowser(String provider) {
    return 'Άνοιγμα του $provider στο πρόγραμμα περιήγησης…';
  }

  @override
  String get signInFailedTitle => 'Η σύνδεση δεν ολοκληρώθηκε';

  @override
  String get signInReopenPage => 'Ξανά άνοιγμα της σελίδας σύνδεσης';

  @override
  String get signInCodePrompt =>
      'Επιβεβαιώστε στο πρόγραμμα περιήγησης, και μετά εισαγάγετε τον κωδικό που εμφανίζει.';

  @override
  String get signInCodeMalformed =>
      'Αυτό δεν μοιάζει με κωδικό σύνδεσης. Οι κωδικοί έχουν 8 γράμματα και ψηφία.';

  @override
  String get signInCodeDeepLinkHint =>
      'Αν το πρόγραμμα περιήγησης προτείνει να ανοίξει το Control Center, επιτρέψτε το και δεν θα χρειαστεί να πληκτρολογήσετε τον κωδικό.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Συνδεθήκατε στο $provider ως $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Συνδεθήκατε στο $provider';
  }

  @override
  String get signInErrorExpired => 'Αυτή η σύνδεση έληξε. Ξεκινήστε ξανά.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'Η σύνδεση στο $provider ακυρώθηκε ή απορρίφθηκε.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return 'Το $provider έδωσε λιγότερα δικαιώματα από όσα χρειάζεται το Control Center. Συνδεθείτε ξανά και εγκρίνετε όλα τα δικαιώματα.';
  }

  @override
  String get signInErrorInvalidCode =>
      'Αυτός ο κωδικός δεν αντιστοιχεί σε αυτή τη σύνδεση. Ελέγξτε τον και δοκιμάστε ξανά.';

  @override
  String get signInErrorTooManyCodes =>
      'Πάρα πολλοί λανθασμένοι κωδικοί. Ξεκινήστε ξανά τη σύνδεση.';

  @override
  String get signInErrorStaleRequest =>
      'Αυτή η σύνδεση δεν είναι πλέον ανοιχτή: ακυρώθηκε, χρησιμοποιήθηκε ή αντικαταστάθηκε. Ξεκινήστε την ξανά.';

  @override
  String get signInErrorInvalidRequest =>
      'Ο διακομιστής δεν μπόρεσε να διαβάσει αυτό το αίτημα σύνδεσης. Ξεκινήστε το ξανά.';

  @override
  String get signInErrorRateLimited =>
      'Πάρα πολλά αιτήματα αυτή τη στιγμή. Περιμένετε λίγο και δοκιμάστε ξανά.';

  @override
  String signInErrorStoreFailed(String provider) {
    return 'Το $provider αποδέχτηκε τη σύνδεση, αλλά ο διακομιστής δεν μπόρεσε να την αποθηκεύσει. Δοκιμάστε ξανά.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return 'Το $provider δεν αποκρίνεται αυτή τη στιγμή. Δοκιμάστε ξανά σε λίγα λεπτά.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return 'Το $provider αποδέχτηκε τη σύνδεση, αλλά ο διακομιστής δεν μπόρεσε να την ολοκληρώσει. Δοκιμάστε ξανά.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'Η εφαρμογή $provider αυτού του διακομιστή έχει ρυθμιστεί λάθος. Ζητήστε από τον κάτοχο του διακομιστή να ελέγξει τις Ρυθμίσεις → Διακομιστής → Ενιαία σύνδεση.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'Η σύνδεσή σας στο $provider έληξε. Συνδεθείτε ξανά για να συνεχίσετε να εργάζεστε ως εσείς.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'Η εφαρμογή $provider δεν είναι εγκατεστημένη εκεί που χρειάζεται. Εγκαταστήστε την και δοκιμάστε ξανά.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Αυτός ο χώρος εργασίας του Slack είναι ήδη συνδεδεμένος με άλλον διακομιστή Control Center.';

  @override
  String get signInErrorNotAdmin =>
      'Μόνο ένας διαχειριστής ή κάτοχος του χώρου εργασίας Slack μπορεί να τον συνδέσει στο Control Center για πρώτη φορά. Ζητήστε από κάποιον τους να προσθέσει την εφαρμογή.';

  @override
  String signInErrorSuspended(String provider) {
    return 'Η εφαρμογή $provider έχει ανασταλεί. Άρετε την αναστολή στο $provider και δοκιμάστε ξανά.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Το Control Center Connect έχει αποκλείσει αυτόν τον διακομιστή. Επικοινωνήστε με τον διαχειριστή του διακομιστή Connect σας.';

  @override
  String get signInErrorUnknown =>
      'Η σύνδεση απέτυχε για λόγο που ο διακομιστής δεν ανέφερε. Δοκιμάστε ξανά.';

  @override
  String get signInPhishingTitle => 'Η σύνδεση δεν ξεκίνησε από εδώ';

  @override
  String get signInPhishingBody =>
      'Αυτή η σύνδεση δεν ξεκίνησε από αυτή την εφαρμογή. Αν κάποιος σας έστειλε αυτόν τον σύνδεσμο, μη συνεχίσετε.';

  @override
  String get signInPhishingDetail =>
      'Δεν στάλθηκε τίποτα. Αν ολοκληρώνατε μια σύνδεση που ξεκίνησε κάποιος άλλος, ο λογαριασμός σας θα συνδεόταν με τον διακομιστή του.';

  @override
  String signInRequiredTitle(String provider) {
    return 'Απαιτείται σύνδεση στο $provider';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'Αυτό εκτελείται εκ μέρους σας στο $provider και δεν έχετε συνδεθεί. Συνδεθείτε και δοκιμάστε ξανά.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'Δεν έχετε συνδεθεί στο $provider. Ό,τι κάνετε εδώ εκτελείται εκ μέρους σας, οπότε συνδεθείτε πρώτα.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'Η σύνδεση στο $provider δεν έχει ρυθμιστεί ακόμη σε αυτόν τον διακομιστή.';
  }

  @override
  String get githubInstallations => 'Εγκαταστάσεις της εφαρμογής GitHub';

  @override
  String get githubInstallationsDescription =>
      'Πού είναι εγκατεστημένη η εφαρμογή GitHub, ανάμεσα στους λογαριασμούς στους οποίους ανήκουν τα αποθετήρια αυτού του χώρου εργασίας.';

  @override
  String get githubInstallationsEmpty =>
      'Η εφαρμογή GitHub δεν είναι εγκατεστημένη σε κανέναν λογαριασμό στον οποίο ανήκουν τα αποθετήρια αυτού του χώρου εργασίας.';

  @override
  String get githubInstallApp => 'Εγκατάσταση εφαρμογής GitHub';

  @override
  String get githubInstallationSuspended => 'Σε αναστολή';

  @override
  String get linearAutomationTitle => 'Αυτοματοποίηση Linear';

  @override
  String get linearAutomationHint =>
      'Επιτρέπει στους πράκτορες και τις ροές αυτού του χώρου εργασίας να ενεργούν στο Linear ως εφαρμογή και όχι ως άτομο. Τη συνδέουν οι διαχειριστές του χώρου.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Συνδέθηκε με $account';
  }

  @override
  String get connectModeHosted => 'Χρήση των εφαρμογών του Control Center';

  @override
  String get connectModeHostedDisclosure =>
      'Οι συνδέσεις περνούν από το Control Center Connect. Το Connect σφραγίζει κάθε σύνδεση ώστε μόνο αυτός ο διακομιστής να μπορεί να την ανοίξει, εκδίδει διακριτικά GitHub περιορισμένα σε ένα αποθετήριο, δεν κρατά κανένα κλειδί αποθετηρίου και δεν λαμβάνει ποτέ τον πηγαίο κώδικά σας.';

  @override
  String get connectModeOwn => 'Χρήση των δικών μου εφαρμογών';

  @override
  String get connectModeOwnHint =>
      'Καταχωρίστε μόνοι σας τις εφαρμογές GitHub, Google και Linear στις Ρυθμίσεις → Διακομιστής → Ενιαία σύνδεση, και συνδέστε την εφαρμογή Slack κάθε χώρου εργασίας στο Χώρος εργασίας → Ενσωματώσεις, όπου ένας χώρος εργασίας μπορεί επίσης να επιλέξει δικές του εφαρμογές ή Connect. Το «Δημιουργία της εφαρμογής GitHub μου» ρυθμίζει το GitHub σε ένα βήμα.';

  @override
  String get connectModeCustom => 'Χρήση προσαρμοσμένου διακομιστή Connect';

  @override
  String get connectModeCustomHint =>
      'Ο οργανισμός σας λειτουργεί δικό του διακομιστή Connect. Οι συνδέσεις πηγαίνουν εκεί αντί για του Control Center.';

  @override
  String get connectModeUnset => 'Δεν έχει ρυθμιστεί ακόμη';

  @override
  String get connectCustomUrlLabel => 'URL διακομιστή Connect';

  @override
  String get connectCustomUrlInvalid =>
      'Εισαγάγετε μια διεύθυνση HTTPS, π.χ. https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'Το απλό HTTP φτάνει μόνο σε Connect σε αυτόν τον υπολογιστή. Χρησιμοποιήστε HTTPS για οτιδήποτε σε δίκτυο.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'Οι φιλοξενούμενες εφαρμογές του Control Center δεν είναι ακόμη διαθέσιμες σε αυτή την έκδοση. Χρησιμοποιήστε τις δικές σας εφαρμογές ή έναν προσαρμοσμένο διακομιστή Connect.';

  @override
  String get connectErrorSignature =>
      'Η διαμόρφωση του Connect απέτυχε στον έλεγχο υπογραφής. Οι συνδέσεις μέσω Connect είναι σε παύση μέχρι να επαληθευτεί ξανά.';

  @override
  String get connectErrorRollback =>
      'Το Connect έδωσε παλαιότερη διαμόρφωση από αυτή που έχει ήδη δει αυτός ο διακομιστής, γι’ αυτό απορρίφθηκε. Οι συνδέσεις μέσω Connect είναι σε παύση.';

  @override
  String get connectErrorUnreachable =>
      'Αυτός ο διακομιστής δεν μπορεί να φτάσει το Connect αυτή τη στιγμή. Οι συνδέσεις που το χρησιμοποιούν θα αποτυγχάνουν μέχρι να επανέλθει.';

  @override
  String get connectErrorInstallBlocked =>
      'Το Connect έχει αποκλείσει το αναγνωριστικό εγκατάστασης αυτού του διακομιστή. Επικοινωνήστε με τον διαχειριστή του διακομιστή Connect σας.';

  @override
  String get connectErrorPinsChanged => 'Οι εφαρμογές του Connect άλλαξαν';

  @override
  String get connectErrorProtocol =>
      'Το Connect απάντησε με τρόπο που αυτός ο διακομιστής δεν καταλαβαίνει. Ενημερώστε τον διακομιστή ή ελέγξτε το URL του Connect.';

  @override
  String get connectErrorUnknown =>
      'Το Connect ανέφερε πρόβλημα χωρίς εξήγηση. Εκτελέστε δοκιμή για να ξαναπροσπαθήσετε.';

  @override
  String get connectPinsConfirmHint =>
      'Ο διακομιστής Connect σας δηλώνει τώρα διαφορετικές εφαρμογές GitHub, Google, Linear ή Slack από αυτές που καρφίτσωσε αυτός ο διακομιστής στην πρώτη χρήση. Εμπιστευτείτε τες μόνο αν ο διαχειριστής του σας είχε προειδοποιήσει.';

  @override
  String get connectConfirmPins => 'Εμπιστοσύνη στις νέες εφαρμογές';

  @override
  String get connectStale =>
      'Η διαμόρφωση σε χρήση είναι παλαιότερη από το αναμενόμενο. Εκτελέστε δοκιμή για να την ανανεώσετε.';

  @override
  String get connectLaneSourceOwn => 'Δική σας εφαρμογή';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'Ανενεργό';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'Ποιανού τις εφαρμογές χρησιμοποιεί αυτός ο διακομιστής για GitHub, Google Calendar, Linear, Slack και αναζήτηση GIF.';

  @override
  String get connectFactMode => 'Εφαρμογές σύνδεσης';

  @override
  String get connectHealthDown => 'Δεν λειτουργεί';

  @override
  String get connectLocked =>
      'Αυτό το ορίζει το CC_CONNECT_URL στο περιβάλλον του διακομιστή. Αλλάξτε το εκεί και επανεκκινήστε τον διακομιστή.';

  @override
  String get connectLanesTitle => 'Πού εκτελείται κάθε σύνδεση';

  @override
  String get connectLanesDescription =>
      'Μια δική σας εφαρμογή έχει πάντα προτεραιότητα έναντι του Connect για τον πάροχό της.';

  @override
  String get connectServerGroup => 'Αυτός ο διακομιστής';

  @override
  String get connectInstallId => 'Αναγνωριστικό εγκατάστασης';

  @override
  String get connectInstallIdHint =>
      'Ταυτοποιεί αυτόν τον διακομιστή στο Connect. Δώστε το σε κάτοχο οργανισμού ή διαχειριστή Connect που το ζητά.';

  @override
  String get connectInstallIdEmpty =>
      'Αποδίδεται την πρώτη φορά που αυτός ο διακομιστής χρησιμοποιεί το Connect.';

  @override
  String get connectTestOk => 'Το Connect λειτουργεί.';

  @override
  String get connectRotateKey => 'Εναλλαγή κλειδιού';

  @override
  String get connectRotateKeyTitle =>
      'Εναλλαγή του κλειδιού Connect αυτού του διακομιστή;';

  @override
  String get connectRotateKeyBody =>
      'Αυτός ο διακομιστής παίρνει νέο κλειδί και νέο αναγνωριστικό εγκατάστασης, και το παλιό αναγνωριστικό αποσύρεται στο Connect: οι συνδέσεις που έχουν κρυπτογραφηθεί με αυτό και το παλιό κλειδί παύουν να λειτουργούν εκεί, οπότε όποιος συνδέθηκε μέσω Connect θα πρέπει να συνδεθεί ξανά. Τα tokens που έχουν ήδη δοθεί συνεχίζουν να λειτουργούν έως ότου λήξουν. Οι συνδέσεις μέσω των δικών σας εφαρμογών δεν επηρεάζονται. Αν δεν είναι δυνατή η επικοινωνία με το Connect, τίποτα δεν αλλάζει και μπορείτε να δοκιμάσετε ξανά.';

  @override
  String get connectRotateKeyDone =>
      'Το κλειδί άλλαξε. Όσοι συνδέθηκαν μέσω Connect πρέπει να συνδεθούν ξανά.';

  @override
  String get connectCliLabel => 'Από τερματικό';

  @override
  String get onboardingStepSignIn => 'Σύνδεση';

  @override
  String get onboardingStepTickets => 'Εισιτήρια';

  @override
  String get onboardingTicketsTitle => 'Πού βρίσκονται τα εισιτήριά σας;';

  @override
  String get onboardingTicketsSubtitle =>
      'Κρατήστε τα εισιτήρια στο Control Center ή δουλέψτε με όσα έχει ήδη η ομάδα σας στο Linear. Με το Linear, συνδεθείτε ώστε ό,τι κάνετε εκεί να γίνεται στο όνομά σας. Μπορείτε να το αλλάξετε αργότερα στις Ρυθμίσεις → Χώρος εργασίας → Ενσωματώσεις.';

  @override
  String get onboardingConnectTitle => 'Επιλέξτε πώς συνδέονται τα άτομα';

  @override
  String get onboardingConnectSubtitle =>
      'Το Control Center συνεργάζεται με GitHub, Google Calendar, Linear, Slack και την αναζήτηση GIF μέσω εφαρμογών καταχωρισμένων σε κάθε πάροχο. Επιλέξτε ποιανού τις εφαρμογές χρησιμοποιεί αυτός ο διακομιστής. Μπορείτε να το αλλάξετε αργότερα στις Ρυθμίσεις → Διακομιστής → Ενιαία σύνδεση.';

  @override
  String get onboardingConnectOwnNext =>
      'Δημιουργήστε τώρα μια εφαρμογή GitHub για αυτόν τον διακομιστή ή προσθέστε τις εφαρμογές σας αργότερα στις Ρυθμίσεις → Διακομιστής → Ενιαία σύνδεση.';

  @override
  String get providerServiceApiKey => 'Κλειδί API υπηρεσίας';

  @override
  String get providerAppPartial => 'Η ρύθμιση δεν ολοκληρώθηκε';

  @override
  String providerAppMissingFields(String fields) {
    return 'Λείπουν ακόμη: $fields. Μέχρι να συμπληρωθούν όλα τα πεδία, οι συνδέσεις για αυτόν τον πάροχο απορρίπτονται αντί να περνούν από το Connect.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'Το αναγνωριστικό πελάτη συνδέει τα μέλη. Το κλειδί API υπηρεσίας επιτρέπει σε αυτόν τον διακομιστή να διαβάζει και να γράφει στο Linear μόνος του.';

  @override
  String get providerCallbackUrls => 'URL επιστροφής κλήσης';

  @override
  String get providerCallbackUrlHint =>
      'Καταχωρίστε το στον πάροχο ακριβώς όπως εμφανίζεται.';

  @override
  String get providerAppCreateGitHubTitle => 'Δημιουργία εφαρμογής GitHub';

  @override
  String get providerAppCreateGitHubHint =>
      'Το GitHub καταχωρίζει μια εφαρμογή με τα σωστά δικαιώματα και την σωστή επιστροφή κλήσης και παραδίδει τα διαπιστευτήριά της σε αυτόν τον διακομιστή. Τίποτα δεν αντιγράφεται με το χέρι.';

  @override
  String get providerAppCreateGitHub => 'Δημιουργία της εφαρμογής μου GitHub';

  @override
  String get providerAppCreateGitHubOrg => 'Οργανισμός (προαιρετικό)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Αφήστε το κενό για να δημιουργηθεί η εφαρμογή στον δικό σας λογαριασμό GitHub. Για να δημιουργηθεί σε οργανισμό, χρειάζεται κάτοχος του οργανισμού.';

  @override
  String get providerAppSignInReady => 'Τα άτομα μπορούν να συνδεθούν.';

  @override
  String get chatLinkWaiting => 'Αναμονή για το απευθείας μήνυμά σας…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Είναι αυτός ο λογαριασμός σας $provider;';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'Αυτός ο λογαριασμός έστειλε τον κωδικό σας στο bot. Επιβεβαιώστε μόνο αν είναι δικός σας: μετά τη σύνδεση, ό,τι στέλνει στο $provider ενεργεί ως εσείς σε αυτόν τον χώρο εργασίας.';
  }

  @override
  String get chatLinkDecline => 'Απόρριψη';

  @override
  String chatLinkDeclined(String provider) {
    return 'Δεν συνδέθηκε τίποτα. Πάρτε νέο κωδικό αν θέλετε ακόμα να συνδέσετε τον λογαριασμό σας $provider.';
  }

  @override
  String get chatLinkNewCode => 'Λήψη νέου κωδικού';

  @override
  String signInAddControlCenter(String provider) {
    return 'Προσθήκη του Control Center στο $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Το Control Center προστέθηκε στο $workspace';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Εγκαθιστά την κοινόχρηστη εφαρμογή Control Center στον χώρο εργασίας σας στο $provider. Δεν χρειάζεται να δημιουργήσετε εφαρμογή ούτε να επικολλήσετε διακριτικό.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'Προσθήκη στο $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'Λειτουργεί με την κοινόχρηστη εφαρμογή Control Center, οπότε δεν υπάρχουν εδώ διακριτικά ή ρυθμίσεις bot για διαχείριση.';

  @override
  String get chatTicketDraftsTitle => 'Προσχέδια εισιτηρίων από τη συνομιλία';

  @override
  String get chatTicketDraftsDescription =>
      'Ένα προσχέδιο γίνεται εισιτήριο στο backlog μόνο όταν το δημιουργήσετε εδώ. Τα προσχέδια που μένουν απορρίπτονται μετά από μία ημέρα.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'Από $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Δημιουργία εισιτηρίου';

  @override
  String chatTicketDraftCreated(String key) {
    return 'Δημιουργήθηκε το $key';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Λείπουν ακόμη: $fields. Μέχρι να συμπληρωθούν όλα τα πεδία, ο πάροχος είναι απενεργοποιημένος σε αυτόν τον χώρο εργασίας. Δεν επιστρέφει στην εφαρμογή του διακομιστή.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Η αλλαγή της εφαρμογής αποσυνδέει από αυτήν όλους όσους βρίσκονται στον χώρο εργασίας. Θα συνδεθούν ξανά με τη νέα.';

  @override
  String get workspaceProviderAppKlipyKey => 'Κλειδί εφαρμογής';

  @override
  String get workspaceProviderAppKlipyHint =>
      'Η αναζήτηση GIF σε αυτόν τον χώρο εργασίας χρησιμοποιεί αυτό το κλειδί.';

  @override
  String get settingsWorkspaceIntegrations => 'Ενσωματώσεις';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Φιλοξενία κώδικα, εκδόσεις, ημερολόγιο, συνομιλία και αναζήτηση GIF σε αυτόν τον χώρο εργασίας, και μέσω ποιων εφαρμογών γίνεται η σύνδεση.';

  @override
  String get workspaceConnectDescription =>
      'Ποιες εφαρμογές χρησιμοποιεί αυτός ο χώρος εργασίας για GitHub, Google Calendar, Linear, Slack και αναζήτηση GIF. Εκτός αν ένας διαχειριστής επιλέξει κάτι άλλο, ακολουθεί αυτόν τον διακομιστή.';

  @override
  String get workspaceConnectModeInherit => 'Όπως σε αυτόν τον διακομιστή';

  @override
  String get workspaceConnectInheritHosted =>
      'Ο διακομιστής χρησιμοποιεί τις εφαρμογές του Control Center.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'Ο διακομιστής χρησιμοποιεί τον διακομιστή Connect στο $url.';
  }

  @override
  String get workspaceConnectInheritOwn =>
      'Ο διακομιστής χρησιμοποιεί τις δικές του εφαρμογές.';

  @override
  String get workspaceConnectInheritUnset =>
      'Ο ιδιοκτήτης του διακομιστή δεν έχει επιλέξει ακόμη, επομένως ισχύουν οι δικές του εφαρμογές.';

  @override
  String get workspaceConnectOwnHint =>
      'Χρησιμοποιούνται μόνο οι εφαρμογές αυτού του χώρου εργασίας. Προσθέστε καθεμία παρακάτω, δίπλα στον πάροχό της. Ένας πάροχος χωρίς εφαρμογή είναι απενεργοποιημένος εδώ· δεν χρησιμοποιούνται στη θέση του οι εφαρμογές του διακομιστή ή το Connect.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'Μόνο HTTPS. Οι διευθύνσεις σε ιδιωτικό ή τοπικό δίκτυο απορρίπτονται.';

  @override
  String get workspaceConnectLocked =>
      'Το CC_CONNECT_URL στο περιβάλλον αυτού του διακομιστή ορίζει πού πηγαίνουν οι συνδέσεις, οπότε αυτός ο χώρος εργασίας δεν μπορεί να επιλέξει δικό του Connect. Μπορεί να ακολουθεί αυτόν τον διακομιστή ή να χρησιμοποιεί τις δικές του εφαρμογές.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Αλλαγή των εφαρμογών σύνδεσης αυτού του χώρου εργασίας;';

  @override
  String get workspaceConnectSwitchBody =>
      'Όλοι στον χώρο εργασίας πρέπει να συνδεθούν ξανά στα GitHub, Linear και Google Calendar μέσω των νέων εφαρμογών. Οι συνδέσεις που έγιναν μέσω των τρεχουσών εφαρμογών παύουν να λειτουργούν εδώ.';

  @override
  String get workspaceConnectSwitchAction => 'Αλλαγή εφαρμογών';

  @override
  String get workspaceConnectLanesDescription =>
      'Ακολουθεί την επιλογή που φαίνεται παραπάνω. Ένας πάροχος δεν επιστρέφει ποτέ σε άλλη εφαρμογή.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'Εφαρμογή χώρου εργασίας';

  @override
  String get workspaceConnectLaneServerOwn => 'Εφαρμογή διακομιστή';

  @override
  String get workspaceGitHubAppTitle => 'Εφαρμογή GitHub';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'Η δική αυτού του χώρου εργασίας εφαρμογή ενεργεί για τα αποθετήριά του και συνδέει τα μέλη. Δεν επιστρέφει ποτέ στην εφαρμογή του διακομιστή ούτε στο Connect.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Αυτός ο χώρος εργασίας χρησιμοποιεί την εφαρμογή GitHub που παρέχουν οι εφαρμογές σύνδεσής του. Εγκαταστήστε την στους λογαριασμούς στους οποίους ανήκουν τα αποθετήριά σας.';

  @override
  String get workspaceGitHubAppActingTitle =>
      'Ενεργεί για αυτόν τον χώρο εργασίας';

  @override
  String get workspaceGitHubAppActingDescription =>
      'Το bot της εφαρμογής σχολιάζει, ελέγχει και κάνει έρευνα για pull requests στα αποθετήρια αυτού του χώρου εργασίας.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return 'Εφαρμογή $provider';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'Οι συνδέσεις και τα αιτήματα του $provider σε αυτόν τον χώρο εργασίας χρησιμοποιούν μόνο αυτήν την εφαρμογή.';
  }

  @override
  String get workspaceGifsTitle => 'GIF';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'Η αναζήτηση GIF χρησιμοποιεί το κλειδί Klipy αυτού του χώρου εργασίας.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'Η αναζήτηση GIF χρησιμοποιεί το κλειδί Klipy αυτού του διακομιστή.';

  @override
  String get workspaceGifsSourceConnect =>
      'Η αναζήτηση GIF εκτελείται μέσω του Control Center Connect.';

  @override
  String get workspaceGifsSourceOff =>
      'Η αναζήτηση GIF είναι απενεργοποιημένη σε αυτόν τον χώρο εργασίας.';

  @override
  String openOnForge(String forge) {
    return 'Άνοιγμα στο $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'Εμφανίζονται τα πρώτα $count αρχεία. Το $forge δεν παραθέτει τα υπόλοιπα.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Συνδέστε μια υπηρεσία φιλοξενίας κώδικα για να φορτωθούν τα pull request';

  @override
  String get connectForgeHint =>
      'Συνδέστε GitHub, GitLab ή Bitbucket στις Ρυθμίσεις → Εσείς → Προφίλ';

  @override
  String get addForgeRepoPrompt =>
      'Προσθέστε τουλάχιστον ένα αποθετήριο στο GitHub, το GitLab ή το Bitbucket για να δείτε pull request';

  @override
  String get composePrNoForgeRepo => 'Δεν επιλέχθηκε φιλοξενούμενο αποθετήριο';

  @override
  String get composePrNoForgeRepoHint =>
      'Επιλέξτε έναν χώρο εργασίας με αποθετήριο στο GitHub, το GitLab ή το Bitbucket για να ανοίξετε ένα pull request.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Συνδέστε το $forge για να ανοίξετε pull request σε αυτό το αποθετήριο';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'Η σύνδεσή σας στο $provider ως $account έληξε. Συνδεθείτε ξανά.';
  }

  @override
  String get connectionPaused =>
      'Σε παύση: η υπηρεσία σύνδεσης αυτού του χώρου εργασίας άλλαξε';

  @override
  String connectionUnreachable(String provider) {
    return 'Δεν είναι δυνατή η επικοινωνία με το $provider αυτή τη στιγμή. Γίνεται νέα προσπάθεια.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'Η σύνδεσή σας διατηρείται και θα λειτουργήσει ξανά μόλις επιστρέψει η υπηρεσία. Ένας διαχειριστής του χώρου εργασίας μπορεί να ελέγξει τη ρύθμιση σύνδεσης στις Ενσωματώσεις.';

  @override
  String get signInErrorAttemptUnknown =>
      'Ο διακομιστής επανεκκινήθηκε. Ξεκινήστε ξανά τη σύνδεση.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'Η σύνδεση με $provider δεν έχει ρυθμιστεί για αυτόν τον χώρο εργασίας.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'Η σύνδεση με $provider έχει ρυθμιστεί λάθος: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Αυτός ο χώρος εργασίας χρησιμοποιεί δικές του εφαρμογές, αλλά δεν έχει εφαρμογή για $provider.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Αυτή η έκδοση δεν μπορεί να επαληθεύσει το Control Center Connect, οπότε η σύνδεση με $provider είναι απενεργοποιημένη.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'Η υπηρεσία σύνδεσης αυτού του χώρου εργασίας άλλαξε ταυτότητα. Ένας διαχειριστής πρέπει να την επιβεβαιώσει.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'Δεν είναι δυνατή η επικοινωνία με την υπηρεσία σύνδεσης αυτού του χώρου εργασίας αυτή τη στιγμή.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'Η διεύθυνση της υπηρεσίας σύνδεσης αυτού του χώρου εργασίας λείπει ή δεν είναι έγκυρη.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'Ο διαχειριστής του διακομιστή όρισε την υπηρεσία σύνδεσης, οπότε η επιλογή αυτού του χώρου εργασίας δεν ισχύει.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'Η υπηρεσία σύνδεσης αυτού του χώρου εργασίας δεν προσφέρει $provider.';
  }

  @override
  String get signInOpenIntegrations => 'Άνοιγμα ενσωματώσεων';

  @override
  String get signInOpenServerSettings => 'Άνοιγμα ρυθμίσεων σύνδεσης';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'Αυτό εκτελείται ως εσείς στο $provider και δεν έχετε προσθέσει token. Προσθέστε ένα και δοκιμάστε ξανά.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'Αποσύνδεση $provider;';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'Θα χρειαστεί να συνδέσετε ξανά το $provider για να εργαστείτε στα αποθετήριά του.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'Αυτό αποσυνδέει το $provider μόνο σε αυτόν τον χώρο εργασίας. Οι άλλοι χώροι εργασίας κρατούν τη δική τους σύνδεση.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'Αυτό αποσυνδέει το $provider σε κάθε χώρο εργασίας που μοιράζεται αυτή τη σύνδεση.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return 'Το $provider αποσυνδέθηκε από αυτόν τον χώρο εργασίας';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return 'Το $provider αποσυνδέθηκε από όλους τους χώρους εργασίας';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'Εγκαταστήστε το GitHub App στο $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'Ο αυτοματισμός δεν μπορεί να φτάσει στα $repos μέχρι να εγκατασταθεί εκεί η εφαρμογή.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'Προσθέστε τα $repos στα αποθετήρια του GitHub App';
  }

  @override
  String get repoAccessSelectBody =>
      'Η εφαρμογή είναι εγκατεστημένη σε αυτόν τον λογαριασμό, αλλά δεν βλέπει ακόμη αυτά τα αποθετήρια.';

  @override
  String get repoAccessChooseRepos => 'Επιλογή αποθετηρίων';

  @override
  String get repoAccessSuspendedTitle =>
      'Η εγκατάσταση του GitHub App έχει ανασταλεί';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'Ο αυτοματισμός για τα $repos είναι σε παύση μέχρι ένας κάτοχος του λογαριασμού να συνεχίσει την εγκατάσταση στο GitHub.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'Ο αυτοματισμός είναι σε παύση';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'Το άτομο που είναι υπεύθυνο για τον αυτοματισμό αυτού του χώρου εργασίας δεν βλέπει πια τα $repos, οπότε τίποτα δεν εκτελείται εκεί για λογαριασμό του.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'Το άτομο που είναι υπεύθυνο για τον αυτοματισμό αυτού του χώρου εργασίας δεν έχει συνδεθεί στο forge, οπότε ο αυτοματισμός για τα $repos περιμένει μέχρι να συνδεθεί.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Δεν ήταν δυνατός ο έλεγχος πρόσβασης στα $repos. Γίνεται νέα προσπάθεια.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Ζητήστε από $admins να το διορθώσει.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Ζητήστε από έναν διαχειριστή του χώρου εργασίας να το διορθώσει.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Συνδεθείτε στο $forge για να δείτε pull requests από $count ακόμη αποθετήρια',
      one:
          'Συνδεθείτε στο $forge για να δείτε pull requests από 1 ακόμη αποθετήριο',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count αποθετήρια είναι κρυφά επειδή ο λογαριασμός σας στο $forge δεν τα βλέπει',
      one:
          '1 αποθετήριο είναι κρυφό επειδή ο λογαριασμός σας στο $forge δεν το βλέπει',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count αποθετήρια είναι κρυφά επειδή δεν έχετε πρόσβαση σε αυτά σε αυτόν τον χώρο εργασίας',
      one:
          '1 αποθετήριο είναι κρυφό επειδή δεν έχετε πρόσβαση σε αυτό σε αυτόν τον χώρο εργασίας',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ελέγχεται η πρόσβασή σας σε $count ακόμη αποθετήρια…',
      one: 'Ελέγχεται η πρόσβασή σας σε 1 ακόμη αποθετήριο…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Συνδέθηκε, αλλά ο αυτοματισμός δεν φτάνει ακόμη παντού';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Εγκατάσταση σε άλλον οργανισμό';

  @override
  String get forgeTokenEmailLabel => 'Email λογαριασμού Atlassian';

  @override
  String get forgeTokenEmailInvalid =>
      'Εισαγάγετε τη διεύθυνση email του λογαριασμού σας Atlassian.';

  @override
  String get forgeTokenApiTokenLabel => 'Token API';

  @override
  String get forgeTokenBitbucketHint =>
      'Τα tokens API του Bitbucket λειτουργούν μαζί με το email του λογαριασμού Atlassian που τα δημιούργησε.';

  @override
  String get automationTokensTitle => 'Διακριτικά αυτοματοποίησης';

  @override
  String get automationTokensRepoHint =>
      'Η εργασία στο παρασκήνιο σε GitLab και Bitbucket, όπως ενημερώσεις pull request, σχόλια ελέγχου AI και merge request που δεν ζήτησε κανείς, χρησιμοποιεί διακριτικό πρόσβασης bot, ποτέ ενός ατόμου. Το δικό διακριτικό ενός αποθετηρίου υπερισχύει αυτού του χώρου εργασίας.';

  @override
  String get automationTokensWorkspaceHint =>
      'Χρησιμοποιείται για κάθε αποθετήριο GitLab ή Bitbucket σε αυτόν τον χώρο εργασίας που δεν έχει δικό του διακριτικό αυτοματοποίησης. Η εργασία στο παρασκήνιο εκεί εμφανίζεται ως το bot αυτού του διακριτικού.';

  @override
  String get automationTokenNone =>
      'Κανένα διακριτικό. Η αυτοματοποίηση είναι σε παύση εδώ.';

  @override
  String get automationTokenFromWorkspace =>
      'Χρησιμοποιεί το διακριτικό του χώρου εργασίας';

  @override
  String automationTokenActsAs(String name) {
    return 'Ενεργεί ως $name';
  }

  @override
  String get automationTokenStored => 'Προστέθηκε διακριτικό πρόσβασης';

  @override
  String get automationTokenRejected =>
      'Η πλατφόρμα απέρριψε αυτό το διακριτικό. Αντικαταστήστε το.';

  @override
  String automationTokenDialogTitle(String forge) {
    return 'Διακριτικό αυτοματοποίησης $forge';
  }

  @override
  String get automationTokenGitLabHint =>
      'Επικολλήστε διακριτικό πρόσβασης έργου ή ομάδας. Χρειάζεται read_api και read_repository· προσθέστε api και write_repository για σχόλια, merge request και push. Το GitLab δείχνει την εργασία του ως το bot του διακριτικού.';

  @override
  String get automationTokenBitbucketHint =>
      'Επικολλήστε διακριτικό πρόσβασης αποθετηρίου, έργου ή χώρου εργασίας με ανάγνωση αποθετηρίου, καθώς και εγγραφή pull request για σχόλια και pull request. Το δικό σας διακριτικό API ανήκει στο Εσείς → Προφίλ, όχι εδώ.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Το διακριτικό αποθηκεύτηκε, αλλά δεν μπορεί να διαβάσει τα $repos. Η αυτοματοποίηση εκεί παραμένει σε παύση.';
  }

  @override
  String get automationTokenRemoveTitle =>
      'Αφαίρεση διακριτικού αυτοματοποίησης;';

  @override
  String get automationTokenRemoveBody =>
      'Η αυτοματοποίηση που βασίζεται σε αυτό το διακριτικό τίθεται σε παύση μέχρι να προστεθεί άλλο.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Κάθε αποθετήριο $forge χωρίς δικό του διακριτικό';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Κανένα διακριτικό αυτοματοποίησης δεν μπορεί να διαβάσει τα $repos, οπότε η εργασία στο παρασκήνιο εκεί είναι σε παύση.';
  }

  @override
  String get settingsCommitsDescription =>
      'Τα commit από εργασίες που ξεκινάτε φέρουν το όνομά σας. Επιλέξτε ποιος άλλος πιστώνεται και αν οι πλατφόρμες φιλοξενίας κώδικα θα εμφανίζουν τα commit σας ως επαληθευμένα.';

  @override
  String get settingsCommitAuthorshipSection => 'Συγγραφή';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Εργασίες που ξεκινάτε';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Είστε ο συντάκτης και ο υποβολέας, με το email που επαλήθευσε η φιλοξενία κώδικα για τη σύνδεσή σας. Αυτό καλύπτει τις συνομιλίες με πράκτορες, τις ροές (pipelines) που ξεκινάτε και τα commit που κάνετε στον επεξεργαστή.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Αυτοματοποιημένες εκτελέσεις';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Οι εκτελέσεις που ξεκινούν με χρονοπρογραμματισμό ή webhook κάνουν commit ως bot και δεν υπογράφονται ποτέ.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Μέχρι να συνδεθείτε σε μια πλατφόρμα φιλοξενίας κώδικα σε έναν χώρο εργασίας, οι εκτελέσεις σας εκεί κάνουν commit ως bot.';

  @override
  String get settingsCoauthorCreditTitle =>
      'Αναφορά του Control Center ως συν-συγγραφέα';

  @override
  String get settingsCoauthorCreditDescription =>
      'Τα commit σας αναφέρουν το Control Center (@usectrl) ως συν-συγγραφέα, και οι αυτοματοποιημένες εκτελέσεις που ενεργοποιήσατε σας αναφέρουν. Όταν είναι κλειστό, δεν προστίθεται καμία από τις δύο γραμμές.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'Η ρύθμιση αυτού του χώρου εργασίας υπερισχύει της προσωπικής σας επιλογής. Η προτίμησή σας παραμένει αποθηκευμένη, αλλά δεν ισχύει εδώ.';

  @override
  String get settingsCoauthorCreditLoading =>
      'Φόρτωση ρυθμίσεων απόδοσης συνεισφοράς…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Αναφορά συν-συγγραφέα';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Αν τα commit φέρουν γραμμές συν-συγγραφέα: το Control Center στα commit ενός μέλους, και τα μέλη που ενεργοποίησαν αυτοματοποιημένη εκτέλεση στα commit της. Μια επιλογή εδώ υπερισχύει της επιλογής κάθε μέλους.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Χρήση της προτίμησης κάθε μέλους';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Να προστίθεται πάντα αναφορά συν-συγγραφέα';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Να μην προστίθεται ποτέ αναφορά συν-συγγραφέα';

  @override
  String get settingsCommitSigningSection => 'Επαληθευμένα commit';

  @override
  String get settingsCommitSigningStatusOn => 'Υπογραφή';

  @override
  String get settingsCommitSigningStatusOff => 'Χωρίς υπογραφή';

  @override
  String get settingsCommitSigningIntro =>
      'Ο διακομιστής μπορεί να υπογράφει τα commit σας με δικό σας κλειδί, ώστε το GitHub και το GitLab να τα εμφανίζουν ως επαληθευμένα. Τίποτα δεν υπογράφεται μέχρι να δημιουργήσετε το κλειδί.';

  @override
  String get settingsCommitSigningCreate => 'Δημιουργία κλειδιού υπογραφής';

  @override
  String get settingsCommitSigningCreated =>
      'Το κλειδί υπογραφής δημιουργήθηκε. Προσθέστε το στον λογαριασμό σας στη φιλοξενία κώδικα.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Δημόσιο κλειδί';

  @override
  String get settingsCommitSigningKeyCopied => 'Το δημόσιο κλειδί αντιγράφηκε';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Αποτύπωμα';

  @override
  String get settingsCommitSigningCreatedLabel => 'Δημιουργήθηκε';

  @override
  String get settingsCommitSigningAddTitle =>
      'Προσθέστε το στον λογαριασμό σας στη φιλοξενία κώδικα';

  @override
  String get settingsCommitSigningAddDescription =>
      'Ένα commit εμφανίζεται ως επαληθευμένο μόνο όσο είστε συνδεδεμένοι και σε αυτή τη φιλοξενία κώδικα μέσα στον χώρο εργασίας, ώστε η φιλοξενία να εγγυάται το email σας.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Ορίστε το Key type σε Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Ορίστε το Usage type σε Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Τα commit στο Bitbucket δεν υπογράφονται. Μην προσθέτετε αυτό το κλειδί στον λογαριασμό σας στο Bitbucket: ένα κλειδί SSH εκεί είναι και σύνδεση.';

  @override
  String get settingsCommitSigningUnsupported => 'Δεν υποστηρίζεται';

  @override
  String get settingsCommitSigningTrustTitle => 'Τι εμπιστεύεστε';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'Το ιδιωτικό κλειδί δεν φεύγει ποτέ από αυτόν τον διακομιστή.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Όποιος ελέγχει αυτόν τον διακομιστή μπορεί να υπογράφει commit ως εσείς, όσο το κλειδί βρίσκεται στον λογαριασμό σας στη φιλοξενία κώδικα.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'Στο GitHub, τα commit που εμφανίζονται ήδη ως επαληθευμένα παραμένουν επαληθευμένα αφού αφαιρέσετε το κλειδί.';

  @override
  String get settingsCommitSigningDelete => 'Διαγραφή κλειδιού';

  @override
  String get settingsCommitSigningDeleteTitle =>
      'Διαγραφή του κλειδιού υπογραφής σας;';

  @override
  String get settingsCommitSigningDeleteBody =>
      'Από τώρα τα commit σας δεν θα υπογράφονται. Το κλειδί παραμένει στους λογαριασμούς σας στη φιλοξενία κώδικα μέχρι να το αφαιρέσετε εκεί.';

  @override
  String get settingsCommitSigningDeleted => 'Το κλειδί υπογραφής διαγράφηκε';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Δεν ήταν δυνατή η φόρτωση του κλειδιού υπογραφής σας: $error';
  }

  @override
  String get accountProfileTitle => 'Προφίλ';

  @override
  String get accountProfileDescription =>
      'Ποιοι είστε σε κάθε χώρο εργασίας, και οι δικοί σας λογαριασμοί για φιλοξενία κώδικα, εισιτήρια, ημερολόγιο και συνομιλία.';

  @override
  String get accountSectionTitle => 'Λογαριασμός';

  @override
  String get accountSectionDescription =>
      'Το όνομα χρήστη και το όνομά σας σας ακολουθούν σε κάθε χώρο εργασίας. Ένας χώρος εργασίας μπορεί να εμφανίζει διαφορετικό όνομα ή email: ορίστε το στο Χώρος εργασίας → Προφίλ και ταυτότητα.';

  @override
  String accountLoadFailed(String error) {
    return 'Δεν ήταν δυνατή η φόρτωση του προφίλ σας: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'Το όνομα που βλέπουν οι άλλοι στα μηνύματα και τις αναθεωρήσεις σας.';

  @override
  String get accountDisplayNameRequired => 'Εισαγάγετε ένα όνομα εμφάνισης.';

  @override
  String get accountFieldCannotBeCleared =>
      'Μπορεί να αλλάξει, αλλά όχι να αφαιρεθεί.';

  @override
  String get accountAvatarLabel => 'Εικόνα';

  @override
  String get accountAvatarHint =>
      'Σύνδεσμος προς τετράγωνη εικόνα, που ξεκινά με https://.';

  @override
  String get accountAvatarInvalid =>
      'Χρησιμοποιήστε σύνδεσμο που ξεκινά με https://.';

  @override
  String get usernameLabel => 'Όνομα χρήστη';

  @override
  String get usernameRule =>
      '2 έως 32 μικρά γράμματα, ψηφία, τελείες, παύλες ή κάτω παύλες. Οι άλλοι σας αναφέρουν με αυτό.';

  @override
  String get usernameAvailable => 'Διαθέσιμο.';

  @override
  String usernameAvailableAs(String username) {
    return 'Διαθέσιμο. Θα αποθηκευτεί ως $username.';
  }

  @override
  String get usernameInvalid =>
      'Χρησιμοποιήστε 2 έως 32 πεζά γράμματα, ψηφία, “.”, “_” ή “-”, που αρχίζουν και τελειώνουν με γράμμα ή ψηφίο.';

  @override
  String get usernameReserved => 'Αυτό το όνομα χρήστη είναι δεσμευμένο.';

  @override
  String get usernameTaken => 'Αυτό το όνομα χρήστη χρησιμοποιείται ήδη.';

  @override
  String get usernameCheckFailed =>
      'Δεν ήταν δυνατός ο έλεγχος αυτού του ονόματος αυτή τη στιγμή. Μπορείτε να αποθηκεύσετε ούτως ή άλλως· ο διακομιστής αποφασίζει.';

  @override
  String get linkedAccountsTitle => 'Συνδεδεμένοι λογαριασμοί';

  @override
  String get linkedAccountsIdentityProvider => 'Πάροχος ταυτότητας';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Απαιτείται σύνδεση';

  @override
  String get linkedAccountStatusPaused => 'Σε παύση';

  @override
  String get linkedAccountStatusUnreachable => 'Μη προσβάσιμο';

  @override
  String get ssoIdentityDescription =>
      'Ο πάροχος ταυτότητας μέσω του οποίου συνδέεται ο λογαριασμός σας. Τον διαχειρίζεται όποιος εκτελεί αυτόν τον διακομιστή.';

  @override
  String get settingsAccountsDescription =>
      'Οι λογαριασμοί που συνδέετε για τον εαυτό σας. Το Control Center ενεργεί για λογαριασμό σας μέσω αυτών, και οι αλλαγές σε αυτούς αφορούν μόνο εσάς.';

  @override
  String get accountReachServer =>
      'Χρησιμοποιείται σε κάθε χώρο εργασίας αυτού του διακομιστή.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Χρησιμοποιείται μόνο στο $workspace.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'Το GitHub χρησιμοποιείται μόνο στο $workspace, που έχει δικές του εφαρμογές σύνδεσης. Το GitLab και το Bitbucket χρησιμοποιούνται σε κάθε χώρο εργασίας αυτού του διακομιστή.';
  }

  @override
  String get yourAccountLabel => 'Ο λογαριασμός σας';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Ο λογαριασμός σας: $status. Ανοίγει το Εσείς → Προφίλ.';
  }

  @override
  String get yourForgeAccountNone =>
      'Δεν έχει συνδεθεί λογαριασμός φιλοξενίας κώδικα';

  @override
  String yourAccountNotConnected(String provider) {
    return 'Δεν έχει συνδεθεί λογαριασμός $provider';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'Δεν υπάρχει συνδεδεμένος λογαριασμός $provider';
  }

  @override
  String get demoUnavailableAccount =>
      'Είστε προσωρινός επισκέπτης στην επίδειξη, οπότε δεν υπάρχει λογαριασμός προς αλλαγή: ούτε όνομα χρήστη, ούτε προφίλ, ούτε συνδεδεμένοι λογαριασμοί.';

  @override
  String get onboardingStepYou => 'Εσείς';

  @override
  String get onboardingYouTitle => 'Επιλέξτε το όνομα χρήστη σας';

  @override
  String get onboardingYouSubtitle =>
      'Το όνομα χρήστη σας είναι ο τρόπος που σας αναφέρουν οι άλλοι και πώς επισημαίνεται η δουλειά σας. Μπορείτε να το αλλάξετε αργότερα, μαζί με το όνομα εμφάνισης, στις Ρυθμίσεις → Εσείς → Προφίλ.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'Δώστε όνομα στον πρώτο σας χώρο εργασίας: ένα έργο, μια ομάδα ή μια πρωτοβουλία. Μπορείτε να προσθέσετε λογότυπο τώρα και να συνδέσετε αποθετήρια αργότερα στις Ρυθμίσεις → Χώρος εργασίας → Αποθετήρια.';

  @override
  String get onboardingSandboxSubtitle =>
      'Οι πράκτορες εκτελούνται μέσα σε sandbox, οπότε δεν μπορούν να αγγίξουν το υπόλοιπο μηχάνημά σας. Μπορείτε να παραλείψετε αυτό το βήμα τώρα και να το ενεργοποιήσετε αργότερα στις Ρυθμίσεις → Διακομιστής → Sandbox.';

  @override
  String get onboardingVoiceSubtitle =>
      'Επιλέξτε ένα μοντέλο ομιλίας και εγκαταστήστε το για να υπαγορεύετε μηνύματα στο πεδίο σύνταξης. Το Parakeet TDT v3, το προτεινόμενο μοντέλο, είναι γρήγορο και πολυγλωσσικό, και εκτελείται στον διακομιστή σας. Μπορείτε να παραλείψετε αυτό το βήμα και να το ενεργοποιήσετε αργότερα στις Ρυθμίσεις → Διακομιστής → Μοντέλα φωνής και συσκέψεων.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'Αυτός ο λογαριασμός $provider είναι ήδη συνδεδεμένος με άλλο άτομο σε αυτόν τον διακομιστή. Συνδεθείτε με διαφορετικό λογαριασμό $provider.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'Το token λήγει στις $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'Το token έληξε στις $date. Επικολλήστε νέο για να συνεχίσετε να λειτουργεί.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return 'Δεν ήταν δυνατή η επικοινωνία με το $forge για τον έλεγχο αυτού του token. Δοκιμάστε ξανά σε λίγο.';
  }

  @override
  String personTokenRejected(String forge) {
    return 'Το $forge δεν αποδέχεται αυτό το token. Ελέγξτε ότι το αντιγράψατε ολόκληρο και ότι δεν έχει ανακληθεί.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'Αυτό δεν είναι προσωπικό token. Επικολλήστε ένα προσωπικό access token από τον δικό σας λογαριασμό στο $forge, όχι token έργου, ομάδας, χώρου εργασίας ή bot.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'Στο token λείπει το δικαίωμα $scope, που χρειάζονται η αναθεώρηση και τα σχόλια. Δημιουργήστε ένα που το περιλαμβάνει.';
  }

  @override
  String get personTokenExpired =>
      'Αυτό το token έχει λήξει. Δημιουργήστε ένα νέο και επικολλήστε το εδώ.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Οι πράκτορες που ξεκινάτε μπορούν να κάνουν commit υπογεγραμμένα ως εσείς, σε οποιοδήποτε αποθετήριο κι αν δουλεύουν. Η διαγραφή του κλειδιού εδώ το σταματά αμέσως: οι εκτελέσεις που τρέχουν ήδη δεν υπογράφουν τίποτα άλλο.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'Το κλειδί δεν άλλαξε και τίποτα δεν άλλαξε: $error Δοκιμάστε ξανά.';
  }

  @override
  String get noWorkspaceInviteTitle => 'Δεν είστε ακόμη σε χώρο εργασίας';

  @override
  String get noWorkspaceInviteBody =>
      'Ένας διαχειριστής χώρου εργασίας πρέπει να σας προσκαλέσει, ή ο κάτοχος του διακομιστή μπορεί να δημιουργήσει χώρο εργασίας για εσάς. Θα ανοίξει εδώ μόλις προστεθείτε.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Συνδεδεμένος ως $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'Έλεγχος ξανά';

  @override
  String get noWorkspaceSignOut => 'Αποσύνδεση';

  @override
  String get workspaceCreateOwnerOnly =>
      'Μόνο ο κάτοχος του διακομιστή μπορεί να δημιουργεί χώρους εργασίας. Ζητήστε του να δημιουργήσει έναν, ή ζητήστε από έναν διαχειριστή χώρου εργασίας να σας προσκαλέσει.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return 'Το $repo δεν βρίσκεται σε κανέναν από τους χώρους εργασίας σας, και δεν είστε σε χώρο εργασίας όπου θα μπορούσε να προστεθεί. Ζητήστε από διαχειριστή χώρου εργασίας να σας προσκαλέσει.';
  }

  @override
  String get serverOwnerOnly =>
      'Μόνο ο κάτοχος του διακομιστή μπορεί να το κάνει αυτό';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'Ο πλήρης επεξεργαστής τρέχει στον ίδιο τον υπολογιστή του διακομιστή, οπότε μόνο ο κάτοχος του διακομιστή μπορεί να τον ανοίξει. Μπορείτε όμως να ανοίγετε και να επεξεργάζεστε αρχεία από τον Εξερευνητή.';

  @override
  String get terminalSandboxedBadge => 'Σε sandbox';

  @override
  String get terminalSandboxedHint =>
      'Τρέχει σε sandbox μέσα στους φακέλους αυτού του χώρου εργασίας, γι\' αυτό ορισμένα εργαλεία και διαδρομές του κεντρικού υπολογιστή δεν είναι διαθέσιμα εδώ.';

  @override
  String get terminalHostShellOwnerOnly =>
      'Το κέλυφος του κεντρικού υπολογιστή τρέχει στον διακομιστή χωρίς sandbox, γι\' αυτό μόνο ο κάτοχος του διακομιστή μπορεί να ανοίξει ένα. Ένα κανονικό τερματικό τρέχει στο sandbox.';

  @override
  String get terminalOutsideWorkspace =>
      'Ένα τερματικό μπορεί να ανοίξει μόνο μέσα στους φακέλους αυτού του χώρου εργασίας.';

  @override
  String get environmentHostOwnerOnly =>
      'Μόνο ο κάτοχος του διακομιστή μπορεί να αποθηκεύσει ή να εγκρίνει περιβάλλον που τρέχει στον κεντρικό υπολογιστή του διακομιστή. Ένας διαχειριστής χώρου εργασίας μπορεί να χρησιμοποιεί ένα που τρέχει σε rig.';

  @override
  String get settingsCommitsNoHooks =>
      'Τα commit που κάνετε στον επεξεργαστή της ίδιας της εφαρμογής δεν εκτελούν hooks του Git από το αποθετήριο, όπως με το git commit --no-verify: ο διακομιστής τρέχει το Git στον δικό του κεντρικό υπολογιστή, σε δέντρο που μπορούν να αλλάξουν πράκτορες και pull requests.';

  @override
  String get mcpTokenDescription =>
      'Οι πελάτες MCP στέλνουν αυτό το token σε κάθε αίτημα, ως κεφαλίδα Authorization: Bearer. Ο διακομιστής το δημιουργεί στην πρώτη εκκίνηση· μπορείτε να το ανανεώσετε, αλλά όχι να το αφαιρέσετε.';

  @override
  String get mcpShowToken => 'Εμφάνιση token';

  @override
  String get mcpHideToken => 'Απόκρυψη token';

  @override
  String get mcpRotateToken => 'Ανανέωση token';

  @override
  String get mcpRotateTokenTitle => 'Ανανέωση του token MCP;';

  @override
  String get mcpRotateTokenBody =>
      'Ο διακομιστής μεταβαίνει αμέσως σε νέο token. Κάθε πελάτης MCP που χρησιμοποιεί ακόμη το τρέχον token θα απορρίπτεται μέχρι να του δώσετε το νέο.';

  @override
  String get mcpTokenRotated =>
      'Το token ανανεώθηκε. Δώστε στους πελάτες MCP σας το νέο.';

  @override
  String get mcpOwnerOnlyTitle =>
      'Το τελικό σημείο MCP προορίζεται για τον κάτοχο του διακομιστή';

  @override
  String get mcpOwnerOnlyBody =>
      'Το token του ανοίγει κάθε εργαλείο σε αυτόν τον διακομιστή, γι\' αυτό μόνο ο κάτοχος του διακομιστή μπορεί να το δει, να το ανανεώσει ή να ξεκινήσει και να σταματήσει το τελικό σημείο.';

  @override
  String get activityRotatedMcpToken => 'Ανανέωσε το token MCP';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Το Connect δεν μπόρεσε να αποσύρει το παλιό κλειδί';

  @override
  String get connectRotateKeyForceBody =>
      'Τίποτα δεν άλλαξε. Αν ανανεώσετε ούτως ή άλλως, ο διακομιστής θα πάρει νέο κλειδί, αλλά η παλιά ταυτότητα θα παραμένει χρησιμοποιήσιμη σε αυτό το Connect μέχρι να λήξουν οι συνδέσεις της.';

  @override
  String get connectRotateKeyAnyway => 'Ανανέωση ούτως ή άλλως';

  @override
  String get settingsAuditLog => 'Ημερολόγιο ελέγχου';

  @override
  String get settingsAuditLogDescription =>
      'Ποιος άλλαξε τι, πού και πώς ολοκληρώθηκε, σε όλο τον διακομιστή και σε κάθε χώρο εργασίας που διαχειρίζεστε. Οι λειτουργίες διακομιστή καταγράφουν μόνο τα ονόματα των ορισμάτων, όχι τις τιμές τους.';

  @override
  String get auditLogNoAccessTitle => 'Μόνο για διαχειριστές';

  @override
  String get auditLogNoAccess =>
      'Το ημερολόγιο ελέγχου καλύπτει τον διακομιστή και τους χώρους εργασίας που διαχειρίζεστε. Δεν διαχειρίζεστε κανέναν χώρο εργασίας, επομένως δεν υπάρχει τίποτα να εμφανιστεί.';

  @override
  String get auditLogSourceServer => 'Διακομιστής';

  @override
  String get auditLogSourceWorkspace => 'Χώρος εργασίας';

  @override
  String get auditLogAddFilter => 'Φίλτρο';

  @override
  String get auditLogFilterOptionsHint => 'Φίλτρο…';

  @override
  String get auditLogFilterActor => 'Χρήστης';

  @override
  String get auditLogFilterSource => 'Χώρος εργασίας';

  @override
  String get auditLogFilterOutcome => 'Αποτέλεσμα';

  @override
  String get auditLogFilterTime => 'Χρόνος';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'Επιτυχής';

  @override
  String get auditLogOutcomeDenied => 'Απορρίφθηκε';

  @override
  String get auditLogOutcomeFailed => 'Απέτυχε';

  @override
  String get auditLogTimeAtOrAfter => 'Την ίδια ώρα ή μετά';

  @override
  String get auditLogTimeAfter => 'Μετά';

  @override
  String get auditLogTimeBefore => 'Πριν';

  @override
  String get auditLogTimeAtOrBefore => 'Την ίδια ώρα ή πριν';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Χρόνος $operator $time';
  }

  @override
  String get auditLogTimePresetHour => 'Πριν από 1 ώρα';

  @override
  String get auditLogTimePresetDay => 'Πριν από 24 ώρες';

  @override
  String get auditLogTimePresetWeek => 'Πριν από 7 ημέρες';

  @override
  String get auditLogTimePresetMonth => 'Πριν από 30 ημέρες';

  @override
  String get auditLogTimeExact => 'Ακριβής ώρα';

  @override
  String get auditLogTimeInvalid =>
      'Χρησιμοποιήστε YYYY-MM-DD, προαιρετικά με HH:MM';

  @override
  String get auditLogTimeAdd => 'Προσθήκη';

  @override
  String repoAccessReplacedTitle(String repo) {
    return 'Το $repo δείχνει πλέον σε διαφορετικό αποθετήριο';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Αυτή η διαδρομή δείχνει πλέον σε διαφορετικό αποθετήριο στο $forge. Συνδέστε την ξανά για να συνεχίσετε να τη χρησιμοποιείτε.';
  }

  @override
  String get repoRelink => 'Επανασύνδεση';

  @override
  String repoRelinked(String repo) {
    return 'Επανασυνδέθηκε το $repo.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Αυτή η διαδρομή δείχνει πλέον σε διαφορετικό αποθετήριο. Ένας διαχειριστής χώρου εργασίας πρέπει να την επανασυνδέσει πριν μπορέσει να χρησιμοποιηθεί.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'Ο λογαριασμός σας στο $forge δεν μπορεί να διαβάσει αυτό το αποθετήριο.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Δεν ήταν δυνατή η επιβεβαίωση της πρόσβασής σας στο $forge. Δοκιμάστε ξανά.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'Ο λογαριασμός σας στη φιλοξενία κώδικα δεν μπορεί να διαβάσει αυτό το αποθετήριο.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Δεν ήταν δυνατή η επιβεβαίωση της πρόσβασής σας στη φιλοξενία κώδικα. Δοκιμάστε ξανά.';

  @override
  String get repoPathHostPath =>
      'Μόνο ο κάτοχος του διακομιστή μπορεί να συνδέσει φάκελο εκτός του αποθηκευτικού χώρου αυτού του χώρου εργασίας.';

  @override
  String get repoPathMissing =>
      'Δεν υπάρχει τίποτα σε αυτή τη διαδρομή στον διακομιστή.';

  @override
  String get repoPathDataDir =>
      'Ένα αποθετήριο δεν μπορεί να δείχνει μέσα στον φάκελο δεδομένων του διακομιστή.';

  @override
  String get repoPathWorkspaceRoot =>
      'Ένα αποθετήριο δεν μπορεί να είναι ο ίδιος ο φάκελος του χώρου εργασίας.';

  @override
  String get repoPathOriginMismatch =>
      'Η origin αυτού του φακέλου είναι διαφορετικό αποθετήριο.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Αποθηκεύτηκε. Πρέπει να συνδεθούν στο $forge πριν μπορέσουν να ανοίξουν αυτό το αποθετήριο.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Αποθηκεύτηκε. Ο λογαριασμός τους στο $forge δεν μπορεί ακόμη να διαβάσει αυτό το αποθετήριο, γι\' αυτό παραμένει κρυφό για αυτούς.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Αποθηκεύτηκε. Δεν ήταν δυνατή η επιβεβαίωση της πρόσβασής τους στο $forge αυτή τη στιγμή.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return 'Το $repo δεν είναι συνδεδεμένο σε κανέναν από τους χώρους εργασίας σας. Ζητήστε από τον κάτοχο του διακομιστή να το προσθέσει.';
  }

  @override
  String get reposEmptyAskOwner =>
      'Ο κάτοχος του διακομιστή προσθέτει αποθετήρια από τους φακέλους του διακομιστή.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Μόνο εσείς εισαγάγατε αυτή τη διεύθυνση. Η ενιαία σύνδεση (SSO) δεν θα την αντιστοιχίσει έως ότου την επιβεβαιώσει ο κάτοχος του διακομιστή.';

  @override
  String get settingsServerPeople => 'Άτομα';

  @override
  String get settingsServerPeopleDescription =>
      'Όλοι όσοι έχουν λογαριασμό σε αυτόν τον διακομιστή, και αν η διεύθυνση email τους έχει επιβεβαιωθεί.';

  @override
  String get serverPeopleLabel => 'Λογαριασμοί';

  @override
  String get serverPeopleOwnerOnly =>
      'Μόνο ο κάτοχος του διακομιστή μπορεί να βλέπει όλους τους λογαριασμούς και να επιβεβαιώνει διευθύνσεις email.';

  @override
  String get serverPeopleEmailNotConfirmed => 'Το email δεν έχει επιβεβαιωθεί';

  @override
  String get serverPeopleConfirmEmail => 'Επιβεβαίωση email';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Επιβεβαιώνετε ότι το $email ανήκει στον $name; Η ενιαία σύνδεση (SSO) θα αντιστοιχίσει αυτή τη διεύθυνση στον λογαριασμό του.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return 'Επιβεβαιώθηκε το $email.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Οι πράκτορες χρειάζονται sandbox σε αυτόν τον διακομιστή';

  @override
  String get runSandboxUnavailable =>
      'Αυτός ο διακομιστής δεν έχει sandbox, γι\' αυτό μόνο ο κάτοχός του μπορεί να εκτελεί εδώ πράκτορες. Ο κάτοχος μπορεί να εγκαταστήσει το sandbox ή να απενεργοποιήσει την απομόνωση για όλους.';

  @override
  String get repoPathIssueHostPath =>
      'Αυτός ο φάκελος βρίσκεται εκτός του αποθηκευτικού χώρου του χώρου εργασίας. Επιβεβαιώστε ότι αυτός ο διακομιστής επιτρέπεται να τον χρησιμοποιεί.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Αυτός ο φάκελος βρίσκεται εκτός του αποθηκευτικού χώρου του χώρου εργασίας. Μόνο ο κάτοχος του διακομιστή μπορεί να τον επιβεβαιώσει.';

  @override
  String get repoPathIssueMissing =>
      'Δεν υπάρχει πλέον τίποτα σε αυτή τη διαδρομή στον διακομιστή. Αφαιρέστε αυτό το αποθετήριο και προσθέστε το ξανά από τον τρέχοντα φάκελό του.';

  @override
  String get repoPathIssueUnusable =>
      'Αυτός ο φάκελος δεν μπορεί να χρησιμοποιηθεί ως αποθετήριο. Αφαιρέστε τον και προσθέστε το αποθετήριο από άλλο φάκελο.';

  @override
  String get repoPathConfirm => 'Επιβεβαίωση';

  @override
  String get repoPathConfirmAll => 'Επιβεβαίωση όλων';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count φάκελοι βρίσκονται εκτός του αποθηκευτικού χώρου του χώρου εργασίας',
      one:
          '1 φάκελος βρίσκεται εκτός του αποθηκευτικού χώρου του χώρου εργασίας',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Επιβεβαιώστε ότι αυτός ο διακομιστής επιτρέπεται να τους χρησιμοποιεί. Κάθε αποθετήριο ελέγχεται ξανά με τη δική σας πρόσβαση.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Συνδεθείτε στο $provider για να δείτε τον κώδικα αυτού του αποθετηρίου.';
  }

  @override
  String get repoCodeSignIn => 'Σύνδεση';

  @override
  String get ideContentSearchFailed => 'Δεν ήταν δυνατή η αναζήτηση στα αρχεία';

  @override
  String get ideWorktreeFileUnavailable =>
      'Αυτό το αρχείο δεν είναι διαθέσιμο σε αυτό το worktree.';

  @override
  String get ideChangesLoadFailed => 'Δεν ήταν δυνατή η φόρτωση των αλλαγών';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Αυτή η διαδρομή δείχνει πλέον σε διαφορετικό αποθετήριο στο $forge. Ένας διαχειριστής χώρου εργασίας πρέπει να την επανασυνδέσει πριν μπορέσει να χρησιμοποιηθεί.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Μόνο ο κάτοχος του διακομιστή μπορεί να επαναφέρει αντίγραφα ασφαλείας. Μπορείτε όμως ακόμη να τα κατεβάσετε.';

  @override
  String get terminalReadOnlyBadge => 'Μόνο για ανάγνωση';

  @override
  String get terminalReadOnlyHint =>
      'Μπορείτε να παρακολουθείτε αυτό το τερματικό. Για να πληκτρολογήσετε, να αλλάξετε μέγεθος ή να το σταματήσετε χρειάζεται δικαίωμα εγγραφής σε κάθε αποθετήριο αυτής της συνομιλίας.';

  @override
  String get environmentOperateNeedsWrite =>
      'Μπορείτε να παρακολουθείτε αυτό το περιβάλλον. Η εκκίνηση, η διακοπή ή η επανεκκίνησή του χρειάζονται δικαίωμα εγγραφής σε κάθε αποθετήριο της συνομιλίας.';

  @override
  String get environmentHostApprovalOwner =>
      'Εκτελείται σε αυτόν τον διακομιστή. Εγκρίνετέ το για να μπορέσει να ξεκινήσει.';

  @override
  String get environmentHostApprovalMember =>
      'Εκτελείται σε αυτόν τον διακομιστή. Ο κάτοχος του διακομιστή πρέπει να το εγκρίνει πριν μπορέσει να ξεκινήσει.';

  @override
  String get environmentHostApprove => 'Έγκριση';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Εγκρίνετέ το ως διαχειριστής χώρου εργασίας: μόνο το αντίγραφο ενός διαχειριστή εμφανίζει τις μυστικές τιμές του, και η έγκριση τις αποθηκεύει ξανά.';

  @override
  String get environmentHostUnapproved =>
      'Ο κάτοχος του διακομιστή δεν έχει εγκρίνει ακόμη αυτό το περιβάλλον, γι\' αυτό δεν μπορεί να εκτελεστεί σε αυτόν τον διακομιστή.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Δεν έχετε εγκρίνει ακόμη αυτό το περιβάλλον. Εκτελείται σε αυτόν τον διακομιστή, οπότε θα ξεκινήσει αφού εγκρίνετε τον ορισμό του.';

  @override
  String get environmentHostApprovalReview => 'Έλεγχος και έγκριση';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Συνδεθείτε στο $provider για να ανοίξετε αυτόν τον χώρο.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'Ο λογαριασμός σας στο $forge δεν μπορεί να διαβάσει ένα αποθετήριο που χρησιμοποιεί αυτός ο χώρος.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'Ο λογαριασμός σας στη φιλοξενία κώδικα δεν μπορεί να διαβάσει ένα αποθετήριο που χρησιμοποιεί αυτός ο χώρος.';

  @override
  String get spaceAccessNoGrant =>
      'Δεν έχετε δικαίωμα ανάγνωσης σε ένα αποθετήριο που χρησιμοποιεί αυτός ο χώρος. Ένας διαχειριστής χώρου εργασίας μπορεί να σας το χορηγήσει.';

  @override
  String get spaceAccessFailed => 'Αυτός ο χώρος δεν μπόρεσε να ανοίξει.';

  @override
  String get contextExplorerRefused =>
      'Η ανάλυση του πλαισίου δεν είναι διαθέσιμη σε αυτή τη συνεδρία.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Ένα συνδεδεμένο αποθετήριο χρειάζεται και ιδιοκτήτη (οργανισμό) και όνομα αποθετηρίου.';

  @override
  String get repoCodeNoReadGrant =>
      'Δεν έχετε πρόσβαση ανάγνωσης σε αυτό το αποθετήριο. Ένας διαχειριστής του χώρου εργασίας μπορεί να τη δώσει.';

  @override
  String get repoCodeNoWriteGrant =>
      'Μπορείτε να διαβάσετε αυτό το αποθετήριο, αλλά δεν μπορείτε να το αλλάξετε. Ένας διαχειριστής του χώρου εργασίας μπορεί να δώσει πρόσβαση εγγραφής.';

  @override
  String get repoCodeNoReviewGrant =>
      'Μπορείτε να διαβάσετε αυτό το αποθετήριο, αλλά δεν μπορείτε να το αξιολογήσετε. Ένας διαχειριστής του χώρου εργασίας μπορεί να δώσει πρόσβαση αξιολόγησης.';

  @override
  String get rigWatchOnlyBadge => 'Μόνο προβολή';

  @override
  String get rigWatchOnlyHint =>
      'Μπορείτε να παρακολουθείτε αυτό το μηχάνημα. Ο έλεγχός του, η προώθηση των θυρών του, η επικόλληση σε αυτό ή η απόθεση αρχείων πάνω του απαιτούν πρόσβαση εγγραφής σε όλα τα αποθετήρια αυτού του χώρου.';

  @override
  String get rigStartNeedsWrite =>
      'Η εκκίνηση ενός μηχανήματος εδώ απαιτεί πρόσβαση εγγραφής σε όλα τα αποθετήρια αυτού του χώρου. Ένας διαχειριστής του χώρου εργασίας μπορεί να τη δώσει.';

  @override
  String get rigViewRefused =>
      'Δεν μπορείτε να δείτε αυτό το μηχάνημα. Ανήκει σε χώρο στον οποίο δεν έχετε πρόσβαση ανάγνωσης.';

  @override
  String get rigPortsWatchOnly =>
      'Η αλλαγή αυτών των θυρών απαιτεί πρόσβαση εγγραφής σε όλα τα αποθετήρια αυτού του χώρου.';

  @override
  String get rigHolderOnly =>
      'Μόνο το άτομο για το οποίο άνοιξε αυτό το μηχάνημα μπορεί να το ελέγχει. Χρησιμοποιεί τις δικές του συνδέσεις.';

  @override
  String get rigHolderOnlyHint =>
      'Μπορείτε να παρακολουθείτε αυτό το μηχάνημα. Χρησιμοποιεί τις συνδέσεις του ατόμου για το οποίο ανοίχτηκε, οπότε μόνο εκείνο μπορεί να το ελέγχει, να προωθεί τις θύρες του, να επικολλά σε αυτό ή να αφήνει αρχεία πάνω του.';

  @override
  String get refusalStorageBusy =>
      'Η βάση δεδομένων του διακομιστή είναι απασχολημένη αυτή τη στιγμή. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get refusalStorageFull =>
      'Ο διακομιστής έχει εξαντλήσει τον χώρο στον δίσκο, οπότε τίποτα δεν μπορεί να αποθηκευτεί. Ο κάτοχος του διακομιστή πρέπει να ελευθερώσει λίγο χώρο.';

  @override
  String get refusalStorageDamaged =>
      'Τα δεδομένα αυτού του χώρου εργασίας είναι κατεστραμμένα. Ο κάτοχος του διακομιστή πρέπει να τα επαναφέρει από ένα αντίγραφο ασφαλείας.';

  @override
  String get refusalStorageReadOnly =>
      'Αυτός ο χώρος εργασίας είναι μόνο για ανάγνωση έως ότου ο κάτοχος του διακομιστή τον επαναφέρει από ένα αντίγραφο ασφαλείας, οπότε οι αλλαγές δεν μπορούν να αποθηκευτούν.';

  @override
  String get refusalStorageNewerSchema =>
      'Αυτά τα δεδομένα γράφτηκαν από μια νεότερη έκδοση του διακομιστή. Ενημερώστε τον διακομιστή και δοκιμάστε ξανά.';

  @override
  String get refusalStorageForeignFile =>
      'Ο διακομιστής βρήκε ένα αρχείο βάσης δεδομένων που δεν έγραψε ο ίδιος. Ο κάτοχος του διακομιστή πρέπει να ελέγξει τον φάκελο δεδομένων του διακομιστή.';

  @override
  String get refusalWorkspaceDeleted => 'Αυτός ο χώρος εργασίας διαγράφηκε.';

  @override
  String get refusalIdempotencyInProgress =>
      'Αυτό το αίτημα εξακολουθεί να υποβάλλεται σε επεξεργασία. Περιμένετε να ολοκληρωθεί και μετά ελέγξτε το αποτέλεσμα.';

  @override
  String get refusalImportMissingSource =>
      'Δεν υπάρχει αρχείο σε αυτή τη διαδρομή στον διακομιστή. Δεν αντικαταστάθηκε τίποτα.';

  @override
  String get refusalImportDamaged =>
      'Αυτό το αρχείο είναι κατεστραμμένο, οπότε δεν μπορεί να επαναφερθεί. Δεν αντικαταστάθηκε τίποτα.';

  @override
  String get refusalImportChecksumMismatch =>
      'Αυτό το αρχείο δεν ταιριάζει με το άθροισμα ελέγχου που κατέγραψε το αντίγραφο ασφαλείας του, οπότε ίσως έχει αλλοιωθεί ή καταστραφεί. Δεν αντικαταστάθηκε τίποτα.';

  @override
  String get refusalImportNewerSchema =>
      'Αυτό το αρχείο γράφτηκε από μια νεότερη έκδοση του διακομιστή. Ενημερώστε τον διακομιστή για να το επαναφέρετε. Δεν αντικαταστάθηκε τίποτα.';

  @override
  String get refusalImportForeignFile =>
      'Αυτό το αρχείο δεν είναι βάση δεδομένων χώρου εργασίας. Δεν αντικαταστάθηκε τίποτα.';

  @override
  String get refusalImportSchemaMismatch =>
      'Αυτό το αρχείο δεν μπόρεσε να μετατραπεί στη μορφή αυτού του διακομιστή. Δεν αντικαταστάθηκε τίποτα.';

  @override
  String get refusalImportRouteConflict =>
      'Αυτό το αρχείο περιέχει συνδέσμους που ανήκουν σε άλλον χώρο εργασίας σε αυτόν τον διακομιστή, και η επαναφορά θα τους αποσπούσε. Δεν αντικαταστάθηκε τίποτα.';

  @override
  String get workspaceReadOnlyBannerTitle =>
      'Αυτός ο χώρος εργασίας είναι μόνο για ανάγνωση';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Τα δεδομένα του απέτυχαν στον έλεγχο ακεραιότητας, οπότε δεν μπορούν να αποθηκευτούν αλλαγές. Όλα είναι ακόμη αναγνώσιμα. Ο κάτοχος του διακομιστή μπορεί να τον επαναφέρει από ένα αντίγραφο ασφαλείας.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Τα δεδομένα του απέτυχαν στον έλεγχο ακεραιότητας, οπότε δεν μπορούν να αποθηκευτούν αλλαγές. Όλα είναι ακόμη αναγνώσιμα. Επαναφέρετέ τον από ένα αντίγραφο ασφαλείας για να είναι ξανά εγγράψιμος.';

  @override
  String get workspaceReadOnlyBannerAction => 'Άνοιγμα αντιγράφων ασφαλείας';

  @override
  String get serverNoticesLabel => 'Χρειάζεται την προσοχή σας';

  @override
  String get serverNoticeReadOnlyStatus => 'Μόνο για ανάγνωση';

  @override
  String serverNoticeSince(String time) {
    return 'Από $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'Η βάση δεδομένων του απέτυχε στον έλεγχο ακεραιότητας, οπότε εξυπηρετεί μόνο αναγνώσεις και απορρίπτει κάθε αλλαγή. Επαναφέρετέ την από ένα αντίγραφο ασφαλείας στις λίστες παρακάτω· το τελευταίο καλό αντίγραφό της διατηρείται μέχρι να το κάνετε.';

  @override
  String get serverNoticeDetails => 'Λεπτομέρειες';

  @override
  String get backupSnapshotUnverified => 'Μη επαληθευμένο';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Αυτό το στιγμιότυπο δεν μπορεί να επαληθευτεί. Δεν ολοκληρώθηκε ποτέ, ή λήφθηκε πριν τα στιγμιότυπα καταγράφουν αθροίσματα ελέγχου, οπότε δεν μπορεί να επαναφέρει ολόκληρη την εγκατάσταση. Τα αρχεία χώρου εργασίας που περιέχει μπορούν ακόμη να επαναφερθούν ένα ένα.';

  @override
  String get backupSnapshotLastGoodCopy => 'Τελευταίο καλό αντίγραφο';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Διατηρείται επειδή περιέχει το τελευταίο καλό αντίγραφο ενός κατεστραμμένου χώρου εργασίας. Ο καθαρισμός το αφήνει ανέπαφο μέχρι να επαναφερθεί αυτός ο χώρος εργασίας.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'Αυτό είναι το τελευταίο καλό αντίγραφο ενός κατεστραμμένου χώρου εργασίας. Αν το διαγράψετε, δεν θα υπάρχει τίποτα άλλο από το οποίο να επαναφερθεί αυτός ο χώρος εργασίας.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count δικαιώματα συγκρατήθηκαν για έλεγχο. Εμφανίζονται στην κορυφή αυτής της σελίδας.',
      one:
          '1 δικαίωμα συγκρατήθηκε για έλεγχο. Εμφανίζεται στην κορυφή αυτής της σελίδας.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'Συγκρατήθηκαν από τα επαναφερθέντα αντίγραφα';

  @override
  String get importHoldsExplainer =>
      'Ένα επαναφερθέν αντίγραφο δεν μπορεί να χορηγήσει τίποτα από μόνο του σε αυτόν τον διακομιστή. Αυτά τα δικαιώματα υπήρχαν σε αυτό: αποδεχτείτε ένα για να το χορηγήσετε ξανά, ή απορρίψτε το για να το αφαιρέσετε.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Οι πράκτορες μπορούν να το κάνουν χωρίς έγκριση: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Οι πράκτορες μπορούν να το κάνουν όταν το εγκρίνει ένα άτομο: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'Εκτέλεση εντολών που ξεκινούν με $command';
  }

  @override
  String get importHoldScopeWorkspace => 'Παντού σε αυτόν τον χώρο εργασίας';

  @override
  String importHoldScopeSpace(String space) {
    return 'Στον χώρο $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'Για τον πράκτορα $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'Τα sandbox μπορούν να εκτελούν $path';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return 'Ο/Η $person μπορεί να αλλάζει το $repo';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return 'Ο/Η $person μπορεί να ελέγχει pull requests στο $repo';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return 'Ο/Η $person αποκτά πρόσβαση $level στο $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return 'Ο/Η $person αποκτά τον ρόλο $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'Ανοιχτή πρόσκληση για συμμετοχή με τον ρόλο $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ανοιχτή πρόσκληση για συμμετοχή με τον ρόλο $role και πρόσβαση ελέγχου ή εγγραφής σε $count αποθετήρια',
      one:
          'Ανοιχτή πρόσκληση για συμμετοχή με τον ρόλο $role και πρόσβαση ελέγχου ή εγγραφής σε $count αποθετήριο',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'Ένα δικαίωμα που αυτή η έκδοση της εφαρμογής δεν μπορεί να περιγράψει';

  @override
  String importHoldRestoredAt(String time) {
    return 'Επαναφέρθηκε $time';
  }

  @override
  String get importHoldAccept => 'Αποδοχή';

  @override
  String get importHoldDismiss => 'Απόρριψη';

  @override
  String get importHoldAcceptTitle => 'Να χορηγηθεί αυτό το δικαίωμα;';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nΗ αποδοχή το χορηγεί αμέσως στον διακομιστή.';
  }

  @override
  String get importHoldAccepted => 'Το δικαίωμα χορηγήθηκε.';

  @override
  String get importHoldNotApplied =>
      'Δεν χορηγήθηκε τίποτα: αυτός ή αυτό για το οποίο ήταν δεν υπάρχει πλέον σε αυτόν τον χώρο εργασίας.';

  @override
  String get mcpWorkspaceServers => 'Διακομιστές MCP χώρου εργασίας';

  @override
  String get mcpWorkspaceServersDescription =>
      'Κάθε εκτέλεση πράκτορα σε αυτόν τον χώρο εργασίας λαμβάνει τα εργαλεία αυτών των διακομιστών, τόσο στο Claude Code όσο και στο ενσωματωμένο harness. Το Control Center συνδέεται σε κάθε διακομιστή και περνά τα εργαλεία του.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Μόνο οι διαχειριστές του χώρου εργασίας μπορούν να δουν και να αλλάξουν τους διακομιστές MCP αυτού του χώρου εργασίας.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'Οι διακομιστές MCP χώρου εργασίας δεν είναι διαθέσιμοι στον συνδεδεμένο διακομιστή.';

  @override
  String get mcpWorkspaceServersEmpty =>
      'Δεν υπάρχουν ακόμη διακομιστές MCP χώρου εργασίας';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Προσθέστε έναν διακομιστή για να δώσετε σε κάθε εκτέλεση πράκτορα αυτού του χώρου εργασίας τα εργαλεία του.';

  @override
  String get mcpAddServer => 'Προσθήκη διακομιστή';

  @override
  String get mcpStatusAwaitingApproval => 'Αναμονή έγκρισης';

  @override
  String get mcpPublicAddressesOnly => 'Μόνο δημόσιες διευθύνσεις';

  @override
  String get mcpApproveServer => 'Έγκριση';

  @override
  String get mcpApprovalStdioOwner =>
      'Αυτός ο διακομιστής εκτελεί μια εντολή στον υπολογιστή του διακομιστή, ως ο χρήστης του διακομιστή. Δεν θα ξεκινήσει μέχρι να τον εγκρίνετε.';

  @override
  String get mcpApprovalStdioMember =>
      'Αυτός ο διακομιστής εκτελεί μια εντολή στον υπολογιστή του διακομιστή, οπότε δεν θα ξεκινήσει μέχρι να τον εγκρίνει ο κάτοχος του διακομιστή.';

  @override
  String get mcpApprovalRemoteOwner =>
      'Αυτός ο διακομιστής μπορεί να συνδεθεί μόνο σε δημόσιες διευθύνσεις. Εγκρίνετε τον για να μπορεί να φτάνει και στο ιδιωτικό δίκτυο του υπολογιστή, όπως το localhost και το τοπικό δίκτυο.';

  @override
  String get mcpApprovalRemoteMember =>
      'Αυτός ο διακομιστής μπορεί να φτάνει μόνο σε δημόσιες διευθύνσεις μέχρι να τον εγκρίνει ο κάτοχος του διακομιστή.';

  @override
  String get mcpServersSettingsSubtitle =>
      'Ο ενσωματωμένος διακομιστής MCP και οι διακομιστές MCP των οποίων τα εργαλεία λαμβάνουν οι εκτελέσεις πρακτόρων σε αυτόν τον χώρο εργασίας.';

  @override
  String get mcpPersonalServers => 'Οι διακομιστές MCP σας';

  @override
  String get mcpPersonalServersDescription =>
      'Μόνο εσείς βλέπετε αυτούς τους διακομιστές, και μόνο οι εκτελέσεις πρακτόρων που ξεκινάτε σε αυτόν τον χώρο εργασίας λαμβάνουν τα εργαλεία τους.';

  @override
  String get mcpPersonalServersUnavailable =>
      'Οι δικοί σας διακομιστές MCP δεν είναι διαθέσιμοι στον συνδεδεμένο διακομιστή.';

  @override
  String get mcpPersonalServersEmpty =>
      'Δεν υπάρχουν ακόμη δικοί σας διακομιστές MCP';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Προσθέστε έναν διακομιστή για να δώσετε στις εκτελέσεις που ξεκινάτε σε αυτόν τον χώρο εργασίας τα εργαλεία του.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Χρησιμοποιείται μόνο από τις εκτελέσεις που ξεκινάτε σε αυτόν τον χώρο εργασίας. Ως κάτοχος του διακομιστή, η αποθήκευση τον εγκρίνει.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Χρησιμοποιείται μόνο από τις εκτελέσεις που ξεκινάτε σε αυτόν τον χώρο εργασίας. Μπορεί να φτάνει μόνο σε δημόσιες διευθύνσεις.';

  @override
  String get mcpServerSignInNeeded =>
      'Συνδεθείτε για να χρησιμοποιήσετε τα εργαλεία αυτού του διακομιστή.';

  @override
  String get mcpServerSignIn => 'Σύνδεση';

  @override
  String mcpServerSignInTitle(String name) {
    return 'Σύνδεση στο $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Απομένουν $count προσπάθειες.',
      one: 'Απομένει 1 προσπάθεια.',
    );
    return 'Αυτός δεν είναι ο κωδικός που εμφάνισε το πρόγραμμα περιήγησης. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'Έληξε ο χρόνος, η σύνδεση απορρίφθηκε ή εισαγάγατε πολλούς λανθασμένους κωδικούς. Ξεκινήστε ξανά για να λάβετε νέα σελίδα σύνδεσης.';

  @override
  String get mcpServerSignInStartAgain => 'Ξεκινήστε ξανά';

  @override
  String mcpServerSignedIn(String name) {
    return 'Συνδεθήκατε στο $name.';
  }

  @override
  String get mcpRemoveServer => 'Κατάργηση διακομιστή';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'Κατάργηση του $name;';
  }

  @override
  String get mcpRemoveServerBody =>
      'Οι εκτελέσεις πρακτόρων χάνουν τα εργαλεία αυτού του διακομιστή, και οι αποθηκευμένες μυστικές τιμές του διαγράφονται.';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'Ενεργοποίηση ή απενεργοποίηση του $name';
  }

  @override
  String get mcpServerEditorAddTitle => 'Προσθήκη διακομιστή MCP';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'Επεξεργασία του $name';
  }

  @override
  String get mcpServerNameHelper =>
      'Γράμματα, ψηφία, παύλες και κάτω παύλες. Οι πράκτορες βλέπουν τα εργαλεία του με αυτό το όνομα.';

  @override
  String get mcpServerNameInvalid =>
      'Χρησιμοποιήστε έως 24 γράμματα, ψηφία, παύλες ή κάτω παύλες, που ξεκινούν με γράμμα ή ψηφίο.';

  @override
  String get mcpServerNameTaken =>
      'Ένας άλλος διακομιστής εδώ έχει ήδη αυτό το όνομα.';

  @override
  String get mcpServerTransportLabel => 'Μεταφορά';

  @override
  String get mcpServerTransportStdio => 'Εντολή';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Εντολή';

  @override
  String get mcpServerCommandRequired =>
      'Εισαγάγετε την εντολή που θα εκτελεστεί.';

  @override
  String get mcpServerArgsLabel => 'Ορίσματα';

  @override
  String get mcpServerArgsHelper => 'Ένα όρισμα ανά γραμμή.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Εισαγάγετε ένα URL http ή https χωρίς όνομα χρήστη, κωδικό πρόσβασης ή #fragment.';

  @override
  String get mcpServerEnvLabel => 'Μεταβλητές περιβάλλοντος';

  @override
  String get mcpServerHeadersLabel => 'Κεφαλίδες';

  @override
  String get mcpServerOauthClientTitle => 'Πελάτης OAuth';

  @override
  String get mcpServerOauthClientDescription =>
      'Μόνο για διακομιστή που συνδέει μόνο πελάτη καταχωρισμένο εκ των προτέρων σε αυτόν. Αφήστε το κενό και το Control Center καταχωρίζεται μόνο του.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'Έχει αποθηκευτεί ένα μυστικό. Εισαγάγετε νέο για αντικατάσταση.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Εισαγάγετε client id χωρίς κενά. Το μυστικό πελάτη απαιτεί client id.';

  @override
  String get mcpServerRegistrationRefused =>
      'Αυτός ο διακομιστής συνδέει μόνο πελάτες καταχωρισμένους εκ των προτέρων. Επεξεργαστείτε τον διακομιστή και εισαγάγετε ένα OAuth client id.';

  @override
  String get mcpServerSecretsDescription =>
      'Οι τιμές αποθηκεύονται ως μυστικά και δεν εμφανίζονται ξανά.';

  @override
  String get mcpServerHeadersExample =>
      'Για παράδειγμα, μια κεφαλίδα Authorization με bearer token.';

  @override
  String get mcpServerEnvAdd => 'Προσθήκη μεταβλητής';

  @override
  String get mcpServerHeaderAdd => 'Προσθήκη κεφαλίδας';

  @override
  String get mcpServerSecretValueHint => 'Τιμή';

  @override
  String get mcpServerSecretNewValueHint => 'Νέα τιμή';

  @override
  String get mcpServerSecretReplace => 'Αντικατάσταση τιμής';

  @override
  String get mcpServerSecretUndo => 'Αναίρεση';

  @override
  String get mcpServerSecretRemovedOnSave => 'Θα αφαιρεθεί κατά την αποθήκευση';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return 'Το $name δεν είναι έγκυρο όνομα μεταβλητής. Χρησιμοποιήστε γράμματα, ψηφία και κάτω παύλες, χωρίς να ξεκινά με ψηφίο.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return 'Το $name δεν μπορεί να οριστεί. Χρησιμοποιήστε έγκυρο όνομα κεφαλίδας που η σύνδεση δεν διαχειρίζεται μόνη της.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Η αλλαγή του τρόπου μεταφοράς αφαιρεί τις αποθηκευμένες τιμές.';

  @override
  String get mcpServerEnabledDescription =>
      'Όταν είναι απενεργοποιημένο, ο διακομιστής δεν ξεκινά και οι πράκτορες δεν βλέπουν τα εργαλεία του.';

  @override
  String get mcpServerEditorStdioMember =>
      'Εκτελείται στον υπολογιστή του διακομιστή, οπότε δεν θα ξεκινήσει μέχρι να τον εγκρίνει ο κάτοχος του διακομιστή. Η αλλαγή του τρόπου εκκίνησής του ζητά νέα έγκριση.';

  @override
  String get mcpServerEditorRemoteMember =>
      'Μπορεί να φτάνει μόνο σε δημόσιες διευθύνσεις μέχρι να τον εγκρίνει ο κάτοχος του διακομιστή. Η αλλαγή του τρόπου σύνδεσής του ζητά νέα έγκριση.';

  @override
  String get mcpServerEditorStdioOwner =>
      'Εκτελείται στον υπολογιστή του διακομιστή ως ο χρήστης του διακομιστή. Η αποθήκευση τον εγκρίνει.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'Η αποθήκευση τον εγκρίνει ώστε να φτάνει και στο ιδιωτικό δίκτυο του υπολογιστή.';

  @override
  String get mcpServerRefusedInvalid =>
      'Το Control Center δεν μπόρεσε να αποθηκεύσει αυτόν τον διακομιστή. Ελέγξτε τις ρυθμίσεις του και δοκιμάστε ξανά.';

  @override
  String get mcpServerNotFound =>
      'Αυτός ο διακομιστής δεν υπάρχει πια. Ίσως κάποιος τον αφαίρεσε.';

  @override
  String get scriptToolCalls => 'Κλήσεις εργαλείων';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κλήσεις',
      one: '1 κλήση',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count σε εκτέλεση';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count επιτυχείς';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count με αποτυχία';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count απορρίφθηκαν';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count ακυρώθηκαν';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count σε ουρά';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count παραλείφθηκαν';
  }

  @override
  String get scriptStepQueued => 'Σε ουρά';

  @override
  String get scriptStepSkipped => 'Παραλείφθηκε';

  @override
  String get scriptGroupLoop => 'Βρόχος';

  @override
  String get scriptGroupEach => 'Για κάθε';

  @override
  String get scriptGroupParallel => 'Παράλληλα';

  @override
  String get scriptGroupFunction => 'Συνάρτηση';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Εμφάνιση $count ακόμη κλήσεων',
      one: 'Εμφάνιση 1 ακόμη κλήσης',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'Κλήσεις χωρίς θέση στο σενάριο';

  @override
  String get scriptToolComputed => 'Εργαλείο';

  @override
  String scriptStepSemantics(String subject, String state) {
    return '$subject, $state';
  }

  @override
  String get scriptSourceLabel => 'Σενάριο';

  @override
  String scriptSourceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count γραμμές',
      one: '1 γραμμή',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'Σε εκτέλεση';

  @override
  String get scriptStateCompleted => 'Ολοκληρώθηκε';

  @override
  String get scriptStateFailed => 'Απέτυχε';

  @override
  String get scriptStateTimedOut => 'Έληξε ο χρόνος';

  @override
  String get scriptStateCancelled => 'Ακυρώθηκε';

  @override
  String get scriptStateMemoryExceeded => 'Εξάντληση μνήμης';

  @override
  String get scriptStateOutputExceeded => 'Υπερβολική έξοδος';

  @override
  String get scriptStateSandboxError => 'Σφάλμα sandbox';

  @override
  String get scriptStateRefused => 'Απορρίπτεται';

  @override
  String get transcriptToolDenied => 'Απορρίφθηκε';

  @override
  String get transcriptStatusRunningScript => 'Εκτελεί ένα σενάριο…';

  @override
  String get scriptOriginLine => 'Από ένα σενάριο που εκτελεί ο πράκτορας';

  @override
  String get scriptOriginShow => 'Εμφάνιση σεναρίου';

  @override
  String get codeModeTitle => 'Λειτουργία κώδικα';

  @override
  String get codeModeSubtitle =>
      'Οι πράκτορες μπορούν να γράφουν ένα σύντομο σενάριο που καλεί τα εργαλεία τους, αντί να τα καλούν ένα κάθε φορά.';

  @override
  String get codeModeUnavailable => 'Μη διαθέσιμο';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Αυτός ο διακομιστής δεν μπορεί να εκτελέσει σενάρια, οπότε οι πράκτορες εδώ καλούν τα εργαλεία τους ένα κάθε φορά. Ο διακομιστής λέει: $reason';
  }

  @override
  String get codeModeNoReason => 'δεν δόθηκε αιτιολογία.';

  @override
  String get codeModeViewExecutions => 'Προβολή εκτελέσεων κώδικα';

  @override
  String get codeModeLimitsLabel => 'Όρια';

  @override
  String get codeModeLimitsSubtitle =>
      'Πόσο μεγάλο και πόσο μακριά μπορεί να φτάσει ένα σενάριο. Οι προεπιλογές ταιριάζουν στους περισσότερους χώρους εργασίας.';

  @override
  String get codeModeLimitsDisclosure => 'Προσαρμογή ορίων';

  @override
  String get codeModeLimitsAtDefaults => 'Προεπιλογές';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αλλαγές',
      one: '1 αλλαγή',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'Χρήση προεπιλογών';

  @override
  String get codeModeLimitWallClock => 'Χρόνος ανά σενάριο';

  @override
  String get codeModeLimitWallClockHelp =>
      'Ο χρόνος αναμονής για έναν άνθρωπο δεν μετράει.';

  @override
  String get codeModeLimitCpu => 'Χρόνος επεξεργαστή';

  @override
  String get codeModeLimitCpuHelp =>
      'Ο χρόνος που το ίδιο το σενάριο αφιερώνει σε υπολογισμούς.';

  @override
  String get codeModeLimitHeap => 'Μνήμη';

  @override
  String get codeModeLimitHeapHelp =>
      'Η μνήμη που μπορεί να χρησιμοποιεί το σενάριο όσο εκτελείται.';

  @override
  String get codeModeLimitNestedCalls => 'Κλήσεις εργαλείων ανά σενάριο';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'Οι κλήσεις πέρα από αυτό το όριο απορρίπτονται, και το σενάριο ενημερώνεται για τον λόγο.';

  @override
  String get codeModeLimitInFlight => 'Κλήσεις ταυτόχρονα';

  @override
  String get codeModeLimitInFlightHelp =>
      'Οι κλήσεις που μπορεί να είναι σε εκτέλεση ταυτόχρονα για ένα σενάριο.';

  @override
  String get codeModeLimitOutputTokens => 'Έξοδος που διαβάζει ο πράκτορας';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'Η μεγαλύτερη έξοδος περικόπτεται· ο πράκτορας μπορεί να διαβάσει τα υπόλοιπα κατόπιν αιτήματος.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Προεπιλογή $defaultValue. Από $min έως $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'Εισαγάγετε έναν ακέραιο αριθμό από $min έως $max.';
  }

  @override
  String get codeModeSuffixSeconds => 'δευτ.';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'κλήσεις';

  @override
  String get codeModeSuffixTokens => 'tokens';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Αυτός ο διακομιστής εκτελεί το πολύ $count σενάρια τη φορά, σε όλους τους χώρους εργασίας.',
      one:
          'Αυτός ο διακομιστής εκτελεί το πολύ 1 σενάριο τη φορά, σε όλους τους χώρους εργασίας.',
    );
    return '$_temp0';
  }

  @override
  String codeModeUnitMilliseconds(String value) {
    return '$value ms';
  }

  @override
  String codeModeUnitSeconds(String value) {
    return '$value δευτ.';
  }

  @override
  String codeModeUnitMinutesSeconds(String minutes, String seconds) {
    return '$minutes λεπτ. $seconds δευτ.';
  }

  @override
  String get codeModeRefusedLimitUnknown =>
      'Ο διακομιστής δεν γνωρίζει ένα από αυτά τα όρια.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'Ένα από αυτά τα όρια είναι εκτός των τιμών που επιτρέπει ο διακομιστής.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'Ο διακομιστής δεν αναγνώρισε αυτή τη ρύθμιση.';

  @override
  String get runsPageTitle => 'Εκτελέσεις';

  @override
  String get runsPageSubtitle =>
      'Κάθε εκτέλεση πράκτορα σε αυτόν τον χώρο εργασίας, από την πιο πρόσφατη: σε τι εκτελέστηκε, πώς τελείωσε και τα αρχεία καταγραφής της.';

  @override
  String get runsFilterSpace => 'Χώρος';

  @override
  String get runsFilterConversation => 'Συνομιλία';

  @override
  String get runsFilterRole => 'Ρόλος';

  @override
  String runsFilterChildrenOf(String title) {
    return 'Θυγατρικές συνομιλίες του $title';
  }

  @override
  String get runsFilterModel => 'Μοντέλο';

  @override
  String get runsFilterStatus => 'Κατάσταση';

  @override
  String get runsFilterEndReason => 'Πώς τελείωσε';

  @override
  String get runsFilterAll => 'Όλα';

  @override
  String get runsFilterClear => 'Καθαρισμός φίλτρων';

  @override
  String get runsEmpty => 'Δεν ταιριάζει καμία εκτέλεση';

  @override
  String get runsEmptyDescription =>
      'Οι εκτελέσεις εμφανίζονται εδώ μόλις ένας πράκτορας αρχίσει να εργάζεται.';

  @override
  String get runsLoadOlder => 'Φόρτωση παλαιότερων εκτελέσεων';

  @override
  String get runsAllLoaded => 'Δεν υπάρχουν παλαιότερες εκτελέσεις';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'Δεν ήταν δυνατή η φόρτωση παλαιότερων εκτελέσεων: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'Εκτέλεση σε $conversation, $status, ξεκίνησε $started';
  }

  @override
  String get runsDurationRunning => 'Σε εκτέλεση';

  @override
  String get runEndCompleted => 'Ολοκληρώθηκε';

  @override
  String get runEndError => 'Απέτυχε';

  @override
  String get runEndStoppedByUser => 'Διακόπηκε από άτομο';

  @override
  String get runEndBudget => 'Εξαντλήθηκε ο προϋπολογισμός';

  @override
  String get runEndSilence => 'Σιώπησε';

  @override
  String get runEndUsageLimit => 'Όριο χρήσης';

  @override
  String get runEndServerStopped => 'Ο διακομιστής σταμάτησε';

  @override
  String get runEndArchived => 'Σταμάτησε: η συνομιλία του αρχειοθετήθηκε';

  @override
  String get runDetailBack => 'Όλες οι εκτελέσεις';

  @override
  String get runDetailNotFound => 'Αυτή η εκτέλεση δεν είναι διαθέσιμη';

  @override
  String get runDetailStarted => 'Ξεκίνησε';

  @override
  String get runDetailEnded => 'Έληξε';

  @override
  String get runDetailDuration => 'Διάρκεια';

  @override
  String get runDetailModel => 'Μοντέλο';

  @override
  String get runDetailEndReason => 'Πώς τελείωσε';

  @override
  String get runDetailConversation => 'Συνομιλία';

  @override
  String get runDetailOpenConversation => 'Άνοιγμα συνομιλίας';

  @override
  String get runDetailError => 'Σφάλμα';

  @override
  String get runDetailSummary => 'Σύνοψη';

  @override
  String get runDetailParent => 'Ξεκίνησε από';

  @override
  String get runDetailChildren => 'Εκτελέσεις που ξεκίνησε';

  @override
  String get runDetailTranscript => 'Πρακτικό';

  @override
  String get runDetailRawLog => 'Ακατέργαστο αρχείο καταγραφής';

  @override
  String get runDetailLogPath => 'Αρχείο καταγραφής';

  @override
  String get runDetailCopyLogPath => 'Αντιγραφή διαδρομής αρχείου καταγραφής';

  @override
  String get runDetailNoLog => 'Αυτή η εκτέλεση δεν έγραψε αρχείο καταγραφής';

  @override
  String get runDetailLogTrimmed =>
      'Οι παλαιότερες γραμμές περικόπηκαν από τον διακομιστή';

  @override
  String get runDetailLogFailed =>
      'Δεν ήταν δυνατή η ανάγνωση του αρχείου καταγραφής';

  @override
  String get runDetailRecord => 'Εκτέλεση';

  @override
  String get agentsPanelViewLogs => 'Προβολή αρχείων καταγραφής';

  @override
  String get observabilityRunsButton => 'Εκτελέσεις';

  @override
  String get paletteRuns => 'Εκτελέσεις πρακτόρων';

  @override
  String get codeExecutionsTitle => 'Εκτελέσεις κώδικα';

  @override
  String get codeExecutionsSubtitle =>
      'Σενάρια που εκτέλεσαν πράκτορες σε αυτόν τον χώρο εργασίας, με κάθε κλήση εργαλείου που έκαναν.';

  @override
  String get codeExecutionsEmpty =>
      'Δεν έχει εκτελεστεί ακόμη κανένα σενάριο εδώ.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'Δεν υπάρχουν σενάρια που να ταιριάζουν σε αυτά τα φίλτρα.';

  @override
  String get codeExecutionsStatusFilter => 'Αποτέλεσμα';

  @override
  String get codeExecutionsAllOutcomes => 'Όλα τα αποτελέσματα';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αποτελέσματα',
      one: '1 αποτέλεσμα',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'Σενάρια από μία εκτέλεση';

  @override
  String get codeExecutionsScopeConversation => 'Σενάρια από μία συνομιλία';

  @override
  String get codeExecutionsShowAll => 'Εμφάνιση όλων';

  @override
  String get codeExecutionUntitled => 'Σενάριο χωρίς τίτλο';

  @override
  String get codeExecutionRecord => 'Εγγραφή';

  @override
  String get codeExecutionBackToList => 'Πίσω στις εκτελέσεις κώδικα';

  @override
  String get codeExecutionNotFound =>
      'Αυτή η εκτέλεση κώδικα δεν βρίσκεται σε αυτόν τον χώρο εργασίας. Ίσως αφαιρέθηκε μαζί με την εκτέλεση στην οποία ανήκε.';

  @override
  String get codeExecutionRefusedSpace =>
      'Αυτό το σενάριο εκτελέστηκε σε χώρο που δεν μπορείτε να ανοίξετε, οπότε η εγγραφή του παραμένει κρυφή.';

  @override
  String get codeExecutionOpenRecord => 'Άνοιγμα εγγραφής';

  @override
  String get codeExecutionFactStarted => 'Ξεκίνησε';

  @override
  String get codeExecutionFactDuration => 'Διάρκεια';

  @override
  String get codeExecutionFactCalls => 'Κλήσεις εργαλείων';

  @override
  String get codeExecutionFactSurface => 'Εκτελέστηκε μέσω';

  @override
  String get codeExecutionSurfaceHarness => 'Ενσωματωμένος πράκτορας';

  @override
  String get codeExecutionSurfaceMcp => 'Εξωτερικός πράκτορας';

  @override
  String get codeExecutionFactCpu => 'Χρόνος επεξεργαστή';

  @override
  String get codeExecutionFactMemory => 'Μέγιστη μνήμη';

  @override
  String get codeExecutionOpenConversation => 'Άνοιγμα συνομιλίας';

  @override
  String get codeExecutionRunScripts => 'Σενάρια σε αυτήν την εκτέλεση';

  @override
  String get codeExecutionScript => 'Σενάριο';

  @override
  String get codeExecutionConsole => 'Κονσόλα';

  @override
  String get codeExecutionOutputTruncated =>
      'Η έξοδος περικόπηκε ώστε να χωρέσει σε ό,τι διατηρείται.';

  @override
  String get codeExecutionNoPayload =>
      'Το σενάριο και η έξοδός του δεν διατηρούνται πλέον.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κλήσεις εργαλείων',
      one: '1 κλήση εργαλείου',
      zero: 'Κλήσεις εργαλείων',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'Το σενάριο δεν κάλεσε κανένα εργαλείο.';

  @override
  String get codeExecutionCallCompleted => 'Ολοκληρώθηκε';

  @override
  String get codeExecutionCallFailed => 'Απέτυχε';

  @override
  String get codeExecutionCallDenied => 'Απορρίφθηκε';

  @override
  String get codeExecutionCallCancelled => 'Ακυρώθηκε';

  @override
  String get codeExecutionCallTimedOut => 'Έληξε ο χρόνος';

  @override
  String get codeExecutionCallUnknownTool => 'Άγνωστο εργαλείο';

  @override
  String get codeExecutionCallInvalidArgs => 'Μη έγκυρα ορίσματα';

  @override
  String get codeExecutionGateAllowed => 'Επιτρέπεται';

  @override
  String get codeExecutionGateApproved => 'Εγκρίθηκε από άνθρωπο';

  @override
  String get codeExecutionGateDenied => 'Απορρίφθηκε';

  @override
  String get codeExecutionGateNotReached => 'Δεν ελέγχθηκε';

  @override
  String codeExecutionCallWaited(String duration) {
    return 'Αναμονή $duration για άνθρωπο';
  }

  @override
  String get codeExecutionCallArguments => 'Ορίσματα';

  @override
  String get codeExecutionCallResult => 'Αποτέλεσμα';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'Επέστρεψε $size';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes',
      one: '1 byte',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'Το σενάριο προκάλεσε σφάλμα και δεν το χειρίστηκε κανείς.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'Το σενάριο προκάλεσε $name και δεν το χειρίστηκε κανείς.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'Το σενάριο περίμενε κάτι που δεν μπορούσε ποτέ να ολοκληρωθεί.';

  @override
  String get codeExecutionEndedCpu =>
      'Το σενάριο εξάντλησε τον χρόνο επεξεργαστή του.';

  @override
  String get codeExecutionEndedHeap => 'Το σενάριο έφτασε το όριο μνήμης του.';

  @override
  String get codeExecutionEndedOutput =>
      'Το σενάριο έγραψε περισσότερη έξοδο από όση επιτρέπεται σε ένα σενάριο.';

  @override
  String get codeExecutionEndedDeadline => 'Το σενάριο ξέμεινε από χρόνο.';

  @override
  String get codeExecutionEndedCancelled =>
      'Το σενάριο ακυρώθηκε πριν ολοκληρωθεί.';

  @override
  String get codeExecutionEndedShutdown =>
      'Ο διακομιστής τερματίστηκε ενώ εκτελούνταν το σενάριο.';

  @override
  String get codeExecutionEndedServerStopped =>
      'Ο διακομιστής σταμάτησε ενώ εκτελούνταν το σενάριο. Η εγγραφή έκλεισε όταν ξεκίνησε ξανά ο διακομιστής.';

  @override
  String get codeExecutionEndedInternal =>
      'Το πρόγραμμα που εκτελεί σενάρια απέτυχε από μόνο του.';

  @override
  String get codeExecutionEndedStart =>
      'Το πρόγραμμα που εκτελεί σενάρια δεν μπόρεσε να ξεκινήσει.';

  @override
  String get codeExecutionEndedLockdown =>
      'Το πρόγραμμα που εκτελεί σενάρια δεν μπόρεσε να περιοριστεί πλήρως, οπότε το σενάριο δεν εκτελέστηκε.';

  @override
  String get codeExecutionEndedExited =>
      'Το πρόγραμμα που εκτελεί σενάρια σταμάτησε πριν ολοκληρωθεί το σενάριο.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'Το πρόγραμμα που εκτελεί σενάρια παραβίασε τους κανόνες λειτουργίας του και διακόπηκε.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'Το πρόγραμμα που εκτελεί σενάρια έπαψε να ανταποκρίνεται και διακόπηκε.';

  @override
  String get codeExecutionEndedHostError =>
      'Ο διακομιστής απέτυχε κατά την εκτέλεση του σεναρίου.';

  @override
  String get codeExecutionRunningNote =>
      'Εκτελείται ακόμα. Οι κλήσεις εργαλείων του εμφανίζονται εδώ καθώς ολοκληρώνονται, και το αποτέλεσμά του όταν τελειώσει.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Τα σενάρια ενός χώρου εργασίας χρησιμοποιούν το πολύ $count από αυτά.',
      one: 'Τα σενάρια ενός χώρου εργασίας χρησιμοποιούν το πολύ 1 από αυτά.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Στόχος';

  @override
  String get wakeOriginGoalCheck => 'Έλεγχος στόχου';

  @override
  String get wakeOriginGoalReview => 'Ανασκόπηση στόχου';

  @override
  String get wakeOriginSchedule => 'Χρονοδιάγραμμα';

  @override
  String get wakeOriginWatch => 'Παρακολούθηση';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Απάντηση από τη γονική συνομιλία',
      'other': 'Απάντηση από $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Απάντηση';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Μήνυμα από τη γονική συνομιλία',
      'other': 'Μήνυμα από $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'Μήνυμα';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Ολοκληρωμένη εργασία από τη γονική συνομιλία',
      'other': 'Ολοκληρωμένη εργασία από $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Ολοκληρωμένη εργασία';

  @override
  String get wakeOriginLimitReset => 'Επαναφορά ορίου';

  @override
  String get wakeOriginRecovery => 'Ανάκτηση';

  @override
  String get wakeOriginAssignment => 'Ανάθεση';

  @override
  String get wakeOriginPipelineStep => 'Βήμα pipeline';

  @override
  String get wakeOriginImprovementReview => 'Ανασκόπηση βελτιώσεων';

  @override
  String get wakeKindStopped =>
      'Κρατήθηκε επειδή ένα άτομο σταμάτησε την εκτέλεση.';

  @override
  String get wakeKindAttempts => 'Η παράδοση απέτυχε τρεις φορές.';

  @override
  String get wakeKindAgentDeleted => 'Η συνομιλία δεν υπάρχει πια.';

  @override
  String get wakeKindAgentNotDispatchable => 'Η θυγατρική συνομιλία έκλεισε.';

  @override
  String get wakeKindConversationArchived => 'Η συνομιλία έχει αρχειοθετηθεί.';

  @override
  String get wakeKindPersonRemoved =>
      'Το άτομο για το οποίο ενεργεί έφυγε από τον χώρο εργασίας.';

  @override
  String get wakeKindBudgetBlocked =>
      'Ένας προϋπολογισμός μπλοκάρει μια εκτέλεση.';

  @override
  String get wakeKindTakeOver => 'Ένα άτομο ανέλαβε το worktree.';

  @override
  String get wakeKindRateCapConversation =>
      'Αυτή η συνομιλία ξεκίνησε 30 εκτελέσεις από αφυπνίσεις την τελευταία ώρα.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Αυτός ο χώρος εργασίας ξεκίνησε 300 εκτελέσεις από αφυπνίσεις την τελευταία ώρα.';

  @override
  String get wakeKindLiveRunNoInput =>
      'Η ζωντανή εκτέλεση του πράκτορα εδώ δεν δέχεται είσοδο.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'Η ζωντανή εκτέλεση του πράκτορα εδώ λειτουργεί διαφορετικά, γι\' αυτό αυτή ξεκινά τη δική της εκτέλεση μετά από εκείνη.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'Η ζωντανή εκτέλεση του πράκτορα εδώ ενεργεί για άλλο άτομο, γι\' αυτό αυτή ξεκινά τη δική της εκτέλεση μετά από εκείνη.';

  @override
  String get wakeKindDispatchRefused => 'Η εκτέλεση δεν μπόρεσε να ξεκινήσει.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Δεν υπάρχει διαθέσιμο sandbox για εκτέλεση μόνο για ανάγνωση.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'Το backend αυτού του πράκτορα δεν μπορεί να κρατήσει μια εκτέλεση μόνο για ανάγνωση.';

  @override
  String get wakeKindServerStopped =>
      'Μια επανεκκίνηση του διακομιστή σταμάτησε την εκτέλεση.';

  @override
  String get wakeKindServerRestarted =>
      'Ο διακομιστής επανεκκινήθηκε κατά τη διάρκεια εκτέλεσης ενός ατόμου.';

  @override
  String get wakeKindGuardFailed =>
      'Ένας έλεγχος πριν από την παράδοση απέτυχε.';

  @override
  String get wakeKindLimit =>
      'Αναμονή να επαναφερθεί το όριο χρήσης του παρόχου.';

  @override
  String get wakeKindLimitRunLive =>
      'Αναμονή να τελειώσει η εκτέλεση στο όριο χρήσης.';

  @override
  String get wakeKindWakeMissed =>
      'Χάθηκε όσο ο διακομιστής ήταν εκτός λειτουργίας.';

  @override
  String get wakeKindPipelineRunEnded =>
      'Η εκτέλεση του pipeline της τελείωσε.';

  @override
  String get wakeKindGoalEnded => 'Ο στόχος της τελείωσε.';

  @override
  String get wakeKindGoalBudgetExhausted =>
      'Ο στόχος της εξάντλησε τον προϋπολογισμό του.';

  @override
  String get wakeKindGoalReviewStale =>
      'Ο στόχος άλλαξε από τότε που ζητήθηκε αυτή η ανασκόπηση.';

  @override
  String get wakeKindGoalPaused => 'Ο στόχος της είναι σε παύση.';

  @override
  String get wakeKindGoalHeld => 'Ο στόχος της είναι σε αναμονή.';

  @override
  String get wakeKindGoalStopped => 'Ο στόχος της διακόπηκε.';

  @override
  String get wakeKindAskSettled => 'Η ερώτηση που απαντά έχει ήδη κλείσει.';

  @override
  String get wakeKindRuleEnded => 'Το χρονοδιάγραμμά της τελείωσε.';

  @override
  String get wakeKindUnknown =>
      'Για έναν λόγο που αυτή η έκδοση δεν αναγνωρίζει:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αφυπνίσεις σε αναμονή',
      one: '1 αφύπνιση σε αναμονή',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Προγραμματισμένη για $time';
  }

  @override
  String get wakeStripDueNow => 'Έφτασε η ώρα';

  @override
  String get wakeStripHeld => 'Κρατημένη';

  @override
  String wakeStripExpires(String time) {
    return 'Λήγει $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'Προσπάθεια $attempt';
  }

  @override
  String get wakeStripCancel => 'Ακύρωση αφύπνισης';

  @override
  String get wakeStripDeliverNow => 'Παράδοση τώρα';

  @override
  String get wakeStripResume => 'Συνέχεια';

  @override
  String get wakeStripDismiss => 'Απόρριψη';

  @override
  String get wakeStripResumeAll => 'Συνέχεια όλων';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Μόνο το άτομο του οποίου είναι αυτή η εκτέλεση μπορεί να τη συνεχίσει.';

  @override
  String get wakeReceiptStarted => 'Ξεκίνησε μια εκτέλεση.';

  @override
  String get wakeReceiptPushed => 'Παραδόθηκε στη ζωντανή εκτέλεση.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Ακόμα σε αναμονή. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Δεν παραδόθηκε. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Έχει ήδη παραδοθεί.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Συνεχίστηκαν $count αφυπνίσεις.',
      one: 'Συνεχίστηκε 1 αφύπνιση.',
      zero: 'Δεν συνεχίστηκε τίποτα.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'Αυτή η αφύπνιση ενεργεί για άλλο άτομο. Μόνο εκείνο μπορεί να την παραδώσει ή να τη συνεχίσει.';

  @override
  String get wakeRefusalSettled => 'Αυτή η αφύπνιση έχει ήδη ολοκληρωθεί.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κρατημένα μηνύματα',
      one: '1 κρατημένο μήνυμα',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Αποστολή κρατημένων μηνυμάτων';

  @override
  String get heldSteeringDelete => 'Διαγραφή κρατημένου μηνύματος';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Στάλθηκαν $count κρατημένα μηνύματα.',
      one: 'Στάλθηκε 1 κρατημένο μήνυμα.',
      zero: 'Δεν κρατήθηκε τίποτα.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Ξύπνησε ο ελεγκτής για $countString αναμένοντα στοιχεία',
      'unnamed':
          'Ξύπνησε ο πράκτορας αυτής της συνομιλίας για $countString αναμένοντα στοιχεία',
      'other': 'Ξύπνησε ο $agent για $countString αναμένοντα στοιχεία',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Ξύπνησε ο ελεγκτής',
      'unnamed': 'Ξύπνησε ο πράκτορας αυτής της συνομιλίας',
      'other': 'Ξύπνησε ο $agent',
    });
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$_temp0',
      one: '$_temp1',
    );
    return '$_temp2';
  }

  @override
  String workFeedWakeSkipped(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Μια αφύπνιση για τον ελεγκτή δεν παραδόθηκε.',
      'unnamed':
          'Μια αφύπνιση για τον πράκτορα αυτής της συνομιλίας δεν παραδόθηκε.',
      'other': 'Μια αφύπνιση για τον $agent δεν παραδόθηκε.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker':
          'Μια αφύπνιση για τον ελεγκτή χάθηκε όσο ο διακομιστής ήταν εκτός λειτουργίας.',
      'unnamed':
          'Μια αφύπνιση για τον πράκτορα αυτής της συνομιλίας χάθηκε όσο ο διακομιστής ήταν εκτός λειτουργίας.',
      'other':
          'Μια αφύπνιση για τον $agent χάθηκε όσο ο διακομιστής ήταν εκτός λειτουργίας.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Ορίστηκε χρονοδιάγραμμα για τον πράκτορα αυτής της συνομιλίας.',
      'other': 'Ορίστηκε χρονοδιάγραμμα για τον $agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Το χρονοδιάγραμμα για τον πράκτορα αυτής της συνομιλίας τελείωσε.',
      'other': 'Το χρονοδιάγραμμα για τον $agent τελείωσε.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Άνοιγμα χρονοδιαγράμματος';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Ο πράκτορας αυτής της συνομιλίας άφησε αυτή τη σημείωση για τον εαυτό του, με τα δικά του λόγια:',
      'other':
          'Ο $agent άφησε αυτή τη σημείωση για τον εαυτό του, με τα δικά του λόγια:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => 'Μια υπενθύμιση που όρισε ένα άτομο:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'Σε παύση στο όριο χρήσης του $provider. Το όριο επαναφέρεται στις $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'Σε παύση στο όριο χρήσης του $provider. Συνεχίζει στις $time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Συνεχίστηκε μετά το όριο χρήσης του $provider.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'Δεν αναμένει πια στο όριο χρήσης του $provider.';
  }

  @override
  String get workFeedLimitParkResume => 'Συνέχεια';

  @override
  String get workFeedLimitParkCancel => 'Ακύρωση';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Κατάσταση που παραδόθηκε στον πράκτορα αυτής της συνομιλίας μετά τη συμπύκνωση',
      'other': 'Κατάσταση που παραδόθηκε στον $agent μετά τη συμπύκνωση',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Εμφάνιση λεπτομερειών';

  @override
  String get workFeedHideDetails => 'Απόκρυψη λεπτομερειών';

  @override
  String get workFeedCommandRefused => 'Η εντολή απορρίφθηκε.';

  @override
  String get wakeRuleEndFired => 'Εκτελέστηκε η μία φορά της.';

  @override
  String get wakeRuleEndExpired => 'Έφτασε την ημερομηνία λήξης της.';

  @override
  String get wakeRuleEndRunCap => 'Εξάντλησε τις εκτελέσεις της.';

  @override
  String get wakeRuleEndCostCap => 'Έφτασε το όριο κόστους της.';

  @override
  String get wakeRuleEndGoalEnded => 'Ο στόχος της τελείωσε.';

  @override
  String get wakeRuleEndCancelled => 'Ακυρώθηκε.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'Το άτομό της έφυγε από τον χώρο εργασίας.';

  @override
  String get wakeRuleEndInvalidRow =>
      'Οι αποθηκευμένες ρυθμίσεις της δεν μπορούσαν να διαβαστούν.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'Το διάστημα είναι πολύ σύντομο. Επιλέξτε μεγαλύτερο.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Αυτή η ώρα είναι πολύ σύντομα. Επιλέξτε μεταγενέστερη.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Αυτή η αλυσίδα αφυπνίσεων εξάντλησε τις εκτελέσεις ή τον χρόνο της.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Δεν μπορείτε να διαβάσετε όσα θα παρακολουθούσε αυτό.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Ορίστε λήξη, για παράδειγμα --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Αυτή η συνομιλία έχει ήδη όσα χρονοδιαγράμματα επιτρέπονται.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'Η ώρα δεν μπορεί να διαβαστεί.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'Η σημείωση είναι πολύ μεγάλη.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'Η λήξη είναι πολύ μακριά.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'Ένα όριο εκτελέσεων, ημερών ή προϋπολογισμού είναι εκτός εύρους.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Μόνο ένας βρόχος μπορεί να επιλέξει τη δική του επόμενη ώρα.';

  @override
  String get wakeRuleRefusalWatchRefused =>
      'Αυτό δεν μπορεί να παρακολουθηθεί.';

  @override
  String get wakeRuleRefusalRuleEnded =>
      'Αυτό το χρονοδιάγραμμα έχει ήδη τελειώσει.';

  @override
  String get wakeRuleRefusalNotYours =>
      'Αυτό το χρονοδιάγραμμα ανήκει σε άλλο άτομο.';

  @override
  String get workRefusalUnknown => 'Ο διακομιστής απέρριψε αυτό:';

  @override
  String get goalRefusalAlreadyActive =>
      'Αυτή η συνομιλία έχει ήδη έναν ενεργό στόχο.';

  @override
  String get goalRefusalNotInReview =>
      'Αυτός ο στόχος δεν αναμένει ανασκόπηση.';

  @override
  String get goalRefusalEvidenceIncomplete =>
      'Τα τεκμήρια του στόχου είναι ελλιπή.';

  @override
  String get goalRefusalClaimPending =>
      'Ο ισχυρισμός ότι ολοκληρώθηκε ελέγχεται ακόμα.';

  @override
  String get goalRefusalNotActiveSegment =>
      'Αυτός ο στόχος δεν έχει τμήμα σε εκτέλεση.';

  @override
  String get goalRefusalNotYours =>
      'Μόνο το άτομο που ξεκίνησε αυτόν τον στόχο μπορεί να το κάνει αυτό.';

  @override
  String get goalRefusalNotPaused => 'Βάλτε πρώτα τον στόχο σε παύση.';

  @override
  String get goalRefusalContractInvalid =>
      'Το συμβόλαιο του στόχου δεν μπορεί να διαβαστεί.';

  @override
  String get goalRefusalCommandInvalid =>
      'Αυτή η εντολή /goal δεν μπορεί να διαβαστεί.';

  @override
  String goalCardWorking(int segment) {
    return 'Σε εξέλιξη · τμήμα $segment';
  }

  @override
  String get goalCardWaiting => 'Αναμονή για την επόμενη αφύπνισή του';

  @override
  String get goalCardVerifying => 'Έλεγχος αν έχει ολοκληρωθεί';

  @override
  String goalCardLimitUntil(String time) {
    return 'Σε παύση στο όριο χρήσης · συνεχίζει $time';
  }

  @override
  String get goalCardLimit => 'Σε παύση στο όριο χρήσης';

  @override
  String get goalCardPerson => 'Χρειάζεται άτομο';

  @override
  String get goalCardByPerson => 'Σε παύση από άτομο';

  @override
  String get goalCardNeedsReview =>
      'Αναμονή ανασκόπησης: δηλώνει ότι ολοκληρώθηκε και τίποτα δεν το επιβεβαίωσε';

  @override
  String goalCardSegments(int run, int max) {
    return 'Τμήμα $run από $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'Τμήμα $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent από $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return 'Απομένουν $time';
  }

  @override
  String get goalCardOverdue => 'Πέρασε η προθεσμία του';

  @override
  String get goalCardDoneMeans => 'Ολοκλήρωση σημαίνει';

  @override
  String get goalCardChecks => 'Έλεγχοι';

  @override
  String get goalCardCheckPassed => 'Επιτυχής';

  @override
  String goalCardCheckFailed(int code) {
    return 'Απέτυχε · κωδικός εξόδου $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Έληξε ο χρόνος';

  @override
  String get goalCardCheckNotRerun => 'Δεν εκτελέστηκε ξανά: δεν άλλαξε τίποτα';

  @override
  String get goalCardCheckBroken => 'Δεν μπορεί να εκτελεστεί';

  @override
  String get goalCardCheckNotRun => 'Δεν έχει εκτελεστεί ακόμα';

  @override
  String get goalCardCriterionMet => 'Ικανοποιήθηκε';

  @override
  String get goalCardCriterionUnmet => 'Δεν ικανοποιήθηκε';

  @override
  String get goalCardCriterionCannotTell => 'Δεν μπορεί να κριθεί';

  @override
  String get goalCardVerdictPass => 'Τελευταίος έλεγχος: ολοκληρώθηκε';

  @override
  String get goalCardVerdictFail => 'Τελευταίος έλεγχος: δεν ολοκληρώθηκε';

  @override
  String get goalCardVerdictCannotVerify =>
      'Τελευταίος έλεγχος: δεν μπόρεσε να κριθεί';

  @override
  String get goalCardConcerns => 'Ανησυχίες';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Επαληθεύτηκε από τον $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'Επαληθεύτηκε από τον ίδιο (χωρίς ξεχωριστό ελεγκτή)';

  @override
  String get goalCardClosedByPerson => 'Έκλεισε από άτομο χωρίς επιτυχή έλεγχο';

  @override
  String get goalCardNoMachineCheck => 'Χωρίς αυτόματο έλεγχο';

  @override
  String get goalCardAddCheck => 'Προσθήκη ελέγχου';

  @override
  String get goalCardOpen => 'Άνοιγμα στόχου';

  @override
  String get goalCardApprove => 'Έγκριση ολοκλήρωσης';

  @override
  String get goalCardApproveTitle =>
      'Να κλείσει αυτός ο στόχος ως ολοκληρωμένος;';

  @override
  String get goalCardApproveBody =>
      'Κανένας έλεγχος δεν το επιβεβαίωσε. Το κλείνετε με δική σας ευθύνη, και ο στόχος καταγράφει ότι το έκλεισε άτομο χωρίς επαλήθευση.';

  @override
  String get goalCardApproveConfirm => 'Κλείσιμο ως ολοκληρωμένος';

  @override
  String get goalCardResumeNotYours =>
      'Η συνέχιση ή η αύξηση του προϋπολογισμού του ανήκει σε όποιον τον ξεκίνησε.';

  @override
  String get goalHoldDetailStalled =>
      'Καμία πρόοδος στα τελευταία του τμήματα.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'Αναμονή, μετά από τμήματα χωρίς πρόοδο.';

  @override
  String get goalHoldDetailVerificationFailed =>
      'Ο τελευταίος έλεγχος απέτυχε.';

  @override
  String get goalHoldDetailCannotVerify =>
      'Ο ελεγκτής δεν μπόρεσε να κρίνει αν έχει ολοκληρωθεί.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Δεν υπάρχει διαθέσιμο sandbox για την εκτέλεση των ελέγχων του.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Ο πράκτορας ελεγκτής του δεν είναι διαθέσιμος. Επιλέξτε άλλον ελεγκτή και μετά συνεχίστε.';

  @override
  String get goalHoldDetailCheckBroken =>
      'Αυτός ο έλεγχος δεν μπορεί να εκτελεστεί:';

  @override
  String get goalHoldDetailWakeSkipped => 'Η αφύπνισή του δεν παραδόθηκε.';

  @override
  String get goalHoldDetailClaimPending =>
      'Ο ισχυρισμός ότι ολοκληρώθηκε περιμένει έλεγχο.';

  @override
  String get goalHoldDetailUnanswered =>
      'Μια ερώτηση ή ένα αίτημα έγκρισης προς άτομο έμεινε αναπάντητο.';

  @override
  String get goalHoldDetailLimitParks =>
      'Έφτασε τα όρια χρήσης πολύ συχνά. Ελέγξτε τον και μετά συνεχίστε.';

  @override
  String get goalHoldDetailInput => 'Αναμονή για απάντηση στη συνομιλία.';

  @override
  String get slashHintGoal =>
      'Δουλέψτε προς έναν στόχο μέχρι να ολοκληρωθεί. Επιλογές: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'Επανάληψη μιας εργασίας, σε κάθε διάστημα ή με τον ρυθμό του πράκτορα';

  @override
  String get slashHintSchedule =>
      'Εκτέλεση μιας εργασίας αργότερα: in 2h, at 09:00 ή on a cron';

  @override
  String get slashHintRefine =>
      'Ανασκόπηση της δουλειάς αυτής της συνομιλίας και πρόταση βελτιώσεων';

  @override
  String get notifGoalCompleted => 'Ο στόχος ολοκληρώθηκε';

  @override
  String get notifGoalFailed => 'Ο στόχος απέτυχε';

  @override
  String get notifGoalCancelled => 'Ο στόχος ακυρώθηκε';

  @override
  String get notifGoalBudgetExhausted =>
      'Ο στόχος εξάντλησε τον προϋπολογισμό του';

  @override
  String get notifGoalNeedsReview => 'Ένας στόχος περιμένει την ανασκόπησή σας';

  @override
  String get notifGoalNeedsPerson => 'Ένας στόχος σάς χρειάζεται';

  @override
  String get notifGoalOnHold => 'Ένας στόχος είναι σε αναμονή';

  @override
  String get notifWakeRuleEnded => 'Ένα χρονοδιάγραμμα τελείωσε';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εκκρεμότητες περιμένουν εσάς',
      one: '1 εκκρεμότητα περιμένει εσάς',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Προτάθηκαν $count βελτιώσεις',
      one: 'Προτάθηκε μια βελτίωση',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'Μια εκτέλεση pipeline είναι σε αναμονή στον προϋπολογισμό της';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Δαπάνη $spent από $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'Ο στόχος περιμένει ανασκόπηση';

  @override
  String get inboxGoalNeedsPerson => 'Ο στόχος σάς χρειάζεται';

  @override
  String get inboxImprovementProposed => 'Προτάθηκε βελτίωση';

  @override
  String get improvementRefusalAlreadyDecided =>
      'Κάποιος έχει ήδη αποφασίσει για αυτήν την πρόταση.';

  @override
  String get improvementRefusalCampaignRequired =>
      'Αυτή η αλλαγή δεν πέρασε αξιολόγηση έναντι της τρέχουσας δεξιότητας, ή η δεξιότητα άλλαξε αφού μετρήθηκε. Εκτελέστε ξανά την αξιολόγηση.';

  @override
  String get improvementRefusalChangedSince =>
      'Ο στόχος άλλαξε από τότε που προτάθηκε. Απορρίψτε την και αφήστε τον πράκτορα να προτείνει ξανά.';

  @override
  String get improvementRefusalTargetMissing =>
      'Αυτό που αλλάζει αυτή η πρόταση δεν υπάρχει πια.';

  @override
  String get improvementRefusalCampaignState =>
      'Η αξιολόγηση δεν μπορεί να ξεκινήσει ή να τελειώσει στην τρέχουσα κατάστασή της.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Αυτή η συνομιλία ανασκοπήθηκε πρόσφατα. Δοκιμάστε ξανά αργότερα.';

  @override
  String get improvementRefusalAdminRequired =>
      'Μόνο ένας διαχειριστής του χώρου εργασίας μπορεί να αποφασίσει για αυτήν την πρόταση.';

  @override
  String get improvementKindMemoryFact => 'Γεγονός μνήμης';

  @override
  String get improvementKindPolicy => 'Πολιτική';

  @override
  String get improvementKindSkillEdit => 'Αλλαγή δεξιότητας';

  @override
  String get improvementKindSkillNew => 'Νέα δεξιότητα';

  @override
  String get improvementScopeRepository => 'Αυτό το αποθετήριο';

  @override
  String get improvementScopeWorkspace => 'Ολόκληρος ο χώρος εργασίας';

  @override
  String get improvementStatusProposed => 'Προτάθηκε';

  @override
  String get improvementStatusAccepted => 'Αποδεκτό';

  @override
  String get improvementStatusRejected => 'Απορρίφθηκε';

  @override
  String get improvementStatusRolledBack => 'Επαναφέρθηκε';

  @override
  String get improvementStatusExpired => 'Έληξε';

  @override
  String get improvementOperationAdd => 'Προσθέτει';

  @override
  String get improvementOperationReplace => 'Αντικαθιστά';

  @override
  String get improvementOperationRemove => 'Αφαιρεί';

  @override
  String scheduleTriggerOnce(String time) {
    return 'Μία φορά, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'Κάθε $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'Με το χρονοδιάγραμμα $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'Όταν επιλέγει ο πράκτορας, με διάστημα 1 έως 60 λεπτών';

  @override
  String get scheduleTriggerPrChecks =>
      'Όταν ολοκληρωθούν οι έλεγχοι του pull request';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'Όταν ολοκληρωθούν οι έλεγχοι του $pr';
  }

  @override
  String get scheduleTriggerPrReview =>
      'Όταν το pull request λάβει έλεγχο ή απάντηση';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'Όταν το $pr λάβει έλεγχο ή απάντηση';
  }

  @override
  String get scheduleTriggerPrMerged => 'Όταν συγχωνευθεί το pull request';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'Όταν συγχωνευθεί το $pr';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'Όταν μια εργασία του περιβάλλοντος τελειώσει ή γίνει έτοιμη';

  @override
  String scheduleTriggerTicket(String id) {
    return 'Όταν ολοκληρωθεί το εισιτήριο $id';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'Όταν τελειώσει η εκτέλεση pipeline $id';
  }

  @override
  String get goalNextWaiting => 'Θα συνεχίσει όταν φτάσει αυτό που περιμένει.';

  @override
  String get goalNextVerifying =>
      'Όταν τελειώσουν οι έλεγχοι και η ανασκόπηση, θα ολοκληρωθεί ή θα συνεχίσει να δουλεύει.';

  @override
  String get goalNextLimit => 'Θα συνεχίσει όταν επαναφερθεί το όριο χρήσης.';

  @override
  String get goalNextPerson =>
      'Θα συνεχίσει αφού κάποιος απαντήσει στην ερώτησή του ή στο αίτημα έγκρισης.';

  @override
  String get goalNextByPerson =>
      'Θα μείνει σε παύση μέχρι να τον συνεχίσει κάποιος.';

  @override
  String get goalNextNeedsReview =>
      'Εγκρίνετέ τον ως ολοκληρωμένο ή συνεχίστε τον για να συνεχίσει να δουλεύει.';

  @override
  String get goalNextWorking =>
      'Θα συνεχίσει να δουλεύει, ένα τμήμα τη φορά, μέχρι να ολοκληρωθεί ή να φτάσει σε όριο.';

  @override
  String get goalContractAddCheck => 'Προσθήκη ελέγχου';

  @override
  String goalContractChecksFull(int max) {
    return 'Ένας στόχος έχει το πολύ $max ελέγχους.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count από $max έλεγχοι';
  }

  @override
  String get goalContractCheckTaskHint =>
      'Όνομα εργασίας περιβάλλοντος, για παράδειγμα test';

  @override
  String get goalContractCheckCommandHint => 'Εντολή, για παράδειγμα make test';

  @override
  String get goalContractCheckWhere => 'Πού εκτελείται';

  @override
  String get goalContractCheckInWorktree => 'Στο worktree';

  @override
  String get goalContractCheckInEnvironment => 'Εργασία περιβάλλοντος';

  @override
  String get goalContractSecondsSuffix => 'δευτ.';

  @override
  String goalContractTimeoutRange(int max) {
    return '1 έως $max δευτερόλεπτα';
  }

  @override
  String get goalContractRemoveCheck => 'Αφαίρεση ελέγχου';

  @override
  String get goalContractDoneMeans => 'Ολοκλήρωση σημαίνει';

  @override
  String get goalContractDoneMeansHelp =>
      'Κάθε κριτήριο είναι κάτι που ένας ανασκοπητής μπορεί να επιβεβαιώσει.';

  @override
  String get goalContractCriterionHint =>
      'Οι σημειώσεις έκδοσης καταγράφουν κάθε συγχωνευμένη αλλαγή';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'Το πολύ $max χαρακτήρες.';
  }

  @override
  String get goalContractRemoveCriterion => 'Αφαίρεση κριτηρίου';

  @override
  String get goalContractAddCriterion => 'Προσθήκη κριτηρίου';

  @override
  String goalContractCriteriaFull(int max) {
    return 'Ένας στόχος έχει το πολύ $max κριτήρια.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count από $max κριτήρια';
  }

  @override
  String get goalContractChecks => 'Έλεγχοι';

  @override
  String get goalContractChecksHelp =>
      'Ο διακομιστής τα εκτελεί όταν ο πράκτορας δηλώσει ότι τελείωσε. Ένας στόχος χωρίς έλεγχο βασίζεται μόνο στην ανασκόπηση.';

  @override
  String get goalContractBoundaries => 'Όρια';

  @override
  String get goalContractBoundariesHint => 'Μην αλλάξετε το δημόσιο API';

  @override
  String get goalContractStopWhen => 'Σταμάτα και ρώτα όταν';

  @override
  String get goalContractStopWhenHint =>
      'Μια μετεγκατάσταση θα διέγραφε δεδομένα';

  @override
  String get goalContractEditTitle => 'Επεξεργασία του τι σημαίνει ολοκλήρωση';

  @override
  String get goalCheckerLabel => 'Ελεγκτής';

  @override
  String get goalCheckerNone => 'Χωρίς ξεχωριστό ελεγκτή';

  @override
  String get goalCheckerNoneWeaker =>
      'Χωρίς ξεχωριστό ελεγκτή, ο πράκτορας ελέγχει τη δική του δουλειά, και αυτό εντοπίζει λιγότερα.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'Για παράδειγμα ο $agent: ένας ελεγκτής από άλλον πάροχο είναι λιγότερο πιθανό να έχει τα ίδια τυφλά σημεία.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'Ένας ελεγκτής από άλλον πάροχο από αυτόν του στόχου είναι λιγότερο πιθανό να έχει τα ίδια τυφλά σημεία.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'Δαπάνη $spent από $cap.';
  }

  @override
  String get raiseCapNewCap => 'Νέο όριο σε δολάρια';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Εισαγάγετε ποσό μεγαλύτερο από $cap.';
  }

  @override
  String get raiseCapConfirm => 'Αύξηση ορίου';

  @override
  String goalPursuedBy(String agent) {
    return 'Τον επιδιώκει ο $agent';
  }

  @override
  String get goalOpenConversation => 'Άνοιγμα της συνομιλίας';

  @override
  String goalStarted(String time) {
    return 'Ξεκίνησε $time';
  }

  @override
  String get goalStopTitle => 'Διακοπή αυτού του στόχου;';

  @override
  String get goalStopBody =>
      'Ο πράκτορας σταματά να δουλεύει πάνω του οριστικά. Η δουλειά που έχει γίνει μέχρι τώρα μένει στη συνομιλία.';

  @override
  String get goalRaiseBudgetTitle => 'Αύξηση του προϋπολογισμού και συνέχεια';

  @override
  String get goalRaiseBudgetAction => 'Αύξηση προϋπολογισμού';

  @override
  String get goalSectionNow => 'Τώρα';

  @override
  String get goalFactSegments => 'Τμήματα';

  @override
  String get goalFactMoney => 'Δαπάνη';

  @override
  String get goalFactDeadline => 'Προθεσμία';

  @override
  String get goalFactNoProgress => 'Χωρίς πρόοδο';

  @override
  String get goalNoDeadline => 'Καμία';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, απομένουν $left';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Τα τελευταία $count τμήματα δεν έφεραν πρόοδο',
      one: 'Το τελευταίο τμήμα δεν έφερε πρόοδο',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Στόχος';

  @override
  String get goalSectionContract => 'Τι σημαίνει ολοκλήρωση';

  @override
  String get goalContractPauseFirst =>
      'Βάλτε τον στόχο σε παύση για να αλλάξετε τι σημαίνει ολοκλήρωση ή ποιος τον ελέγχει.';

  @override
  String get goalContractEdit => 'Επεξεργασία';

  @override
  String get goalCheckerChange => 'Αλλαγή ελεγκτή';

  @override
  String get goalContractNone =>
      'Τίποτα δεν έχει γραφτεί ακόμα. Ο πράκτορας αποφασίζει πότε έχει τελειώσει.';

  @override
  String get goalCheckerSelf =>
      'Χωρίς ξεχωριστό ελεγκτή: ο πράκτορας επαληθεύει τη δική του δουλειά.';

  @override
  String goalCheckerIs(String agent) {
    return 'Ελέγχεται από τον $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'Στο worktree, έως $seconds δευτ.';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Εργασία περιβάλλοντος, έως $seconds δευτ.';
  }

  @override
  String get goalSectionVerification => 'Επαλήθευση';

  @override
  String get goalNotVerifiedYet =>
      'Δεν έχει επαληθευτεί ακόμα. Ο πράκτορας δεν έχει δηλώσει ότι τελείωσε.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Γύρος $round από $total, $time';
  }

  @override
  String get goalVerificationClaim => 'Τι ισχυρίζεται ο πράκτορας';

  @override
  String get goalCheckOutputTail => 'Έξοδος (τελευταίες γραμμές)';

  @override
  String goalCheckExitCode(int code) {
    return 'Επιτυχής · κωδικός εξόδου $code';
  }

  @override
  String get goalVerificationReview => 'Ανασκόπηση';

  @override
  String get goalVerificationNoVerdict => 'Δεν υπάρχει ανασκόπηση ακόμα.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Χρονοδιαγράμματα και αφυπνίσεις';

  @override
  String get goalNoSchedules => 'Κανένα χρονοδιάγραμμα ή αναμενόμενη αφύπνιση.';

  @override
  String get goalPendingWakes => 'Αναμενόμενες αφυπνίσεις';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'Αυτός ο στόχος δεν υπάρχει, ή βρίσκεται σε χώρο στον οποίο δεν έχετε πρόσβαση.';

  @override
  String get scheduleStatusActive => 'Ενεργό';

  @override
  String get scheduleStatusPaused => 'Σε παύση';

  @override
  String get scheduleStatusEnded => 'Έληξε';

  @override
  String get scheduleWhenBusySkip =>
      'Παραλείπει μια ενεργοποίηση όσο ο πράκτορας είναι απασχολημένος';

  @override
  String get scheduleWhenBusyQueue =>
      'Περιμένει μέχρι να είναι ελεύθερος ο πράκτορας';

  @override
  String get scheduleDeliverRun => 'Ξεκινά μια εκτέλεση';

  @override
  String get scheduleDeliverNotify => 'Μόνο ειδοποιεί';

  @override
  String get scheduleNew => 'Νέο χρονοδιάγραμμα';

  @override
  String get schedulesEmpty =>
      'Δεν υπάρχουν χρονοδιαγράμματα ή παρακολουθήσεις';

  @override
  String get schedulesEmptyHint =>
      'Οι πράκτορες τα ορίζουν με /loop και /schedule, ή μπορείτε να δημιουργήσετε ένα.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Υπεύθυνος: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs εκτελέσεις',
      one: '1 εκτέλεση',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips παραλείψεις',
      one: '1 παράλειψη',
      zero: 'καμία παράλειψη',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Λήγει $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'Κρατείται από $time: η συνομιλία διακόπηκε. Ένα μήνυμα εκεί, ή η συνέχιση των κρατημένων αφυπνίσεών της, την αφήνει να εκτελεστεί.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Επόμενα: $times';
  }

  @override
  String get schedulesTitle => 'Χρονοδιαγράμματα';

  @override
  String get schedulesSubtitle =>
      'Χρονοδιαγράμματα, βρόχοι και παρακολουθήσεις που ξυπνούν πράκτορες.';

  @override
  String get scheduleWhenLabel => 'Πότε ενεργοποιείται';

  @override
  String get scheduleWhenEvery => 'Επαναλαμβανόμενα, κάθε…';

  @override
  String get scheduleWhenCron => 'Με χρονοδιάγραμμα cron';

  @override
  String get scheduleWhenOnceIn => 'Μία φορά, μετά από…';

  @override
  String get scheduleWhenOnceAt => 'Μία φορά, στην επόμενη…';

  @override
  String get scheduleDurationLabel => 'Διάστημα';

  @override
  String get scheduleDurationHelp =>
      'Χρησιμοποιήστε s, m, h ή d, όπως 30m ή 1h30m. Οι επαναλήψεις απέχουν τουλάχιστον 60 δευτ.';

  @override
  String get scheduleDurationInvalid =>
      'Αυτό δεν είναι διάρκεια, όπως 30m ή 2h.';

  @override
  String get scheduleHour => 'Ώρα';

  @override
  String get scheduleMinute => 'Λεπτό';

  @override
  String get scheduleCronLabel => 'Cron (λεπτό ώρα ημέρα μήνας εβδομάδα)';

  @override
  String get scheduleCronInvalid =>
      'Αυτό δεν είναι πεντάπεδο cron που ενεργοποιείται.';

  @override
  String get scheduleTimeInvalid =>
      'Αυτή δεν είναι μελλοντική ώρα, όπως 09:00 ή 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return 'Από 1 έως $max ημέρες.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return 'Το $option δεν είναι επιλογή.';
  }

  @override
  String get scheduleLimits => 'Όρια';

  @override
  String get schedulePresetWeekdays => 'Καθημερινές στις 09:00';

  @override
  String get schedulePresetDaily => 'Κάθε μέρα στις 09:00';

  @override
  String get schedulePresetHourly => 'Κάθε ώρα, στην ώρα της';

  @override
  String get scheduleZoneLabel => 'Ζώνη ώρας';

  @override
  String get scheduleZoneHelp => 'Κενό σημαίνει η ζώνη του χώρου εργασίας.';

  @override
  String get scheduleZoneInvalid =>
      'Αυτό δεν είναι ζώνη ώρας, όπως Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'Νέο χρονοδιάγραμμα';

  @override
  String get scheduleSpaceLabel => 'Χώρος';

  @override
  String get scheduleSpaceHint => 'Επιλέξτε έναν χώρο';

  @override
  String get scheduleConversationLabel => 'Συνομιλία';

  @override
  String get scheduleConversationHint => 'Επιλέξτε μια συνομιλία';

  @override
  String get scheduleNoteLabel => 'Από τι ξεκινά κάθε εκτέλεση';

  @override
  String get scheduleNoteHint =>
      'Συνοψίστε τι άλλαξε κατά τη διάρκεια της νύχτας και επισημάνετε ό,τι έχει μπλοκαριστεί.';

  @override
  String get scheduleExpiresInDays => 'Λήγει μετά από (ημέρες)';

  @override
  String get scheduleExpiresInDaysHelp => 'Κενό: 30 ημέρες, το πολύ 365.';

  @override
  String get scheduleMaxRuns => 'Όριο εκτελέσεων';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Κενό: χωρίς όριο, το πολύ $max.';
  }

  @override
  String get scheduleCostCap => 'Όριο κόστους (δολάρια)';

  @override
  String get scheduleCostCapHelp => 'Κενό: η προεπιλογή του χώρου εργασίας.';

  @override
  String get scheduleWhenBusyLabel => 'Αν ο πράκτορας είναι απασχολημένος';

  @override
  String get scheduleWhenBusyDefault => 'Η προεπιλογή για αυτό το είδος';

  @override
  String get scheduleDeliverLabel => 'Κάθε ενεργοποίηση';

  @override
  String get scheduleCreate => 'Δημιουργία χρονοδιαγράμματος';

  @override
  String get scheduleExtendTitle => 'Επέκταση αυτού του χρονοδιαγράμματος';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'Λήγει $current. Μπορεί να διαρκέσει το πολύ έως $latest.';
  }

  @override
  String get scheduleExtendDays => 'Προσθήκη ημερών';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'Μπορεί να λήξει $latest το αργότερο.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1 έως $max εκτελέσεις.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'Τουλάχιστον 1 δολάριο και το πολύ $max.';
  }

  @override
  String get scheduleExtend => 'Επέκταση';

  @override
  String get scheduleRemoveTitle => 'Αφαίρεση αυτού του χρονοδιαγράμματος;';

  @override
  String get scheduleDeleteTitle => 'Διαγραφή αυτού του χρονοδιαγράμματος;';

  @override
  String get scheduleRemoveBody =>
      'Εξαφανίζεται από τη λίστα. Οι εκτελέσεις του μένουν στη συνομιλία.';

  @override
  String get scheduleDeleteBody =>
      'Σταματά να ενεργοποιείται οριστικά. Οι εκτελέσεις του μένουν στη συνομιλία.';

  @override
  String get scheduleRemove => 'Αφαίρεση';

  @override
  String get scheduleDelete => 'Διαγραφή';

  @override
  String get scheduleOwnerOnly =>
      'Μόνο ο υπεύθυνος μπορεί να το συνεχίσει ή να το επεκτείνει.';

  @override
  String get schedulesBackToList => 'Όλα τα χρονοδιαγράμματα';

  @override
  String get scheduleNoteByAgent => 'Σημείωση, γραμμένη από τον πράκτορα';

  @override
  String get scheduleNoteByPerson => 'Σημείωση, γραμμένη από άτομο';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Σημείωση, τελευταία επεξεργασία από $name';
  }

  @override
  String get scheduleNoNote => 'Χωρίς σημείωση.';

  @override
  String get schedulePause => 'Παύση';

  @override
  String get scheduleResume => 'Συνέχεια';

  @override
  String get scheduleOpenChainRoot =>
      'Άνοιγμα του πρώτου χρονοδιαγράμματος αυτής της αλυσίδας';

  @override
  String get scheduleSectionFacts => 'Λεπτομέρειες';

  @override
  String get scheduleFactConversation => 'Σε';

  @override
  String get scheduleConversationUnknown =>
      'Μια συνομιλία που ίσως δεν βλέπετε';

  @override
  String get scheduleFactOwner => 'Υπεύθυνος';

  @override
  String get scheduleNoOwner => 'Κανείς';

  @override
  String get scheduleFactNextFires => 'Επόμενες ενεργοποιήσεις';

  @override
  String get scheduleFactNext => 'Επόμενη ενεργοποίηση';

  @override
  String get scheduleFactHeld => 'Κρατείται';

  @override
  String get scheduleFactLast => 'Τελευταία ενεργοποίηση';

  @override
  String get scheduleFactRuns => 'Εκτελέσεις';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εκτελέσεις, χωρίς όριο',
      one: '1 εκτέλεση, χωρίς όριο',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count από $max εκτελέσεις';
  }

  @override
  String get scheduleFactSkips => 'Παραλείψεις';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ενεργοποιήσεις παραλείφθηκαν',
      one: '1 ενεργοποίηση παραλείφθηκε',
      zero: 'Καμία',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Δαπάνη';

  @override
  String get scheduleFactEnds => 'Λήγει';

  @override
  String get scheduleFactWhenBusy => 'Αν ο πράκτορας είναι απασχολημένος';

  @override
  String get scheduleFactDeliver => 'Κάθε ενεργοποίηση';

  @override
  String get scheduleFactChain => 'Αλυσίδα';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: 'Απομένουν $runs εκτελέσεις',
      one: 'Απομένει 1 εκτέλεση',
    );
    return '$_temp0 στην αλυσίδα, που λήγει $time';
  }

  @override
  String get scheduleFactCreated => 'Δημιουργήθηκε';

  @override
  String get scheduleSectionHistory => 'Πρόσφατες αφυπνίσεις και εκτελέσεις';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'Αναμονή για έναρξη';

  @override
  String get scheduleRunRunning => 'Σε εκτέλεση';

  @override
  String get scheduleRunCompleted => 'Ολοκληρώθηκε';

  @override
  String get scheduleRunFailed => 'Απέτυχε';

  @override
  String get scheduleNotFound =>
      'Αυτό το χρονοδιάγραμμα δεν υπάρχει, ή βρίσκεται σε χώρο στον οποίο δεν έχετε πρόσβαση.';

  @override
  String get improvementCampaignTitle => 'Εκτέλεση αξιολόγησης';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Κάθε εργασία εκτελείται $repetitions φορές',
      one: 'Κάθε εργασία εκτελείται μία φορά',
    );
    return '$_temp0 με την τρέχουσα δεξιότητα και με την αλλαγή. Δαπανά το πολύ $budget, χρεώνεται σε αυτόν τον χώρο εργασίας.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'Η αξιολόγηση εκτελεί το σύνολο εργασιών με την τρέχουσα δεξιότητα και με την αλλαγή, έως τον προϋπολογισμό που ορίζετε.';

  @override
  String get improvementCampaignUnavailable =>
      'Οι αξιολογήσεις δεν μπορούν να εκτελεστούν αυτή τη στιγμή σε αυτόν τον διακομιστή.';

  @override
  String get improvementCampaignCorpus => 'Σύνολο δεδομένων';

  @override
  String get improvementCampaignProvider => 'Πάροχος';

  @override
  String get improvementCampaignModel => 'Μοντέλο';

  @override
  String get improvementCampaignRepetitions => 'Εκτελέσεις ανά εργασία';

  @override
  String get improvementCampaignBudget => 'Προϋπολογισμός (δολάρια)';

  @override
  String improvementCampaignRange(int max) {
    return '1 έως $max.';
  }

  @override
  String get improvementCampaignStart => 'Έναρξη αξιολόγησης';

  @override
  String get improvementRollbackTitle => 'Επαναφορά αυτής της αλλαγής;';

  @override
  String get improvementRollbackBody =>
      'Επανέρχεται το κείμενο που αντικατέστησε, εφόσον δεν το έχει αλλάξει κανείς από τότε.';

  @override
  String get improvementRollback => 'Επαναφορά';

  @override
  String get improvementRolledBackDone => 'Επαναφέρθηκε.';

  @override
  String get improvementNeedsAdmin =>
      'Μόνο ένας διαχειριστής του χώρου εργασίας μπορεί να αποφασίσει για αυτήν την πρόταση: αλλάζει μια δεξιότητα ή μια πολιτική για ολόκληρο τον χώρο εργασίας.';

  @override
  String get improvementAdminDecides =>
      'Ως διαχειριστής, αποφασίζετε για αυτήν την πρόταση: αλλάζει μια δεξιότητα ή μια πολιτική για ολόκληρο τον χώρο εργασίας.';

  @override
  String get improvementNeedsCampaign =>
      'Εκτελέστε μια επιτυχημένη αξιολόγηση πριν από την αποδοχή αυτής της αλλαγής δεξιότητας.';

  @override
  String get improvementsBackToList => 'Όλες οι βελτιώσεις';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'Αποδοχή';

  @override
  String get improvementAcceptedDone => 'Έγινε αποδεκτό.';

  @override
  String get improvementReject => 'Απόρριψη';

  @override
  String get improvementRejectedDone => 'Απορρίφθηκε.';

  @override
  String get improvementRunEvaluation => 'Εκτέλεση αξιολόγησης';

  @override
  String get improvementSectionChange => 'Τι αλλάζει';

  @override
  String get improvementTarget => 'Στόχος';

  @override
  String improvementScopeLine(String scope) {
    return 'Ισχύει για: $scope';
  }

  @override
  String get improvementNewText => 'Νέο κείμενο';

  @override
  String get improvementRemovedText => 'Αφαιρεμένο κείμενο';

  @override
  String get improvementExpected => 'Αναμενόμενο αποτέλεσμα';

  @override
  String get improvementSectionEvidence => 'Τεκμήρια και απόφαση';

  @override
  String get improvementNoEvidence => 'Δεν έχει επισυναφθεί τεκμήριο.';

  @override
  String get improvementEvidenceRuns => 'Εκτελέσεις';

  @override
  String get improvementEvidenceMessages => 'Μηνύματα';

  @override
  String improvementOpenMessage(int index) {
    return 'Μήνυμα $index';
  }

  @override
  String get improvementEvidenceChecks => 'Αποτελέσματα ελέγχων';

  @override
  String get improvementEvaluation => 'Αξιολόγηση';

  @override
  String get improvementCampaignNone => 'Δεν έχει αξιολογηθεί ακόμα.';

  @override
  String get improvementCampaignRunning => 'Η αξιολόγηση εκτελείται.';

  @override
  String get improvementCampaignPassed =>
      'Η αξιολόγηση πέρασε: εκτελέστηκε πλήρως και η αλλαγή έλυσε τουλάχιστον όσες εκτελέσεις έλυσε η τρέχουσα δεξιότητα, κάτι που δεν αποδεικνύει ότι είναι καλύτερη. Μπορεί να γίνει αποδεκτή.';

  @override
  String get improvementCampaignFailed =>
      'Η αξιολόγηση δεν πέρασε, ή η δεξιότητα άλλαξε αφού μετρήθηκε. Εκτελέστε την ξανά ή απορρίψτε την αλλαγή.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status από τον $name, $time';
  }

  @override
  String get improvementSomeone => 'κάποιος';

  @override
  String improvementExpires(String time) {
    return 'Λήγει $time, εκτός αν αποφασίσει κάποιος.';
  }

  @override
  String get improvementOpenApplied => 'Άνοιγμα του τι άλλαξε';

  @override
  String get improvementsTitle => 'Βελτιώσεις';

  @override
  String get improvementsSubtitle =>
      'Αλλαγές που πρότειναν οι πράκτορες στη μνήμη, στις σημειώσεις, στις πολιτικές και στις δεξιότητές τους.';

  @override
  String get improvementsEmpty => 'Δεν υπάρχουν προτάσεις';

  @override
  String get improvementsEmptyHint =>
      'Οι πράκτορες προτείνουν βελτιώσεις μετά την ανασκόπηση της δουλειάς τους, για παράδειγμα με /refine.';

  @override
  String get improvementRowNeedsAdmin => 'Αποφασίζει ένας διαχειριστής';

  @override
  String get improvementNotFound =>
      'Αυτή η πρόταση δεν υπάρχει, ή βρίσκεται σε χώρο στον οποίο δεν έχετε πρόσβαση.';

  @override
  String get dispatchSettingsTitle => 'Χρονοδιαγράμματα';

  @override
  String get dispatchLimitsLabel => 'Όρια χρονοδιαγραμμάτων';

  @override
  String get dispatchLimitsSubtitle =>
      'Όρια στο πλήθος χρονοδιαγραμμάτων και παρακολουθήσεων που μπορούν να έχουν οι πράκτορες, και οι προεπιλογές τους.';

  @override
  String dispatchLimitRange(int max) {
    return '1 έως $max';
  }

  @override
  String get dispatchLimitPerConversation => 'Ανά συνομιλία';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Ενεργά ή σε παύση χρονοδιαγράμματα που μπορεί να έχει μία συνομιλία.';

  @override
  String get dispatchLimitPerWorkspace => 'Στον χώρο εργασίας';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Ενεργά ή σε παύση χρονοδιαγράμματα σε ολόκληρο τον χώρο εργασίας.';

  @override
  String get dispatchLimitCostCap => 'Προεπιλεγμένο όριο κόστους (δολάρια)';

  @override
  String get dispatchLimitCostCapHelp =>
      'Όσα μπορεί να δαπανήσει συνολικά ένα χρονοδιάγραμμα, όταν δεν ορίζει δικό του όριο.';

  @override
  String get dispatchLimitZone => 'Ζώνη ώρας';

  @override
  String get dispatchLimitZoneHelp =>
      'Η ζώνη στην οποία διαβάζεται ένα χρονοδιάγραμμα cron όταν δεν ορίζει καμία, και η ζώνη της ημερήσιας σύνοψης.';

  @override
  String get dispatchUnattendedLabel => 'Όταν δεν απαντά κανείς';

  @override
  String get dispatchUnattendedSubtitle =>
      'Πόση ώρα περιμένει μια εκτέλεση που ξεκίνησε ο διακομιστής για ένα άτομο, και πότε στέλνεται η ημερήσια σύνοψη των εκκρεμοτήτων.';

  @override
  String get dispatchUnattendedExpiry => 'Τα αιτήματα περιμένουν (ώρες)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'Μετά από αυτό, μια έγκριση θεωρείται απορριπτική και μια ερώτηση αναπάντητη. Οι στόχοι που ορίζονται να απαντούν μόνοι τους στις ερωτήσεις τους το κάνουν μετά από 10 λεπτά.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min έως $max ώρες';
  }

  @override
  String get dispatchDigestHour => 'Ημερήσια σύνοψη στις (ώρα)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'Σε $zone, η ζώνη ώρας παραπάνω.';
  }

  @override
  String get dispatchDigestHourRange => '0 έως 23';

  @override
  String get goalRecordCrumb => 'Στόχος';

  @override
  String get goalNodeNeedsObjective => 'Γράψτε τον αντικειμενικό σκοπό.';

  @override
  String get goalNodeContractInvalid =>
      'Το συμβόλαιο έχει ένα πεδίο πάνω από το όριό του· δεν αποθηκεύεται μέχρι να διορθωθεί.';

  @override
  String get goalNodeBudget => 'Προϋπολογισμός (δολάρια)';

  @override
  String get goalNodeBudgetHelp =>
      'Το πολύ που μπορεί να δαπανήσει ο στόχος. Όταν εξαντληθεί, ο στόχος περιμένει για άτομο.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Υποχρεωτικό: περισσότερο από 0, έως $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Όριο τμημάτων';

  @override
  String get goalNodeMaxRunsHelp =>
      'Προαιρετικό. Τα περισσότερα τμήματα (εκτελέσεις πράκτορα) που μπορεί να πάρει ο στόχος.';

  @override
  String get goalNodeDeadline => 'Προθεσμία (ώρες)';

  @override
  String get goalNodeDeadlineHelp =>
      'Προαιρετικό. Ώρες από τότε που το βήμα ξεκινά τον στόχο.';

  @override
  String goalNodeRange(int max) {
    return '1 έως $max, ή κενό.';
  }

  @override
  String get goalNodeContract => 'Συμβόλαιο';

  @override
  String get goalNodeContractHelp =>
      'Τι σημαίνει ολοκλήρωση: κριτήρια που ελέγχει ο ανασκοπητής, και εντολές που πρέπει να περνούν.';

  @override
  String get nodeConfigObjective => 'Αντικειμενικός σκοπός';

  @override
  String pipelineRunGoalStep(String step) {
    return 'Το βήμα $step επιδιώκει έναν στόχο';
  }

  @override
  String get pipelineRunOpenGoal => 'Άνοιγμα στόχου';

  @override
  String get pipelineRunHeldBudget =>
      'Αυτή η εκτέλεση κρατείται: έφτασε το όριο κόστους της.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'Αυτή η εκτέλεση είναι σε αναμονή ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return 'Δαπάνη $spent από $cap. Αυξήστε το όριο και η εκτέλεση συνεχίζεται.';
  }

  @override
  String get pipelineRunRaiseCap => 'Αύξηση ορίου';

  @override
  String get pipelineRunRaiseCapTitle =>
      'Αύξηση του ορίου κόστους της εκτέλεσης';

  @override
  String get pipelineRunCapRaised =>
      'Το όριο αυξήθηκε. Η εκτέλεση συνεχίζεται σύντομα.';

  @override
  String get goalLaunchChecks => 'Έλεγχοι';

  @override
  String get goalLaunchChecksHelp =>
      'Εντολές που πρέπει να περάσουν πριν μπορέσει να ολοκληρωθεί ο στόχος. Προαιρετικό.';

  @override
  String get goalLaunchFresh => 'Κάθε τμήμα ξεκινά από την αρχή';

  @override
  String get goalLaunchFreshHelp =>
      'Κάθε εκτέλεση ξεκινά χωρίς το ιστορικό της συνομιλίας, μόνο από τον στόχο και τις σημειώσεις του.';

  @override
  String get goalLaunchAssume =>
      'Να απαντά μόνος του στις ερωτήσεις του όταν δεν απαντά κανείς';

  @override
  String get goalLaunchAssumeHelp =>
      'Μετά από 10 λεπτά χωρίς απάντηση, ο πράκτορας δηλώνει την υπόθεσή του και συνεχίζει, αν το επιτρέπουν οι συνθήκες διακοπής.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Συνεχίστηκε στις $time μετά το όριο χρήσης του $provider.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Ακυρώθηκε στις $time. Δεν συνεχίστηκε μετά το όριο χρήσης του $provider.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Έληξε στις $time χωρίς να συνεχιστεί μετά το όριο χρήσης του $provider.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Δεν συνεχίστηκε μετά το όριο χρήσης του $provider ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'Η εντολή /$command απορρίφθηκε.';
  }

  @override
  String get improvementRefusalQueued =>
      'Μια ανασκόπηση αυτής της συνομιλίας περιμένει ήδη να εκτελεστεί.';

  @override
  String get workRefusalWakeQueueFull =>
      'Ήδη περιμένουν πολλές αφυπνίσεις εδώ. Δοκιμάστε ξανά όταν εκτελεστούν μερικές.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person αύξησε το όριο της εκτέλεσης από $oldCap σε $newCap.';
  }

  @override
  String get workFeedPersonUnknown => 'Ένα άτομο';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'Μια αποδεκτή αλλαγή στη δεξιότητα $skill δεν μπόρεσε να ολοκληρωθεί, επειδή η δεξιότητα άλλαξε στο μεταξύ. Η πρόταση επαναφέρθηκε.';
  }

  @override
  String get workFeedOpenImprovement => 'Άνοιγμα βελτίωσης';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count μηνύματα κρατήθηκαν στο όριο χρήσης',
      one: '1 μήνυμα κρατήθηκε στο όριο χρήσης',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'Αυτά αποστέλλονται όταν το πρόσωπο για το οποίο εργάζεται η εκτέλεση πατήσει Συνέχεια. Αν δεν γίνει συνέχεια μέσα σε 7 ημέρες από την επαναφορά του ορίου, παραμένουν κρατημένα για αυτό το πρόσωπο.';

  @override
  String get wakeKindRuleFolded =>
      'Την αντικατέστησε ένα μεταγενέστερο γεγονός της ίδιας παρακολούθησης.';

  @override
  String goalCardWaitingNext(String time) {
    return 'Αναμονή για όσα όρισε · ελέγχει ξανά έως $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Εισαγάγετε το πολύ $max.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'Το όριο είναι τώρα $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'Προγραμματισμένη';

  @override
  String get scheduleWakeReasonWatch => 'Παρακολούθηση';

  @override
  String get scheduleWakeReasonLimitReset => 'Μετά από όριο χρήσης';

  @override
  String get scheduleWakeStatePending => 'Σε αναμονή';

  @override
  String get scheduleWakeStateHeld => 'Κρατημένη';

  @override
  String get scheduleWakeStateClaimed => 'Εκκινεί';

  @override
  String get scheduleWakeStateDelivered => 'Παραδόθηκε';

  @override
  String get scheduleWakeStateSkipped => 'Παραλείφθηκε';

  @override
  String get scheduleWakeStateExpired => 'Έληξε';

  @override
  String get scheduleWakeStateCancelled => 'Ακυρώθηκε';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'κωδικός εξόδου $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count γεγονότα',
      one: '1 γεγονός',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'Καμία αφύπνιση ακόμα.';

  @override
  String get scheduleWakesOlder => 'Εμφάνιση παλαιότερων';

  @override
  String get improvementCandidateStaged =>
      'Η προτεινόμενη δεξιότητα αποθηκεύεται ως ξεχωριστή αναθεώρηση. Η αξιολόγησή της αφήνει αμετάβλητη τη ζωντανή δεξιότητα· η δεξιότητα αλλάζει μόνο όταν γίνει αποδεκτή η πρόταση.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'Συνεχίζει όταν φτάσει αυτό που περιμένει, ή ελέγχει ξανά στις $time αν δεν έχει φτάσει τίποτα.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'Τα μηνύματα που κρατά μια παύση λόγω ορίου χρήσης δεν μπορούν να σταλούν με το χέρι όσο περιμένει.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'Τα μηνύματα που κρατά μια παύση λόγω ορίου χρήσης δεν μπορούν να σταλούν με το χέρι όσο περιμένει. Το όριο επαναφέρεται στις $time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'Το όριο επαναφέρεται στις $time. Αυτά αποστέλλονται όταν το πρόσωπο για το οποίο εργάζεται η εκτέλεση πατήσει Συνέχεια.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'Από $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'Από άλλον';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Μόνο το άτομο που έγραψε ένα κρατημένο μήνυμα μπορεί να το στείλει.';

  @override
  String get steeringRefusalNotYours =>
      'Αυτά τα κρατημένα μηνύματα ανήκουν σε άλλους. Μόνο το άτομο που έγραψε ένα μήνυμα μπορεί να το στείλει.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'Σε $pairedRuns ζευγαρωμένες εκτελέσεις',
      one: 'Σε 1 ζευγαρωμένη εκτέλεση',
    );
    return '$_temp0, η αλλαγή έλυσε $candidateSolved και η τρέχουσα δεξιότητα έλυσε $baselineSolved.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εργασίες απέδωσαν χειρότερα με την αλλαγή.',
      one: '1 εργασία απέδωσε χειρότερα με την αλλαγή.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εργασίες κόστισαν περισσότερο με την αλλαγή.',
      one: '1 εργασία κόστισε περισσότερο με την αλλαγή.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εκτελέσεις έπεσαν σε σφάλμα του harness.',
      one: '1 εκτέλεση έπεσε σε σφάλμα του harness.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'Η αξιολόγηση δεν εκτελέστηκε πλήρως.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Λήγει $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          '$person έβαλε σε παύση το χρονοδιάγραμμα για τον πράκτορα αυτής της συνομιλίας.',
      'other': '$person έβαλε σε παύση το χρονοδιάγραμμα για τον $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Μόνο το πρόσωπο που ξεκίνησε την εκτέλεση pipeline μπορεί να εγκρίνει την ολοκλήρωση αυτού του στόχου.';

  @override
  String get goalCardObjective => 'Ο αντικειμενικός σκοπός';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent από $cap, υπολογίζοντας κάθε χρονοδιάγραμμα της αλυσίδας του';
  }

  @override
  String get ccLoading => 'Φόρτωση';

  @override
  String get ccProgress => 'Πρόοδος';

  @override
  String get ccBreadcrumb => 'Διαδρομή πλοήγησης';

  @override
  String get ccDialog => 'Παράθυρο διαλόγου';

  @override
  String get ccResize => 'Αλλαγή μεγέθους';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (μη επαληθευμένο)';
  }

  @override
  String prRowSelect(String title) {
    return 'Επιλογή $title';
  }

  @override
  String get prTableSelectAll => 'Επιλογή όλων των pull requests';

  @override
  String get generalSectionWakes => 'Αφυπνίσεις';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αφυπνίσεις',
      one: '1 αφύπνιση',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σε αναμονή',
      one: '1 σε αναμονή',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'Αφύπνιση από $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ευρήματα',
      one: '1 εύρημα',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σφάλματα',
      one: '1 σφάλμα',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count ανοιχτά';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status από $actor';
  }

  @override
  String get documents => 'Έγγραφα';

  @override
  String get documentsRecent => 'Πρόσφατα';

  @override
  String get documentsMine => 'Τα έγγραφά μου';

  @override
  String get documentsSharedWithMe => 'Κοινόχρηστα μαζί μου';

  @override
  String get documentsRecentlyDeleted => 'Διαγράφηκαν πρόσφατα';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'Νέο έγγραφο';

  @override
  String get documentsNewCanvas => 'Νέος καμβάς';

  @override
  String get documentsSearchHint => 'Search documents…';

  @override
  String get documentsEmptyTitle => 'No documents yet';

  @override
  String get documentsEmptySubtitle =>
      'Create a text document or canvas board, or ask an agent to draft one for you.';

  @override
  String get documentsEmptyTrash => 'No recently deleted documents';

  @override
  String get documentsPinned => 'Καρφιτσωμένα';

  @override
  String get documentsAddPage => 'Add page';

  @override
  String get documentsUntitled => 'New document';

  @override
  String get documentsUntitledCanvas => 'New canvas';

  @override
  String get documentsSharedBadge => 'Shared';

  @override
  String get documentsWorkspaceSharedBadge => 'Workspace';

  @override
  String documentsChildCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String get documentMoveTo => 'Move to';

  @override
  String get documentRemoveParent => 'Remove from parent document';

  @override
  String get documentAddSubpage => 'Add document page';

  @override
  String get documentRename => 'Rename…';

  @override
  String get documentDuplicate => 'Duplicate';

  @override
  String get documentShare => 'Κοινοποίηση';

  @override
  String get documentShareMenu => 'Κοινοποίηση…';

  @override
  String get documentCopyLink => 'Copy link';

  @override
  String get documentCopyMarkdown => 'Copy source';

  @override
  String get documentPinToDocuments => 'Pin to Documents';

  @override
  String get documentUnpinFromDocuments => 'Unpin from Documents';

  @override
  String get documentFavorite => 'Favorite';

  @override
  String get documentUnfavorite => 'Remove favorite';

  @override
  String get documentShowHistory => 'Show document history';

  @override
  String get documentShowAuthorNames => 'Show author names';

  @override
  String get documentDownload => 'Download';

  @override
  String get documentDownloadMarkdown => 'Download Markdown (.md)';

  @override
  String get documentDownloadCanvas => 'Download JSON Canvas (.canvas)';

  @override
  String get documentDownloadPng => 'Export PNG (.png)';

  @override
  String get documentDownloadSvg => 'Export SVG (.svg)';

  @override
  String get documentDownloadPdf => 'Export PDF (.pdf)';

  @override
  String get documentDelete => 'Διαγραφή';

  @override
  String get documentRestore => 'Επαναφορά';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'Επεξεργασία';

  @override
  String get documentEditorSplit => 'Διαίρεση';

  @override
  String get documentEditorPreview => 'Προεπισκόπηση';

  @override
  String get documentSaving => 'Αποθήκευση…';

  @override
  String get documentSaved => 'Αποθηκεύτηκε';

  @override
  String get documentUnsaved => 'Unsaved';

  @override
  String get documentReadOnly => 'Read-only';

  @override
  String get documentStartWriting => 'Start writing…';

  @override
  String get documentInsertImage => 'Insert image';

  @override
  String get documentZoomToFit => 'Zoom to fit';

  @override
  String get documentImportImage => 'Import image';

  @override
  String get documentCanvasToolSelect => 'Επιλογή';

  @override
  String get documentCanvasToolHand => 'Χέρι';

  @override
  String get documentCanvasToolDraw => 'Σχέδιο';

  @override
  String get documentCanvasToolEraser => 'Γόμα';

  @override
  String get documentCanvasToolArrow => 'Βέλος';

  @override
  String get documentCanvasToolText => 'Κείμενο';

  @override
  String get documentCanvasToolRectangle => 'Ορθογώνιο';

  @override
  String get documentCanvasToolEllipse => 'Έλλειψη';

  @override
  String get documentCanvasToolDiamond => 'Ρόμβος';

  @override
  String get documentCanvasToolLine => 'Γραμμή';

  @override
  String get documentCanvasToolLaser => 'Δείκτης λέιζερ';

  @override
  String get documentCanvasToolFill => 'Γέμισμα';

  @override
  String get documentCanvasToolEmbed => 'Ενσωμάτωση';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return 'Το $name είναι πολύ μεγάλο. Ο καμβάς δέχεται αρχεία έως $megabytes MB.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Μεταφόρτωση $count αρχείων',
      one: 'Μεταφόρτωση $count αρχείου',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Μεταφορτώθηκαν $count αρχεία',
      one: 'Μεταφορτώθηκε $count αρχείο',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent από $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'Σε αναμονή';

  @override
  String get documentCanvasUploadPaused => 'Σε παύση';

  @override
  String get documentCanvasUploadPause => 'Παύση μεταφόρτωσης';

  @override
  String get documentCanvasUploadResume => 'Συνέχιση μεταφόρτωσης';

  @override
  String get documentCanvasUploadCancel => 'Ακύρωση μεταφόρτωσης';

  @override
  String get documentCanvasToolLock =>
      'Διατήρηση ενεργού εργαλείου μετά το σχέδιο';

  @override
  String get documentCanvasMoreTools => 'Περισσότερα εργαλεία';

  @override
  String get documentCanvasMoreActions => 'Περισσότερες ενέργειες';

  @override
  String get documentCanvasStyle => 'Στυλ';

  @override
  String get documentCanvasOrder => 'Σειρά';

  @override
  String get documentCanvasBringToFront => 'Μεταφορά μπροστά';

  @override
  String get documentCanvasBringForward => 'Μεταφορά μία θέση μπροστά';

  @override
  String get documentCanvasSendBackward => 'Μεταφορά μία θέση πίσω';

  @override
  String get documentCanvasSendToBack => 'Μεταφορά πίσω';

  @override
  String get documentCanvasAlign => 'Στοίχιση';

  @override
  String get documentCanvasAlignLeft => 'Στοίχιση αριστερά';

  @override
  String get documentCanvasAlignCenterHorizontal => 'Οριζόντιο κέντρο';

  @override
  String get documentCanvasAlignRight => 'Στοίχιση δεξιά';

  @override
  String get documentCanvasAlignTop => 'Στοίχιση επάνω';

  @override
  String get documentCanvasAlignCenterVertical => 'Κατακόρυφο κέντρο';

  @override
  String get documentCanvasAlignBottom => 'Στοίχιση κάτω';

  @override
  String get documentCanvasDistributeHorizontal => 'Οριζόντια κατανομή';

  @override
  String get documentCanvasDistributeVertical => 'Κατακόρυφη κατανομή';

  @override
  String get documentCanvasGroup => 'Ομαδοποίηση';

  @override
  String get documentCanvasUngroup => 'Κατάργηση ομαδοποίησης';

  @override
  String get documentCanvasLink => 'Σύνδεσμος';

  @override
  String get documentCanvasLock => 'Κλείδωμα';

  @override
  String get documentCanvasUnlock => 'Ξεκλείδωμα';

  @override
  String get documentCanvasStrokeColor => 'Χρώμα γραμμής';

  @override
  String get documentCanvasBackgroundColor => 'Χρώμα φόντου';

  @override
  String get documentCanvasColorTransparent => 'Διαφανές';

  @override
  String get documentCanvasOpacity => 'Αδιαφάνεια';

  @override
  String get documentCanvasSolid => 'Συμπαγής';

  @override
  String get documentCanvasStrokeWidth => 'Πάχος γραμμής';

  @override
  String get documentCanvasWidthThin => 'Λεπτή';

  @override
  String get documentCanvasWidthMedium => 'Μεσαία';

  @override
  String get documentCanvasWidthBold => 'Παχιά';

  @override
  String get documentCanvasWidthExtraBold => 'Πολύ παχιά';

  @override
  String get documentCanvasStrokeStyle => 'Στυλ γραμμής';

  @override
  String get documentCanvasStrokeDashed => 'Διακεκομμένη';

  @override
  String get documentCanvasStrokeDotted => 'Εστιγμένη';

  @override
  String get documentCanvasEdges => 'Γωνίες';

  @override
  String get documentCanvasSharp => 'Αιχμηρές';

  @override
  String get documentCanvasRound => 'Στρογγυλές';

  @override
  String get documentCanvasArrowType => 'Τύπος βέλους';

  @override
  String get documentCanvasArrowSharpElbow => 'Αιχμηρός αγκώνας';

  @override
  String get documentCanvasArrowheadStart => 'Αρχική άκρη βέλους';

  @override
  String get documentCanvasArrowheadEnd => 'Τελική άκρη βέλους';

  @override
  String get documentCanvasArrowheadNone => 'Καμία';

  @override
  String get documentCanvasArrowheadBar => 'Ράβδος';

  @override
  String get documentCanvasArrowheadDot => 'Κουκκίδα';

  @override
  String get documentCanvasArrowheadTriangle => 'Τρίγωνο';

  @override
  String get documentCanvasFont => 'Γραμματοσειρά';

  @override
  String get documentCanvasFontNormal => 'Κανονική';

  @override
  String get documentCanvasFontCode => 'Κώδικας';

  @override
  String get documentCanvasFontSize => 'Μέγεθος γραμματοσειράς';

  @override
  String get documentCanvasSizeSmall => 'Μικρό';

  @override
  String get documentCanvasSizeMedium => 'Μεσαίο';

  @override
  String get documentCanvasSizeLarge => 'Μεγάλο';

  @override
  String get documentCanvasSizeExtraLarge => 'Πολύ μεγάλο';

  @override
  String get documentCanvasTextAlign => 'Στοίχιση κειμένου';

  @override
  String get documentCanvasTextAlignCenter => 'Στοίχιση στο κέντρο';

  @override
  String get documentCanvasTextAlignMiddle => 'Στοίχιση στη μέση';

  @override
  String get documentCanvasLinkEdit => 'Επεξεργασία συνδέσμου';

  @override
  String get documentCanvasFindHint => 'Αναζήτηση στον καμβά';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current από $total';
  }

  @override
  String get documentCanvasFindNoResults => 'Δεν υπάρχουν αποτελέσματα';

  @override
  String get documentCanvasFindPrevious => 'Προηγούμενο αποτέλεσμα';

  @override
  String get documentCanvasFindNext => 'Επόμενο αποτέλεσμα';

  @override
  String get documentCanvasMinimap => 'Minimap';

  @override
  String get documentCanvasMinimapShow => 'Εμφάνιση minimap';

  @override
  String get documentCanvasMinimapHide => 'Απόκρυψη minimap';

  @override
  String get documentCanvasExitZenMode => 'Έξοδος από τη λειτουργία zen';

  @override
  String get documentCopied => 'Copied to clipboard';

  @override
  String get documentFormatBold => 'Bold';

  @override
  String get documentFormatItalic => 'Italic';

  @override
  String get documentFormatCode => 'Inline code';

  @override
  String get documentFormatHeading => 'Heading';

  @override
  String get documentFormatBulletList => 'Bullet list';

  @override
  String get documentFormatNumberedList => 'Numbered list';

  @override
  String get documentFormatChecklist => 'Checklist';

  @override
  String get documentFormatQuote => 'Blockquote';

  @override
  String get documentFormatCodeBlock => 'Code block';

  @override
  String get documentFormatTable => 'Table';

  @override
  String get documentFormatLink => 'Link';

  @override
  String get documentFormatDivider => 'Divider';

  @override
  String get documentIconsTab => 'Icons';

  @override
  String get documentEmojisTab => 'Emojis';

  @override
  String get documentSearchIcons => 'Search icons…';

  @override
  String get documentRemoveIcon => 'Reset icon';

  @override
  String documentShareTitle(String title) {
    return 'Share \"$title\"';
  }

  @override
  String get documentShareSubtitle =>
      'Private by default. Only people, agents, teams, or workspace groups granted below can open this document.';

  @override
  String get documentRoleOwner => 'Κάτοχος';

  @override
  String get documentRoleEditor => 'Συντάκτης';

  @override
  String get documentRoleViewer => 'Αναγνώστης';

  @override
  String get documentShareWithWorkspace => 'Workspace members';

  @override
  String get documentShareWorkspaceDesc =>
      'Allow everyone in this workspace to access';

  @override
  String get documentShareSelectSubject => 'Select person, agent, or team';

  @override
  String get documentSharePeopleGroup => 'People';

  @override
  String get documentShareAgentsGroup => 'Agents';

  @override
  String documentShareInheritedFrom(String parentTitle) {
    return 'Inherited from $parentTitle';
  }

  @override
  String get documentShareRevoke => 'Revoke access';

  @override
  String get documentShareAccessList => 'Who has access';

  @override
  String get documentShareNoAccess => 'Private to you';

  @override
  String get documentMoveTitle => 'Move document';

  @override
  String get documentMoveRoot => 'My documents (top level)';

  @override
  String get documentHistoryTitle => 'Document history';

  @override
  String get documentHistoryEmpty => 'No revisions recorded yet.';

  @override
  String get documentHistoryRestore => 'Restore revision';

  @override
  String documentHistoryRevision(int number) {
    return 'Revision $number';
  }

  @override
  String documentAuthorCreated(String author) {
    return 'Created by $author';
  }

  @override
  String documentUpdatedBy(String author) {
    return 'Updated by $author';
  }

  @override
  String get documentPermissionDenied =>
      'You do not have permission to perform this action on the document.';

  @override
  String get documentNotFound => 'Document not found or access was removed.';

  @override
  String get documentConflictMessage =>
      'Αυτό το έγγραφο άλλαξε κάπου αλλού ενώ το επεξεργαζόσασταν. Επιλέξτε ποια έκδοση θα κρατήσετε.';

  @override
  String get documentConflictKeepMine => 'Διατήρηση της έκδοσής μου';

  @override
  String get documentConflictLoadLatest => 'Φόρτωση της τελευταίας έκδοσης';

  @override
  String get documentSaveFailed => 'Δεν αποθηκεύτηκε';

  @override
  String documentBlockHeading(int level) {
    return 'Επικεφαλίδα $level';
  }

  @override
  String get documentBlockCallout => 'Επισήμανση';

  @override
  String get documentImagesFileType => 'Εικόνες';

  @override
  String get documentIconFileText => 'Έγγραφο';

  @override
  String get documentIconWorkflow => 'Ροή';

  @override
  String get documentIconRocket => 'Εκκίνηση';

  @override
  String get documentIconLayers => 'Αρχιτεκτονική';

  @override
  String get documentIconCode => 'Κώδικας';

  @override
  String get documentIconTerminal => 'Τερματικό';

  @override
  String get documentIconCpu => 'Υπολογισμός';

  @override
  String get documentIconNetwork => 'Δίκτυο';

  @override
  String get documentIconBug => 'Σφάλμα';

  @override
  String get documentIconShield => 'Ασφάλεια';

  @override
  String get documentIconKeyRound => 'Κλειδιά';

  @override
  String get documentIconCompass => 'Οδικός χάρτης';

  @override
  String get documentIconBookMarked => 'Εγχειρίδιο';

  @override
  String get documentIconNotebookText => 'Σημειώσεις';

  @override
  String get documentIconLightbulb => 'Ιδέα';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'Πράκτορας';

  @override
  String get documentIconTarget => 'Στόχος';

  @override
  String get documentIconFlag => 'Ορόσημο';

  @override
  String get documentIconFlame => 'Δημοφιλές';

  @override
  String get documentIconTrophy => 'Επίτευγμα';

  @override
  String get documentIconUsers => 'Ομάδα';

  @override
  String get documentIconFolder => 'Φάκελος';

  @override
  String get documentIconGlobe => 'Δημόσιο';

  @override
  String get triggerEventReviewBecameStale => 'Η αναθεώρηση παλιώθηκε';

  @override
  String get triggerReviewBecameStaleHelp =>
      'Νέα commits ακύρωσαν μια ενεργή αναθεώρηση PR.';

  @override
  String get reviewSeverityCritical => 'Κρίσιμο';

  @override
  String get reviewSeverityMajor => 'Σημαντικό';

  @override
  String get reviewSeverityMinor => 'Μικρό';

  @override
  String get reviewSeverityTrivial => 'Ασήμαντο';

  @override
  String get reviewSeverityInfo => 'Πληροφορία';

  @override
  String get reviewVerdictShip => 'Έγκριση';

  @override
  String get reviewVerdictHold => 'Αναμονή';

  @override
  String get reviewVerdictBlock => 'Αποκλεισμός';

  @override
  String get reviewSuggestedChange => 'Προτεινόμενη αλλαγή';

  @override
  String get reviewFilters => 'Φίλτρα';

  @override
  String get reviewClearFilters => 'Εκκαθάριση';

  @override
  String get reviewFindingReply => 'Απάντηση';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Λειτουργίες που μπορείτε να δοκιμάσετε πριν ολοκληρωθούν. Κάθε μία δείχνει τι συμβαίνει με τη δουλειά σας όσο είναι απενεργοποιημένη.';

  @override
  String get settingsLabsEmptyTitle => 'Τίποτα για δοκιμή αυτή τη στιγμή';

  @override
  String get settingsLabsEmptyDescription =>
      'Μια λειτουργία που ακόμα δοκιμάζεται εμφανίζεται εδώ με τον δικό της διακόπτη. Όλα όσα περιέχει αυτή η έκδοση είναι ήδη ενεργά για όλους.';

  @override
  String get settingsLabsStageAlpha => 'Άλφα';

  @override
  String get settingsLabsStageBeta => 'Βήτα';

  @override
  String get settingsMaintenance => 'Συντήρηση';

  @override
  String get settingsMaintenanceDescription =>
      'Διαγνωστικά και απόρρητο, αντίγραφα ασφαλείας και η έκδοση που εκτελεί αυτός ο διακομιστής.';

  @override
  String settingsChangedCount(int count) {
    return '$count αλλαγές';
  }

  @override
  String get settingsRestoreDeviceDefaults => 'Επαναφορά προεπιλογών συσκευής';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'Επαναφορά προεπιλογών συσκευής;';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => 'Επαναφορά προεπιλογών';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Κάθε ρύθμιση εδώ έχει ήδη την προεπιλεγμένη τιμή της.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'Το sandboxing ενεργοποιείται ξανά με το backend που επιλέγεται αυτόματα, ο υπολογιστής μένει ξύπνιος όσο τρέχουν οι πράκτορες και η καταγραφή απενεργοποιείται. Η αναφορά σφαλμάτων και η κοινοποίηση diff παραμένουν όπως τις ορίσατε. Αλλάζει μόνο αυτή η συσκευή.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'Το εικονίδιο στην περιοχή ειδοποιήσεων εμφανίζεται ξανά, το κλείσιμο του παραθύρου κρατά την εφαρμογή ενεργή και η εκκίνηση κατά τη σύνδεση ανοίγει το παράθυρο. Η εκκίνηση της εφαρμογής κατά τη σύνδεση δεν αλλάζει. Αλλάζει μόνο αυτή η συσκευή.';

  @override
  String get settingsDesktopAppOnly =>
      'Διατίθεται στην εφαρμογή για υπολογιστή.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'Εγκαταστήστε τη libmpv σε αυτόν τον υπολογιστή και κάντε επανεκκίνηση της εφαρμογής για να επιλέξετε πού αναπαράγεται ο ήχος.';

  @override
  String get settingsUpdatesComeWithSite =>
      'Το πρόγραμμα περιήγησης εκτελεί την έκδοση που προσφέρει αυτός ο ιστότοπος, οπότε οι ενημερώσεις φτάνουν όταν ενημερώνεται ο ιστότοπος.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'Το μπλοκάρισμα περιεχομένου λειτουργεί στον ενσωματωμένο αναγνώστη της εφαρμογής για υπολογιστή.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'Ο ενσωματωμένος αναγνώστης δεν είναι διαθέσιμος εδώ. Τα άρθρα ανοίγουν στο πρόγραμμα περιήγησής σας.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Ενεργοποιήστε το μπλοκάρισμα διαφημίσεων και trackers για να χρησιμοποιήσετε λίστες φίλτρων.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Ενεργοποιήστε το μπλοκάρισμα διαφημίσεων και trackers για να επιλέξετε αξιόπιστους ιστότοπους.';

  @override
  String get notificationsOffSoundReason =>
      'Ενεργοποιήστε τις ειδοποιήσεις για να επιλέξετε ήχο.';

  @override
  String get notificationsOffScheduleReason =>
      'Ενεργοποιήστε τις ειδοποιήσεις για να ορίσετε πότε φτάνουν.';

  @override
  String get notificationsOffEventsReason =>
      'Ενεργοποιήστε τις ειδοποιήσεις για να επιλέξετε ποια συμβάντα σας ειδοποιούν.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted από $total σε σίγαση';
  }

  @override
  String get notificationsQuietHoursWindow => 'Ώρες';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Αρχή και τέλος, σε 24ωρη μορφή.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Μόνο ένας διαχειριστής του χώρου εργασίας μπορεί να προσκαλεί μέλη.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Προσθέστε δεύτερο λογαριασμό για να ρυθμίσετε την εναλλαγή.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Ενεργοποιήστε το sandboxing για να επιλέξετε backend.';

  @override
  String get settingsPreviewSampleHeading => 'Pull request έτοιμο για έλεγχο';

  @override
  String get settingsPreviewSampleBody =>
      'Δύο πράκτορες ολοκλήρωσαν τις αλλαγές τους και πέρασαν όλοι οι έλεγχοι.';

  @override
  String get settingsPreviewSampleCaption => 'Αναμονή για έναν αναθεωρητή';

  @override
  String get settingsSearchHint => 'Αναζήτηση ρυθμίσεων';

  @override
  String settingsSearchNoResults(String query) {
    return 'Δεν βρέθηκε ρύθμιση που να ταιριάζει με το «$query».';
  }

  @override
  String get settingsSearchClear => 'Εκκαθάριση αναζήτησης';

  @override
  String get scmMenuPull => 'Pull';

  @override
  String get scmMenuPush => 'Push';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'Commit προετοιμασμένων';

  @override
  String get scmMenuCommitAll => 'Commit όλων';

  @override
  String get scmMenuUndoLastCommit => 'Αναίρεση τελευταίου commit';

  @override
  String get scmMenuAmend => 'Τροποποίηση';

  @override
  String get scmMenuAmendStaged => 'Τροποποίηση με τις προετοιμασμένες';

  @override
  String get scmMenuAmendAll => 'Τροποποίηση με όλες τις αλλαγές';

  @override
  String get scmMenuCopyPatch => 'Αντιγραφή ως patch';

  @override
  String get scmMenuPullPush => 'Pull, push';

  @override
  String get scmMenuSync => 'Συγχρονισμός';

  @override
  String get scmMenuPullRebase => 'Pull (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'Κλάδος';

  @override
  String get scmMenuMerge => 'Συγχώνευση…';

  @override
  String get scmMenuRebase => 'Rebase…';

  @override
  String get scmMenuCreate => 'Δημιουργία…';

  @override
  String get scmMenuRename => 'Μετονομασία…';

  @override
  String get scmMenuDelete => 'Διαγραφή…';

  @override
  String get scmMenuDeleteRemote => 'Διαγραφή στο remote…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (με μη παρακολουθούμενα)';

  @override
  String get scmMenuStashStaged => 'Stash προετοιμασμένων';

  @override
  String get scmMenuStashApplyLatest => 'Εφαρμογή τελευταίου';

  @override
  String get scmMenuStashApply => 'Εφαρμογή…';

  @override
  String get scmMenuStashPopLatest => 'Pop τελευταίου';

  @override
  String get scmMenuStashPop => 'Pop…';

  @override
  String get scmMenuStashDrop => 'Απόρριψη…';

  @override
  String get scmMenuStashDropAll => 'Απόρριψη όλων…';

  @override
  String get scmPickMergeBranch => 'Επιλέξτε κλάδο για συγχώνευση';

  @override
  String get scmPickRebaseBranch => 'Επιλέξτε κλάδο για rebase';

  @override
  String get scmRenameBranchTitle => 'Μετονομασία κλάδου';

  @override
  String get scmPickDeleteBranch => 'Επιλέξτε κλάδο για διαγραφή';

  @override
  String get scmPickDeleteRemoteBranch =>
      'Επιλέξτε απομακρυσμένο κλάδο για διαγραφή';

  @override
  String get scmCreateTagTitle => 'Δημιουργία ετικέτας';

  @override
  String get scmTagName => 'Όνομα ετικέτας';

  @override
  String get scmTagMessage => 'Μήνυμα (προαιρετικό)';

  @override
  String get scmPickDeleteTag => 'Επιλέξτε ετικέτα για διαγραφή';

  @override
  String get scmPickDeleteRemoteTag =>
      'Επιλέξτε ετικέτα για διαγραφή στο remote';

  @override
  String get scmPickStashApply => 'Επιλέξτε stash για εφαρμογή';

  @override
  String get scmPickStashPop => 'Επιλέξτε stash για pop';

  @override
  String get scmPickStashDrop => 'Επιλέξτε stash για απόρριψη';

  @override
  String get scmNoStashes => 'Δεν υπάρχουν stash';

  @override
  String get scmNothingToPick => 'Τίποτα για επιλογή';

  @override
  String get scmDeleteUnmergedTitle => 'Διαγραφή μη συγχωνευμένου κλάδου;';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return 'Ο κλάδος ⁨$branch⁩ έχει commits που δεν βρίσκονται σε άλλον κλάδο. Με τη διαγραφή χάνονται.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'Διαγραφή κλάδου στο remote;';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return 'Ο κλάδος ⁨$branch⁩ αφαιρείται από το remote για όλους.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'Διαγραφή ετικέτας στο remote;';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return 'Η ετικέτα ⁨$tag⁩ αφαιρείται από το remote για όλους.';
  }

  @override
  String get scmDropStashTitle => 'Απόρριψη stash;';

  @override
  String get scmDropStashBody => 'Οι αλλαγές σε αυτό το stash θα χαθούν.';

  @override
  String get scmDropAllStashesTitle => 'Απόρριψη όλων των stash;';

  @override
  String get scmDropAllStashesBody =>
      'Οι αλλαγές σε κάθε stash αυτού του checkout θα χαθούν.';

  @override
  String get scmDrop => 'Απόρριψη';

  @override
  String get scmPulled => 'Έγινε pull';

  @override
  String get scmUpToDate => 'Ήδη ενημερωμένο';

  @override
  String get scmPullFailed => 'Το pull απέτυχε';

  @override
  String get scmFetched => 'Έγινε fetch';

  @override
  String get scmCommitUndone => 'Το τελευταίο commit αναιρέθηκε';

  @override
  String scmMerged(String ref) {
    return 'Συγχωνεύτηκε το ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'Έγινε rebase πάνω στο ⁨$ref⁩';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'Μετονομάστηκε σε ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return 'Διαγράφηκε ο κλάδος ⁨$branch⁩';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return 'Διαγράφηκε ο κλάδος ⁨$branch⁩ στο remote';
  }

  @override
  String scmTagCreated(String tag) {
    return 'Δημιουργήθηκε η ετικέτα ⁨$tag⁩';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'Διαγράφηκε η ετικέτα ⁨$tag⁩';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'Διαγράφηκε η ετικέτα ⁨$tag⁩ στο remote';
  }

  @override
  String get scmStashed => 'Έγινε stash';

  @override
  String get scmStashApplied => 'Το stash εφαρμόστηκε';

  @override
  String get scmStashDropped => 'Το stash απορρίφθηκε';

  @override
  String get scmStashesDropped => 'Όλα τα stash απορρίφθηκαν';

  @override
  String get scmStashConflict =>
      'Εφαρμόστηκε με διενέξεις. Επιλύστε τις στα αρχεία. Το stash διατηρήθηκε.';

  @override
  String get scmCommitMessageNeeded => 'Εισαγάγετε πρώτα μήνυμα commit';

  @override
  String get scmNoPatch => 'Δεν υπάρχουν αλλαγές για αντιγραφή';

  @override
  String get scmActionFailed => 'Το Git δεν μπόρεσε να το κάνει';

  @override
  String get scmRefusalNoWorktree =>
      'Αυτός ο χώρος δεν έχει checkout του αποθετηρίου';

  @override
  String get scmRefusalDetached => 'Κάντε πρώτα checkout σε κλάδο';

  @override
  String get scmRefusalInvalidName => 'Αυτό το όνομα δεν είναι έγκυρο';

  @override
  String get scmRefusalUnknownRef => 'Δεν υπάρχει πλέον';

  @override
  String get scmRefusalExists => 'Αυτό το όνομα χρησιμοποιείται ήδη';

  @override
  String get scmRefusalDirty => 'Κάντε πρώτα commit ή απορρίψτε τις αλλαγές';

  @override
  String get scmRefusalConflict =>
      'Θα προκαλούσε διένεξη, γι\' αυτό δεν άλλαξε τίποτα';

  @override
  String get scmRefusalNothingToUndo =>
      'Δεν υπάρχει προηγούμενο commit για επιστροφή';

  @override
  String get scmRefusalCurrentBranch => 'Αλλάξτε πρώτα σε άλλον κλάδο';

  @override
  String get scmRefusalNotMerged => 'Ο κλάδος έχει μη συγχωνευμένα commits';

  @override
  String get scmRefusalDefaultBranch =>
      'Ο προεπιλεγμένος κλάδος δεν μπορεί να διαγραφεί εδώ';

  @override
  String get scmRefusalStackLayer => 'Αυτός ο κλάδος είναι μέρος της στοίβας';

  @override
  String get scmRefusalNothingToStash => 'Δεν υπάρχουν αλλαγές για stash';

  @override
  String get scmRefusalSharedStash =>
      'Τα stash δεν είναι διαθέσιμα σε αυτό το checkout';

  @override
  String get scmRefusalTooLarge =>
      'Οι αλλαγές είναι πολύ μεγάλες για αντιγραφή';
}
