import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';
import 'package:petriks_flutter_app/shared/widget/AppLoader/app_loader.dart';

/// Shows the brand [AppScreenLoader] while a chat section's data loads, then
/// [child]. The load runs once per mount, i.e. once per chat screen visit
/// (and once for the chat list tab, which stays alive inside the NavBar).
///
/// [ChatCubit] is an app-wide singleton, so the first-load state lives here
/// (per screen) instead of in the cubit.
class ChatLoadGate extends StatefulWidget {
  const ChatLoadGate({super.key, required this.child});

  final Widget child;

  @override
  State<ChatLoadGate> createState() => _ChatLoadGateState();
}

class _ChatLoadGateState extends State<ChatLoadGate> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch chats / chat messages
    if (!mounted) return;
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) =>
      _isLoading ? const AppScreenLoader() : widget.child;
}
