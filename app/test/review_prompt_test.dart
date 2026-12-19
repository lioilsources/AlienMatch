import 'package:flutter_test/flutter_test.dart';
import 'package:ol1n_liveops/ol1n_liveops.dart';
import 'package:alienmatch/state/review_moments.dart';

class _Platform implements ReviewPlatform {
  int asked = 0;
  int storePage = 0;

  @override
  Future<bool> isAvailable() async => true;

  @override
  Future<void> requestReview() async => asked++;

  @override
  Future<void> openStoreListing({String? appStoreId}) async => storePage++;
}

/// The app reports its success; ol1n_liveops decides (its rules are tested
/// there). Here: a success after enough use asks once, an error holds it.
void main() {
  final start = DateTime(2026, 12, 19, 10);
  late DateTime now;
  late _Platform platform;
  late List<String> metered;

  setUp(() async {
    Ol1nLiveOps.resetForTest();
    now = start;
    platform = _Platform();
    metered = [];
    final today = liveOpsDay(start);
    await Ol1nLiveOps.init(
      LiveOpsConfig(
        app: 'test',
        appVersion: '1.0.0',
        store: MemoryLiveOpsStore({
          LiveOpsReview.kInstallDay: '${today - 10}',
          LiveOpsReview.kActiveDays: '5',
          LiveOpsReview.kLastActiveDay: '${today - 1}',
          LiveOpsReview.kCoreActions: '4',
          LiveOpsReview.kVersion: '1.0.0',
          LiveOpsReview.kVersionDays: '3',
        }),
        meter: (event, _) => metered.add(event),
      ),
      clock: () => now,
      platform: platform,
      reviewDelay: Duration.zero,
      observeLifecycle: false,
    );
    now = start.add(const Duration(minutes: 2));
  });

  tearDown(Ol1nLiveOps.resetForTest);

  Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 20));

  test('a mutual wave asks the store for the review dialog', () async {
    reviewAfterWave('match');
    await settle();
    expect(platform.asked, 1);
    expect(metered, ['core_action', 'review_requested']);
  });

  test('an error holds the prompt back', () async {
    reviewAfterWave('error');
    reviewAfterWave('match');
    await settle();
    expect(platform.asked, 0);
  });

  test('a wave that is not mutual only counts', () async {
    reviewAfterWave('sent');
    reviewAfterWave('limit');
    await settle();
    expect(platform.asked, 0);
    expect(metered, ['core_action']);
  });
}
