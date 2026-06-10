import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'app/app.dart';
import 'firebase_options.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ── Inisialisasi Firebase ─────────────────────────────────────────────────
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // ── Inisialisasi Google Sign-In (wajib di v7) ─────────────────────────────
  // serverClientId = Web Client ID (client_type=3) dari google-services.json
  await GoogleSignIn.instance.initialize(
    serverClientId: '498288842620-rhassmkj7jbbpa34rioqshtntik5svqr.apps.googleusercontent.com',
  );

  // ── Inisialisasi layanan notifikasi lokal & FCM listeners ─────────────────
  await NotificationService.instance.initialize();

  // ── Konfigurasi orientasi & status bar ───────────────────────────────────
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const ITEnglishLearnApp());
}
