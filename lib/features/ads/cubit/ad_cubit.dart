import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
class AdCubit extends SafeCubit<int> {
  AdCubit() : super(0);
  void notify() { if (!isClosed) emit(state + 1); }

  var partnerImagePath = 'assets/images/demo_local_offer.png';
  var partnerLabel     = 'Partner Local Offer';

  var bannerImagePath = 'assets/images/demo_offer_banner.png';
}