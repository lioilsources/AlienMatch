import 'package:flutter/foundation.dart';
import 'package:ol1n_liveops/ol1n_liveops.dart';
import 'package:ol1n_telemetry/ol1n_telemetry.dart';
import 'package:path_provider/path_provider.dart';

import '../telemetry/telemetry_dictionary.dart';

/// The numeric App Store id (`apple_id` in StoreMetrics `apps.yaml`); null
/// until the app is on the App Store.
const String? kAppStoreId = null;

/// Whether "Rate the app" has a store page to open: iOS needs the id, the
/// web has no store page.
bool get canOpenStorePage =>
    !kIsWeb &&
    (kAppStoreId != null || defaultTargetPlatform == TargetPlatform.android);

/// The review prompt of ol1n_liveops: one set of rules for every ol1n app
/// (active days, core actions, cooldowns, yearly limit). The app only
/// reports what happened; the package decides whether the system dialog is
/// asked for, and the store decides whether it shows. The state is a few
/// small files on the phone, nothing from the account.
Future<void> startReviewPrompt() async {
  if (kIsWeb) return;
  try {
    final dir = (await getApplicationSupportDirectory()).path;
    await Ol1nLiveOps.init(
      LiveOpsConfig(
        app: 'alienmatch',
        appVersion: kAppVersion,
        appStoreId: kAppStoreId,
        store: FileLiveOpsStore('$dir/liveops'),
        meter: Telemetry.track,
      ),
    );
  } catch (_) {
    // The review prompt must never affect the app.
  }
}

/// [LiveOpsStore] over the file store of ol1n_telemetry, in its own folder.
class FileLiveOpsStore implements LiveOpsStore {
  FileLiveOpsStore(String dir) : _files = FileTelemetryStore(dir);
  final TelemetryStore _files;

  @override
  Future<String?> read(String key) => _files.read(key);

  @override
  Future<void> write(String key, String value) => _files.write(key, value);

  @override
  Future<void> remove(String key) => _files.remove(key);
}

/// A wave ended; [result] is a [kWaveResults] value. Sent waves count as the
/// core action; only a mutual one is a moment to ask for a review. Never
/// anything about mood: a low signal must not be met with a rating dialog,
/// and check-ins are not a success to celebrate.
void reviewAfterWave(String result) {
  switch (result) {
    case 'match':
      Ol1nLiveOps.coreAction('wave_sent');
      Ol1nLiveOps.review.happyMoment('wave_match');
    case 'sent':
      Ol1nLiveOps.coreAction('wave_sent');
    case 'error':
      Ol1nLiveOps.review.negativeSignal('wave');
  }
}
