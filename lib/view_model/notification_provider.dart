import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationProvider with ChangeNotifier {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  String? _fcmToken;
  String? get fcmToken => _fcmToken;

  RemoteMessage? _latestMessage;
  RemoteMessage? get latestMessage => _latestMessage;

  /// Initializes configurations, requests permissions, and fetches the registration token
  Future<void> initNotificationSetup() async {
    // 1. Request browser system permissions
    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      log('User granted notification permissions.');

      // 2. Fetch the distinct token for this browser securely using your VAPID key
      try {
        _fcmToken = await _messaging.getToken(
          // TODO: Generate and paste your Web Push Certificate key from the Firebase Console here
          vapidKey:
              "BDUiG0eQKCwFoHp4ZkQsalQaQ4W4d0zP0vqQKRH4gkMVROdNJ8MLk6SsmqFgRh_QKf3JSNX7iFIrDUYYiRx2Uv4",
        );
        notifyListeners();
        log("FCM Token: $_fcmToken");
      } catch (e) {
        log("FCM Token Retrieval Failed: ${e.toString()}");
      }

      // 3. Initialize real-time message stream listeners
      _initStreams();
    } else {
      log('User declined or restricted notification permissions.');
    }
  }

  /// Sets up ongoing streams for token updates and active foreground messages
  void _initStreams() {
    // Listen for background token updates or replacements
    _messaging.onTokenRefresh.listen((newToken) {
      _fcmToken = newToken;
      notifyListeners();
      log("FCM Token Updated: $newToken");
    });

    // Listen for incoming notifications while the app is actively open in Chrome
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _latestMessage = message;
      notifyListeners();

      log("Foreground Message Received: ${message.notification?.title}");
    });
  }
}
