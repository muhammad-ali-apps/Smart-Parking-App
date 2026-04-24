import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../app_widgets/custom_appbar/appbar.dart';
import '../../constants/text_styles/app_subtitle_text.dart';
import '../../constants/text_styles/semi_bold_text.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<Map<String, dynamic>> notifications = [
    {
      'id': '1',
      'title': 'Booking Confirmed',
      'message': 'Your parking spot has been reserved and confirmed.',
      'time': '1h ago',
      'showDelete': true,
    },
    {
      'id': '2',
      'title': 'Booking Starting Soon',
      'message':
          'Your parking begins in 15 minutes, open the app for navigation and arrival confirmation options.',
      'time': '1h ago',
      'showDelete': true,
    },
    {
      'id': '3',
      'title': 'Arrival Confirmed',
      'message':
          'Your arrival is confirmed, the parking owner has been notified and your spot is secured.',
      'time': '1h ago',
      'showDelete': true,
    },
    {
      'id': '4',
      'title': 'Payment Successful',
      'message':
          'Your payment was processed successfully, and your receipt is now available in your booking history.',
      'time': '1h ago',
      'showDelete': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarr(title: 'Notifications'),
      body: DelayedDisplay(
        child: notifications.isEmpty
            ? const Center(
                child: SemiBoldText(text: 'No New Notifications', fontSize: 17),
              )
            : ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: notifications.length,
                itemBuilder: (context, index) {
                  final notification = notifications[index];

                  return NotificationTile(
                    key: ValueKey(notification['id']),
                    title: notification['title'],
                    message: notification['message'],
                    time: notification['time'],
                    showDelete: notification['showDelete'],
                    onDismissed: () {
                      setState(() {
                        notifications.removeWhere(
                          (item) => item['id'] == notification['id'],
                        );
                      });
                    },
                  );
                },
              ),
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.title,
    required this.message,
    required this.time,
    required this.showDelete,
    this.onDismissed,
  });
  final String title;
  final String message;
  final String time;
  final bool showDelete;
  final VoidCallback? onDismissed;

  @override
  Widget build(BuildContext context) {
    final Widget tile = Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.black12.withAlpha(10))),
        color: Colors.white,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              color: Color(0xFF1E3A5F),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.notifications,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: SemiBoldText(text: title, fontSize: 16)),
                    const Gap(5),
                    AppSubtitleText(text: time, fontSize: 10),
                  ],
                ),
                const SizedBox(height: 7),
                AppSubtitleText(
                  text: message,
                  fontSize: 12,
                  maxLines: 10,
                  color: Colors.black87,
                ),
              ],
            ),
          ),
        ],
      ),
    );

    if (showDelete) {
      return Dismissible(
        key: key!,
        direction: DismissDirection.endToStart,
        onDismissed: (direction) {
          if (onDismissed != null) {
            onDismissed!();
          }
        },
        background: Container(
          alignment: Alignment.centerRight,
          color: Colors.red,
          padding: const EdgeInsets.only(right: 20),
          child: const Icon(Icons.delete, color: Colors.white, size: 32),
        ),
        child: tile,
      );
    }

    return tile;
  }
}
