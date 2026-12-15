import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';

class PhoneLoginState extends Equatable {
  const PhoneLoginState({this.isLoading = false});
  final bool isLoading;
  PhoneLoginState copyWith({bool? isLoading}) =>
      PhoneLoginState(isLoading: isLoading ?? this.isLoading);
  @override
  List<Object?> get props => [isLoading];
}

class PhoneLoginCubit extends SafeCubit<PhoneLoginState> {
  PhoneLoginCubit() : super(const PhoneLoginState());

  var phoneController = TextEditingController();
  var phoneFormKey = GlobalKey<FormState>();

  Future<void> sendOtp() async {
    if (state.isLoading) return;
    if (!(phoneFormKey.currentState?.validate() ?? false)) return;
    emit(state.copyWith(isLoading: true));
    await DemoApi.call(); // TODO(API): send OTP to phone number
    if (isClosed) return;
    emit(state.copyWith(isLoading: false));
    appRouter.push(const PhoneNumberVerifyOtpRoute());
  }

  void goBack() => appRouter.getBack();

  @override
  Future<void> close() {
    phoneController.dispose();
    return super.close();
  }
}
