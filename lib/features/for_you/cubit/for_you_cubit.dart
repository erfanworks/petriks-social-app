import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';

// ---- Data Models ----
class MeetupItem {
  final String icon;
  final String title;
  final String subtitle;
  final Color cardColor;
  final Color iconColor;

  const MeetupItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.cardColor,
    required this.iconColor,
  });
}

class EventItem {
  final String image;
  final String title;
  final String tag;
  final String location;
  final String date;
  final String time;
  final String joined;
  final bool isFreeEntry;
  final bool isOpen;
  // New fields
  final String language;
  final String gender;
  final String hostName;
  final String hostImage;
  final List<String> memberImages;
  final int extraCount;

  const EventItem({
    required this.image,
    required this.title,
    required this.tag,
    required this.location,
    required this.date,
    required this.time,
    required this.joined,
    this.isFreeEntry = false,
    this.isOpen = true,
    // New fields with defaults
    this.language = 'English',
    this.gender = 'Male (20-25)',
    this.hostName = 'Marcus Chen',
    this.hostImage = 'assets/images/avatar_1.png',
    this.memberImages = const [],
    this.extraCount = 1,
  });
}

class PersonItem {
  final String image;
  final String name;
  final String bio;
  final String distance;

  const PersonItem({
    required this.image,
    required this.name,
    required this.bio,
    required this.distance,
  });
}

// ---- For You Controller ----
class ForYouCubit extends SafeCubit<int> {
  ForYouCubit() : super(0) { _load(); }
  void notify() { if (!isClosed) emit(state + 1); }

  // Frontend phase: first-load state (DemoApi).
  bool isLoading = true;

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch For You feed (meetups, events, people)
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  // ---- Easy Meetups ----
  List<MeetupItem> meetups = [
    const MeetupItem(
      icon: 'assets/icons/cofee_cup_icon.svg',
      title: '30-min coffee catch-up',
      subtitle: 'Short & sweet',
      cardColor: Color(0xFFFFF3E0),
      iconColor: Color(0xFFFF9800),
    ),
    const MeetupItem(
      icon: 'assets/icons/tree_icon.svg',
      title: 'Quiet walk in evening',
      subtitle: 'Nature & calm',
      cardColor: Color(0xFFE8F5E9),
      iconColor: Color(0xFF4CAF50),
    ),
    const MeetupItem(
      icon: 'assets/icons/cofee_cup_icon.svg',
      title: '30-min coffee catch-up',
      subtitle: 'Short & sweet',
      cardColor: Color(0xFFEDE9FF),
      iconColor: ConstColor.primaryColor,
    ),
  ];

  // ---- Upcoming Events ----
  List<EventItem> upcomingEvents = [
    const EventItem(
      image: 'assets/images/hank_out_party_img.jpg',
      title: 'Hang out at the park',
      tag: '🌿 Nature Walk',
      location: 'Hyde Park, London',
      date: 'Saturday, 24 June',
      time: '6:30 PM Today',
      joined: '3/6 joined',
      isFreeEntry: true,
      isOpen: true,
    ),
    const EventItem(
      image: 'assets/images/hank_out_park_party_img.jpg',
      title: 'Hang out at the park',
      tag: '🌿 Nature Walk',
      location: 'Hyde Park, London',
      date: 'Saturday, 24 June',
      time: '6:30 PM Today',
      joined: '3/6 joined',
      isFreeEntry: true,
      isOpen: true,
    ),
    const EventItem(
      image: 'assets/images/party_img.png',
      title: 'Hang out at the park',
      tag: '🌿 Nature Walk',
      location: 'Hyde Park, London',
      date: 'Saturday, 24 June',
      time: '6:30 PM Today',
      joined: '3/6 joined',
      isFreeEntry: true,
      isOpen: true,
    ),
  ];

  // ---- People ----
  List<PersonItem> people = <PersonItem>[
    const PersonItem(
      image: 'assets/images/onboarding2_img.jpg',
      name: 'Maya Sen',
      bio: 'Plant lover, Tea drinker',
      distance: '0.8 km away',
    ),
    const PersonItem(
      image: 'assets/images/onboarding5_img.jpg',
      name: 'Maya Sen',
      bio: 'Plant lover, Tea drinker',
      distance: '0.8 km away',
    ),
    const PersonItem(
      image: 'assets/images/person1_img.jpg',
      name: 'Maya Sen',
      bio: 'Plant lover, Tea drinker',
      distance: '0.8 km away',
    ),
  ];

  // ---- Actions ----
  // Original GetX route '/all-events' was never registered, so this stays a no-op.
  void onSeeAllEvents() {}
  // Original GetX route '/all-people' was never registered, so this stays a no-op.
  void onSeeAllPeople() {}
  void onSayHello(PersonItem person) {appRouter.push(const HostProfileRoute());}
  void onEventTap(EventItem event) => appRouter.push(const PlanDetailsRoute());
  void onInviteTap(EventItem event) => appRouter.push(const InviteFriendsListRoute());
}