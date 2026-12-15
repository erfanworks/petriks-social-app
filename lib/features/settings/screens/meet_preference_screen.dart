import 'package:petriks_flutter_app/features/settings/cubit/meet_preference_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:core_kit/core_kit.dart'
    hide Responsive, ResponsiveDouble, CkScreenUtilExtension;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:petriks_flutter_app/shared/constant/const_string.dart';
import 'package:petriks_flutter_app/shared/widget/CustomElevatedButton/custom_elevated_button.dart';

import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart' show CustomText;
import 'package:petriks_flutter_app/features/create_profile/widgets/step_shell.dart' show SelectableOptionCard;
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/widget/GlobalAppBar/global_app_bar.dart';

@RoutePage()
class MeetPreferenceScreen extends StatelessWidget {
  const MeetPreferenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CubitScope<MeetPreferenceCubit, int>(
      create: MeetPreferenceCubit.new,
      builder: (context, c, _) {
        return Scaffold(
      backgroundColor: ConstColor.backgroundColor,
      appBar: GlobalAppBar(title: ConstString.meetPreferenceTitle, showBack: true),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16.r),
              child: Column(
                  children: c.options.map((opt) {
                    final isSelected = c.selectedMeet == opt.title;
                    return SelectableOptionCard(
                      label: opt.title,
                      description: opt.description,
                      isSelected: isSelected,
                      showSelectedBadge: true,
                      onTap: () => c.onMeetSelected(opt.title),
                      iconWidget: SvgPicture.asset(
                        opt.icon,
                        width: 20.w,
                        height: 20.h,
                        colorFilter: ColorFilter.mode(
                          isSelected ? Colors.white : ConstColor.primaryColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    );
                  }).toList(),
                ),
            ),
          ),
          _SaveButton(onSave: c.onSave, isLoading: c.isSaving),
        ],
      ),
    );
      },
    );
  }
}

class _SaveButton extends StatelessWidget {
  final VoidCallback onSave;
  final bool isLoading;
  const _SaveButton({required this.onSave, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ConstColor.backgroundColor,
      padding: EdgeInsets.fromLTRB(
        16.w,
        0,
        16.w,
        5.h + MediaQuery.of(context).padding.bottom,
      ),
      child: CustomElevatedButton(
        onPressed: onSave,
        isLoading: isLoading,
        gradient: const [ConstColor.primaryDeepColor, ConstColor.primaryColor],
        height: 48,
        top: 0,
        buttonBorderRadius: 30,
        child: CustomText(
          title: ConstString.save,
          textSize: 16.sp,
          fontWeight: FontWeight.w600,
          textColor: ConstColor.white,
          maxLine: 1,
        ),
      ),
    );
  }
}
