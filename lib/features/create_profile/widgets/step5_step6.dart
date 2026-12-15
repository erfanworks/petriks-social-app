import 'package:petriks_flutter_app/features/create_profile/cubit/create_profile_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
//Step 5:
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';

import 'package:petriks_flutter_app/features/create_profile/widgets/step_shell.dart';

class Step5Vibe extends StatelessWidget {
  const Step5Vibe({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.watch<CreateProfileCubit>();

    return StepShell(
      title: ConstString.whatsYourVibe,
      subtitle: ConstString.wellMatchYouWithSimilar,
      child: Column(
        children: c.vibeOptions.map((opt) {
          final selected = c.selectedVibe == opt['label'];
          return SelectableOptionCard(
            label: opt['label']!,
            description: opt['desc']!,
            isSelected: selected,
            onTap: () => c.selectVibe(opt['label']!),
            iconWidget: SvgPicture.asset(
              opt['icon']!,
              width: 22,
              height: 22,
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

// Step 6:
class Step6Availability extends StatelessWidget {
  const Step6Availability({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.watch<CreateProfileCubit>();

    return StepShell(
      title: ConstString.whenAreYouUsually,
      subtitle: ConstString.thisHelpsUs,
      child: Column(
        children: c.availabilityOptions.map((opt) {
          final selected = c.selectedAvailability == opt['label'];
          return SelectableOptionCard(
            label: opt['label']!,
            description: opt['desc']!,
            isSelected: selected,
            onTap: () => c.selectAvailability(opt['label']!),
            iconWidget: SvgPicture.asset(
              opt['icon']!,
              width: 22,
              height: 22,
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