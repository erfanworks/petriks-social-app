import 'package:petriks_flutter_app/features/vibe/cubit/one_to_one_meetup_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:petriks_flutter_app/features/vibe/widgets/one_to_one_meetup_card.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';

@RoutePage()
class OneToOneMeetupScreen extends StatelessWidget {
  const OneToOneMeetupScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return CubitScope<OneToOneMeetupCubit, int>(
      create: OneToOneMeetupCubit.new,
      builder: (context, controller, _) {
        if (controller.isLoading) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 60.h),
            child: const AppScreenLoader(),
          );
        }
        return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: controller.meetups.length,
            separatorBuilder: (_, _) => SizedBox(height: 16.h),
            itemBuilder: (_, index) => OneToOneMeetupCard(
              item: controller.meetups[index],
            ),
          ),
        ],
      ),
    );
      },
    );
  }
}

