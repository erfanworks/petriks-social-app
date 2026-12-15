/// App-wide singleton (GetX: permanent `PlanStateService`).
class PlanStateService {
  PlanStateService._();
  static final PlanStateService instance = PlanStateService._();
  static PlanStateService get to => instance;

  // TODO(API): joined অবস্থা ও lock সময় API থেকে আসবে
  final Set<String> _joined = {};
  final Map<String, DateTime> _lockUntil = {};

  bool isJoined(String key) => _joined.contains(key);
  void markJoined(String key) => _joined.add(key);

  // প্রথমবার খুললে lock সময় ঠিক হয়, পরে একই সময় ফেরত আসে
  DateTime lockUntilFor(String key, Duration fallback) =>
      _lockUntil.putIfAbsent(key, () => DateTime.now().add(fallback));
}
