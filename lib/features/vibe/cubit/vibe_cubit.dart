import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';

class VibeEventItem {
  final String image;
  final String type;
  final String tag;
  final String title;
  final String gender;
  final String language;
  final String location;
  final String date;
  final bool isFreeEntry;
  final String hostName;
  final String hostImage;
  final bool isOpen;

  const VibeEventItem({
    required this.image,
    required this.type,
    required this.tag,
    required this.title,
    this.gender = 'Male (20-25)',
    required this.language,
    required this.location,
    required this.date,
    required this.hostName,
    required this.hostImage,
    this.isFreeEntry = false,
    this.isOpen = true,
  });
}

class VibeCubit extends SafeCubit<int> {
  VibeCubit() : super(0) { _load(); }
  void notify() { if (!isClosed) emit(state + 1); }

  // Frontend phase: first-load state (DemoApi).
  bool isLoading = true;

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch group vibe events
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  var vibeTabs = ['Group', '1:1 Meetup'];
  var selectedVibeTab = 0;

  var feelingFilters = ['Quiet', 'Easy Going', 'Social', 'Lively'];
  var selectedFeeling = 1;

  var meetFilters = ['Everyone', 'Women', 'Men'];
  var selectedMeet = 0;

  // ---- Events ----
  List<VibeEventItem> events = [
    const VibeEventItem(
      image: 'assets/images/night_party_img.jpg',
      type: 'Group',
      tag: 'Casual Hangout',
      title: 'Coffee Time',
      language: 'English',
      location: 'Hyde Park',
      date: 'Saturday, 24 June',
      isFreeEntry: true,
      hostName: 'Marcus Chen',
      hostImage: 'assets/images/person1_img.jpg',
    ),
    const VibeEventItem(
      image: 'assets/images/hank_out_park_party_img.jpg',
      type: 'Group',
      tag: 'Casual Hangout',
      title: 'Coffee Time',
      language: 'English',
      location: 'Hyde Park',
      date: 'Saturday, 24 June',
      isFreeEntry: false,
      hostName: 'Marcus Chen',
      hostImage: 'assets/images/person1_img.jpg',
    ),
    const VibeEventItem(
      image: 'assets/images/hank_out_party_img.jpg',
      type: 'Group',
      tag: 'Casual Hangout',
      title: 'Coffee Time',
      language: 'English',
      location: 'Hyde Park',
      date: 'Saturday, 24 June',
      isFreeEntry: true,
      hostName: 'Marcus Chen',
      hostImage: 'assets/images/person1_img.jpg',
    ),
  ];

  // void onEventTap(VibeEventItem event) => appRouter.push(/* AppRoutes.meetupGroupDetailsScreen */ null);
  void onEventTap() => appRouter.push(const PlanDetailsRoute());
}