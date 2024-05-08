import 'package:flutter/material.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({Key? key}) : super(key: key);

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  bool pushNotificationEnabled = true;
  bool emailNotificationEnabled = true;

  void togglePushNotification() {
    setState(() {
      pushNotificationEnabled = !pushNotificationEnabled;
    });
  }

  void toggleEmailNotification() {
    setState(() {
      emailNotificationEnabled = !emailNotificationEnabled;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        toolbarHeight: 70,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(10.0)),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.all(8.0),
              child:Text(
                'App updates:',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22),
              ),),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Key events as they happen and messages from support related to your preferences',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    const Icon(
                      Icons.notifications,
                      color: Colors.white,
                      size:33,
                    ),
                    const SizedBox(width: 10,),
                    const Text(
                      'Push notifications',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: Icon(
                        pushNotificationEnabled ? Icons.toggle_on_rounded : Icons.toggle_off_rounded,
                        color: Colors.white,
                        size: 40,
                      ),
                      onPressed: togglePushNotification,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    const Icon(
                      Icons.mail,
                      color: Colors.white,
                      size:33,
                    ),
                    const SizedBox(width: 10,),
                    const Text(
                      'Personalized emails',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: Icon(
                        emailNotificationEnabled ? Icons.toggle_on_rounded : Icons.toggle_off_rounded,
                        color: Colors.white,
                        size: 40,
                      ),
                      onPressed: toggleEmailNotification,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
