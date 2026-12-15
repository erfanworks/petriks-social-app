import 'package:equatable/equatable.dart';

class NavbarState extends Equatable {
  final int selectedIndex;
  final bool isMyPlanHighlighted;

  const NavbarState({this.selectedIndex = 0, this.isMyPlanHighlighted = false});

  NavbarState copyWith({int? selectedIndex, bool? isMyPlanHighlighted}) {
    return NavbarState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isMyPlanHighlighted: isMyPlanHighlighted ?? this.isMyPlanHighlighted,
    );
  }

  @override
  List<Object?> get props => [selectedIndex, isMyPlanHighlighted];
}
