import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../iam/application/bloc/session_bloc.dart';
import '../../../l10n/l10n.dart';
import '../../domain/models/push_target.dart';
import '../../domain/services/push_notification_service.dart';
import 'push_navigation.dart';

typedef PushTargetOpener = void Function(NavigatorState navigator, PushTarget target);

// Opens the screen of a tapped notification (app in background or terminated) and shows a SnackBar for the
// ones that arrive with the app open. Only for a signed-in Verifier; unknown types are ignored.
// It goes in MaterialApp.builder, with the same navigatorKey as the MaterialApp.
class PushNotificationHandler extends StatefulWidget {
  final PushNotificationService push;
  final GlobalKey<NavigatorState> navigatorKey;
  final PushTargetOpener onTarget;
  final Widget child;

  const PushNotificationHandler({
    super.key,
    required this.push,
    required this.navigatorKey,
    this.onTarget = openPushTarget,
    required this.child,
  });

  @override
  State<PushNotificationHandler> createState() => _PushNotificationHandlerState();
}

class _PushNotificationHandlerState extends State<PushNotificationHandler> {
  final _subscriptions = <StreamSubscription<PushMessage>>[];
  PushTarget? _pending; // tapped before the saved session was restored

  @override
  void initState() {
    super.initState();
    _subscriptions
      ..add(widget.push.onMessageOpenedApp.listen(_onOpened))
      ..add(widget.push.onForegroundMessage.listen(_onForeground));
    widget.push.getInitialMessage().then((message) {
      if (message != null && mounted) _onOpened(message);
    }, onError: (_) {});
  }

  @override
  void dispose() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    super.dispose();
  }

  void _onOpened(PushMessage message) {
    final target = PushTarget.fromData(message.data);
    if (target == null) return;
    _pending = target;
    _openPending();
  }

  // Waits while the saved session is being read; without a session the notification is dropped.
  void _openPending() {
    final target = _pending;
    if (target == null) return;
    final session = context.read<SessionBloc>().state;
    if (session is SessionUnknown) return;
    _pending = null;
    if (session is! Authenticated) return;
    // After the frame that shows the main screen, so the detail goes on top of it
    SchedulerBinding.instance.addPostFrameCallback((_) {
      final navigator = widget.navigatorKey.currentState;
      if (mounted && navigator != null) widget.onTarget(navigator, target);
    });
    SchedulerBinding.instance.scheduleFrame();
  }

  void _onForeground(PushMessage message) {
    if (context.read<SessionBloc>().state is! Authenticated) return;
    final lines = [message.title, message.body].whereType<String>().where((line) => line.trim().isNotEmpty);
    if (lines.isEmpty) return;
    final target = PushTarget.fromData(message.data);
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [for (final line in lines) Text(line)],
      ),
      action: target == null
          ? null
          : SnackBarAction(label: context.l10n.openNotification, onPressed: () => _onOpened(message)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SessionBloc, SessionState>(
      listener: (_, _) => _openPending(),
      child: widget.child,
    );
  }
}
