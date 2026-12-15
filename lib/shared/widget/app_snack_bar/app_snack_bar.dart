import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/shared/widget/text/custom_text.dart';
import 'error_snackbar_message.dart';

class AppSnackBar {
  // Mirrors GetX `Get.showSnackbar(GetSnackBar(snackPosition: TOP, ...))`:
  // an overlay at the top of the screen (above sheets/dialogs), shown one
  // at a time from a queue, dismissible by swiping up or tapping.
  static void _show({
    required Widget messageText,
    required Color backgroundColor,
    int seconds = 3,
  }) {
    _TopSnackQueue.instance.add(
      _TopSnackData(
        messageText: messageText,
        backgroundColor: backgroundColor,
        duration: Duration(seconds: seconds),
      ),
    );
  }

  /// GetX `Get.closeAllSnackbars()`.
  static void closeAll() => _TopSnackQueue.instance.closeAll();

  static void error(String parameterValue, {int seconds = 3}) {
    _show(
      backgroundColor: ConstColor.red.withAlpha(230),
      seconds: seconds,
      messageText: ErrorSnackBarMessageWidget(errorMessage: parameterValue),
    );
  }

  static void success(String parameterValue, {int seconds = 3}) {
    _show(
      backgroundColor: ConstColor.primaryColor.withAlpha(150),
      seconds: seconds,
      messageText: _SuccessMessageWidget(message: parameterValue),
    );
  }

  static void message(
    String parameterValue, {
    Color backgroundColor = ConstColor.silverGray20,
    Color color = Colors.white,
    int seconds = 3,
  }) {
    _show(
      backgroundColor: backgroundColor,
      seconds: seconds,
      messageText: CustomText(
        title: parameterValue,
        textColor: color,
        textSize: 14.sp,
        textAlign: TextAlign.left,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}

class _SuccessMessageWidget extends StatelessWidget {
  final String message;

  const _SuccessMessageWidget({required this.message});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 22.w,
          height: 22.h,
          decoration: const BoxDecoration(
            color: ConstColor.primaryColor,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.check, color: Colors.white, size: 14.sp),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: CustomText(
            title: message,
            textColor: ConstColor.white,
            textSize: 14.sp,
            fontWeight: FontWeight.w500,
            maxLine: 2,
          ),
        ),
      ],
    );
  }
}


class _TopSnackData {
  _TopSnackData({
    required this.messageText,
    required this.backgroundColor,
    required this.duration,
  });

  final Widget messageText;
  final Color backgroundColor;
  final Duration duration;
}

class _TopSnackQueue {
  _TopSnackQueue._();
  static final _TopSnackQueue instance = _TopSnackQueue._();

  final List<_TopSnackData> _pending = [];
  _TopSnackBarState? _current;
  OverlayEntry? _entry;

  void add(_TopSnackData data) {
    _pending.add(data);
    if (_entry == null) _showNext();
  }

  void closeAll() {
    _pending.clear();
    _current?.dismiss();
  }

  void _showNext() {
    if (_pending.isEmpty) return;
    final overlay = appRouter.navigatorKey.currentState?.overlay;
    if (overlay == null) {
      _pending.clear();
      return;
    }
    final data = _pending.removeAt(0);
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _TopSnackBar(
        data: data,
        onAttach: (state) => _current = state,
        onClosed: () {
          entry.remove();
          _entry = null;
          _current = null;
          _showNext();
        },
      ),
    );
    _entry = entry;
    overlay.insert(entry);
  }
}

class _TopSnackBar extends StatefulWidget {
  const _TopSnackBar({
    required this.data,
    required this.onAttach,
    required this.onClosed,
  });

  final _TopSnackData data;
  final ValueChanged<_TopSnackBarState> onAttach;
  final VoidCallback onClosed;

  @override
  State<_TopSnackBar> createState() => _TopSnackBarState();
}

class _TopSnackBarState extends State<_TopSnackBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 400),
  );
  late final Animation<Alignment> _alignment = AlignmentTween(
    begin: const Alignment(-1.0, -2.0),
    end: const Alignment(-1.0, -1.0),
  ).animate(
    CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCirc,
      reverseCurve: Curves.easeOutCirc,
    ),
  );
  Timer? _timer;
  bool _closing = false;

  @override
  void initState() {
    super.initState();
    widget.onAttach(this);
    _controller.forward().whenComplete(() {
      if (!_closing) _timer = Timer(widget.data.duration, dismiss);
    });
  }

  void dismiss() {
    if (_closing || !mounted) return;
    _closing = true;
    _timer?.cancel();
    _controller.reverse().whenComplete(widget.onClosed);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlignTransition(
      alignment: _alignment,
      child: Align(
        heightFactor: 1.0,
        child: Material(
          color: Colors.transparent,
          child: SafeArea(
            minimum: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
            bottom: false,
            left: false,
            right: false,
            child: Dismissible(
              key: const Key('app_top_snack_bar'),
              direction: DismissDirection.up,
              onDismissed: (_) {
                _closing = true;
                _timer?.cancel();
                widget.onClosed();
              },
              child: Padding(
                padding: EdgeInsets.only(top: 20.h, left: 16.w, right: 16.w),
                child: GestureDetector(
                  onTap: () {
                    SchedulerBinding.instance.addPostFrameCallback((_) {
                      AppSnackBar.closeAll();
                    });
                  },
                  // GetSnackBar is always full width (minus margin).
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: widget.data.backgroundColor,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 14.h,
                      ),
                      child: widget.data.messageText,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
