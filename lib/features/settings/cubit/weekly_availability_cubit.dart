import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'dart:ui';

import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';

class AvailabilityItem {
  final String emoji;
  final String title;
  final String subtitle;
  final Color bgColor;
  const AvailabilityItem({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.bgColor,
  });
}

class WeeklyAvailabilityCubit extends SafeCubit<int> {
  WeeklyAvailabilityCubit() : super(0);
  void notify() { if (!isClosed) emit(state + 1); }

  var selectedIndex = (-1);

  var items = const [
    AvailabilityItem(
      emoji: '🌙',
      title: 'Weekday evenings',
      subtitle: 'Perfect for after-work hangouts and dinners.',
      bgColor: Color(0xFFEDE9FF),
    ),
    AvailabilityItem(
      emoji: '☀️',
      title: 'Weekend mornings',
      subtitle: 'Coffee, markets, and early adventures.',
      bgColor: Color(0xFFFFF3E0),
    ),
    AvailabilityItem(
      emoji: '♾️',
      title: 'Flexible',
      subtitle: "My schedule changes often. I'm open!",
      bgColor: Color(0xFFE0F7FA),
    ),
  ];

  void select(int i) { selectedIndex = i; notify(); }

  bool isSaving = false;

  Future<void> onSave() async {
    if (isSaving) return;
    if (selectedIndex == -1) {
      AppSnackBar.error('Please select availability');
      return;
    }
    isSaving = true;
    notify();
    await DemoApi.call(); // TODO(API): save weekly availability
    if (isClosed) return;
    isSaving = false;
    notify();
    AppSnackBar.success('Availability updated! ✅');
  }
}