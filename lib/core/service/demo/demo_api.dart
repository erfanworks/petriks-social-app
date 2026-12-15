/// Frontend phase — simulated network latency for the client demo.
///
/// The app currently shows static demo data. Every place that will call a
/// real API awaits [DemoApi.call] (marked `TODO(API)`), so the loaders are
/// visible today and integration later is a one-line swap:
///
/// ```dart
/// await DemoApi.call(); // TODO(API): await repo.joinPlan(id);
/// ```
///
/// Set [enabled] to `false` to make every demo call resolve instantly.
class DemoApi {
  DemoApi._();

  static const bool enabled = true;

  /// Latency for actions (submit, join, save, send…).
  static const Duration action = Duration(milliseconds: 1200);

  /// Latency for loading a screen's data.
  static const Duration screen = Duration(milliseconds: 900);

  static Future<void> call([Duration latency = action]) =>
      enabled ? Future<void>.delayed(latency) : Future<void>.value();

  static Future<void> load() => call(screen);
}
