import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../firebase_options.dart';

/// Top-level function wajib di-annotate dengan @pragma('vm:entry-point')
/// supaya tidak di-tree-shake oleh compiler saat build release.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  debugPrint('[FCM] Background message: ${message.messageId}');
}

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  final FlutterLocalNotificationsPlugin _localNotif =
      FlutterLocalNotificationsPlugin();

  /// Channel Android untuk notifikasi foreground
  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'it_english_high_importance',
    'ITEnglishLearn Notifications',
    description: 'Notifikasi dari aplikasi ITEnglishLearn',
    importance: Importance.high,
  );

  String? _fcmToken;
  String? get fcmToken => _fcmToken;

  /// Inisialisasi semua komponen notifikasi.
  Future<void> initialize() async {
    // 1. Daftarkan background handler (harus dipanggil sebelum runApp)
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    // 2. Minta izin (Android 13+ & iOS)
    await _requestPermission();

    // 3. Setup flutter_local_notifications
    await _setupLocalNotifications();

    // 4. Buat channel Android high-importance
    await _localNotif
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);

    // 5. Ambil token FCM
    await _fetchToken();

    // 6. Pasang listener foreground
    _listenForeground();

    // 7. Handle notifikasi ketika app dibuka dari terminated state
    await _handleInitialMessage();
  }

  // ---------------------------------------------------------------------------
  // Private helpers
  // ---------------------------------------------------------------------------

  Future<void> _requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );
    debugPrint(
        '[FCM] Permission status: ${settings.authorizationStatus.name}');
  }

  Future<void> _setupLocalNotifications() async {
    const androidInit =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const initSettings = InitializationSettings(
      android: androidInit,
      iOS: iosInit,
    );

    await _localNotif.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (details) {
        debugPrint('[LocalNotif] Tapped: ${details.payload}');
        // TODO: navigasi ke halaman tertentu berdasarkan payload
      },
    );
  }

  Future<void> _fetchToken() async {
    try {
      if (Platform.isIOS) {
        // Tunggu APNS token terlebih dahulu di iOS
        final apns = await _messaging.getAPNSToken();
        if (apns == null) {
          debugPrint('[FCM] APNS token belum tersedia (simulator?)');
          return;
        }
      }
      _fcmToken = await _messaging.getToken();
      debugPrint('[FCM] Token: $_fcmToken');

      // Listen perubahan token (token bisa berubah setelah re-install, dll.)
      _messaging.onTokenRefresh.listen((newToken) {
        _fcmToken = newToken;
        debugPrint('[FCM] Token refreshed: $newToken');
      });
    } catch (e) {
      debugPrint('[FCM] Gagal mendapatkan token: $e');
    }
  }

  void _listenForeground() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint(
          '[FCM] Foreground message: ${message.notification?.title}');
      final notification = message.notification;
      if (notification == null) return;

      _localNotif.show(
        notification.hashCode,
        notification.title,
        notification.body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            _channel.id,
            _channel.name,
            channelDescription: _channel.description,
            icon: '@mipmap/ic_launcher',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: const DarwinNotificationDetails(),
        ),
        payload: message.data.toString(),
      );
    });

    // Ketika pengguna meng-klik notifikasi saat app di background (bukan terminated)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('[FCM] Opened from background: ${message.messageId}');
      // TODO: navigasi berdasarkan message.data
    });
  }

  Future<void> _handleInitialMessage() async {
    final initial = await _messaging.getInitialMessage();
    if (initial != null) {
      debugPrint('[FCM] Opened from terminated: ${initial.messageId}');
      // TODO: navigasi berdasarkan initial.data
    }
  }
}
