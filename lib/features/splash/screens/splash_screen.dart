import 'package:auto_route/auto_route.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/config/bloc/cubit_scope.dart';
import 'package:petriks_flutter_app/features/splash/cubit/splash_screen_cubit.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/widget/AppImage/app_image.dart';

@RoutePage()
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CubitScope<SplashScreenCubit, int>(
      create: SplashScreenCubit.new,
      builder: (context, controller, _) {
        return Scaffold(
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(color: ConstColor.white),
            child: Center(
              child: AnimatedOpacity(
                duration: const Duration(seconds: 2),
                opacity: controller.animation,
                child: AnimatedScale(
                  scale: controller.animation,
                  duration: const Duration(seconds: 2),
                  curve: Curves.easeOutExpo,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40.w),
                    child: AppImage(
                      path: 'assets/images/app_logo_with_title.png',
                      width: 400.w,
                      height: 150.h,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
