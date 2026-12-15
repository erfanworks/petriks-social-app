import 'package:petriks_flutter_app/features/create_profile/cubit/create_profile_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
//Step 4
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';

import 'package:petriks_flutter_app/features/create_profile/widgets/step_shell.dart';
class Step4MeetPref extends StatelessWidget {
  const Step4MeetPref({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.watch<CreateProfileCubit>();

    return StepShell(
      title: ConstString.howToYouPerfect,
      subtitle:
      ConstString.selectYourPreferred,
      child: Column(
        children: c.meetOptions.map((opt) {
          final selected = c.selectedMeetPref == opt['label'];
          return SelectableOptionCard(
            label: opt['label']!,
            description: opt['desc']!,
            isSelected: selected,
            showSelectedBadge: true,
            onTap: () => c.selectMeetPref(opt['label']!),
            iconWidget: SvgPicture.asset(
              opt['icon']!,
              width: 20,
              height: 20,
              colorFilter: ColorFilter.mode(
                selected ? Colors.white : const Color(0xFF6C5CE7),
                BlendMode.srcIn,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}