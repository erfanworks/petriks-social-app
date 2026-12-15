import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';

// ---- Model ----
class OneToOneMeetupItem {
  final String personImage;
  final String personName;
  final String language;
  final String distance;
  final String eventImage;
  final String tag;
  final String eventTitle;
  final String location;
  final String date;
  final String time;
  final bool isFreeEntry;
  final bool isPrivate; // ─── ADDED THIS NEW PROPERTY ───

  const OneToOneMeetupItem({
    required this.personImage,
    required this.personName,
    required this.language,
    required this.distance,
    required this.eventImage,
    required this.tag,
    required this.eventTitle,
    required this.location,
    required this.date,
    required this.time,
    this.isFreeEntry = false,
    this.isPrivate = true,
  });
}

class OneToOneMeetupCubit extends SafeCubit<int> {
  OneToOneMeetupCubit() : super(0) { _load(); }
  void notify() { if (!isClosed) emit(state + 1); }

  // Frontend phase: first-load state (DemoApi). Only OneToOneMeetupScreen
  // shows it; For You embeds this cubit read-only and has its own loader.
  bool isLoading = true;

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch 1:1 meetups
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  var feelingFilters = ['Quiet', 'Easy Going', 'Social', 'Lively'];
  var selectedFeeling = 1;

  var meetFilters = ['Everyone', 'Women', 'Men'];
  var selectedMeet = 0;

  List<OneToOneMeetupItem> meetups = [
    const OneToOneMeetupItem(
      personImage: 'assets/images/person1_img.jpg',
      personName: 'John Lura',
      language: 'English',
      distance: '0.8 km away',
      eventImage: 'assets/images/hank_out_party_img.jpg',
      tag: 'Social',
      eventTitle: 'Coffee Time',
      location: 'Hyde Park',
      date: 'Saturday, 24 June',
      time: '6:30 PM Today',
      isFreeEntry: true,
      isPrivate: true,
    ),
    // const OneToOneMeetupItem(
    //   personImage: 'assets/images/onboarding5_img.jpg',
    //   personName: 'John Lura',
    //   language: 'English',
    //   distance: '0.8 km away',
    //   eventImage: 'assets/images/hank_out_park_party_img.jpg',
    //   tag: 'Lively',
    //   eventTitle: 'Coffee Time',
    //   location: 'Central Park West',
    //   date: 'Saturday, 24 June',
    //   time: '6:30 PM Today',
    //   isFreeEntry: true,
    //   isPrivate: false,
    // ),
    // const OneToOneMeetupItem(
    //   personImage: 'assets/images/person1_img.jpg',
    //   personName: 'John Lura',
    //   language: 'English',
    //   distance: '0.8 km away',
    //   eventImage: 'assets/images/party_place_img.jpg',
    //   tag: 'Easy Going',
    //   eventTitle: 'Coffee Time',
    //   location: 'Central Park West',
    //   date: 'Saturday, 24 June',
    //   time: '6:30 PM Today',
    //   isFreeEntry: true,
    //   isPrivate: true,
    // ),
  ];

  void onViewProfile(OneToOneMeetupItem item) => appRouter.push(const HostProfileRoute());
  void onEventTap(OneToOneMeetupItem item) => appRouter.push(const OneToOneMeetupDetailsRoute());
}