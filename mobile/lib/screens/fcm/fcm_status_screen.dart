import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../app/theme.dart';
import '../../services/notification_service.dart';

class FcmStatusScreen extends StatefulWidget {
  const FcmStatusScreen({super.key});

  @override
  State<FcmStatusScreen> createState() => _FcmStatusScreenState();
}

class _FcmStatusScreenState extends State<FcmStatusScreen> {
  final NotificationService _notifService = NotificationService.instance;
  bool _copied = false;

  String get _token => _notifService.fcmToken ?? 'Token belum tersedia';

  void _copyToken() {
    Clipboard.setData(ClipboardData(text: _token));
    setState(() => _copied = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final hasToken = _notifService.fcmToken != null;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header
          Container(
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(36),
                bottomRight: Radius.circular(36),
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 12, 8, 32),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back_ios,
                              color: Colors.white, size: 20),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const Expanded(
                          child: Text(
                            'FCM Status & Token',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 48),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(16),
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            hasToken
                                ? Icons.notifications_active
                                : Icons.notifications_off,
                            color: Colors.white,
                            size: 28,
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                hasToken ? 'FCM Aktif' : 'FCM Tidak Aktif',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                hasToken
                                    ? 'Siap menerima notifikasi'
                                    : 'Token tidak tersedia',
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Token Card
                  _SectionCard(
                    title: '🔑 Device FCM Token',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Token ini digunakan untuk mengirim notifikasi ke perangkat ini secara spesifik.',
                          style: TextStyle(
                              fontSize: 12, color: AppColors.textSecondary),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.divider),
                          ),
                          child: SelectableText(
                            _token,
                            style: const TextStyle(
                              fontSize: 11,
                              fontFamily: 'monospace',
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: hasToken ? _copyToken : null,
                            icon: Icon(
                              _copied ? Icons.check : Icons.copy,
                              size: 18,
                            ),
                            label: Text(_copied ? 'Tersalin!' : 'Salin Token'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  _copied ? AppColors.success : AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Notification States Info
                  _SectionCard(
                    title: '📲 Status Notifikasi',
                    child: Column(
                      children: [
                        _StatusRow(
                          icon: Icons.phone_android,
                          label: 'Foreground',
                          description:
                              'Notifikasi lokal ditampilkan saat app aktif',
                          color: AppColors.success,
                        ),
                        const Divider(height: 20),
                        _StatusRow(
                          icon: Icons.minimize,
                          label: 'Background',
                          description:
                              'Sistem menampilkan notifikasi di tray',
                          color: AppColors.warning,
                        ),
                        const Divider(height: 20),
                        _StatusRow(
                          icon: Icons.power_settings_new,
                          label: 'Terminated',
                          description:
                              'App terbuka ke halaman yang sesuai saat notifikasi diklik',
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // HTTP Payload Example
                  _SectionCard(
                    title: '🛠️ Contoh Payload HTTP (Testing)',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Gunakan payload berikut untuk menguji notifikasi via Firebase Console (Cloud Messaging) atau FCM HTTP v1 API:',
                          style: TextStyle(
                              fontSize: 12, color: AppColors.textSecondary),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A237E),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: SelectableText(
                            _jsonPayloadExample,
                            style: const TextStyle(
                              fontSize: 11,
                              fontFamily: 'monospace',
                              color: Color(0xFF80DEEA),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          '⚠ Ganti <YOUR_FCM_TOKEN> dengan token di atas. Gunakan endpoint:\nhttps://fcm.googleapis.com/v1/projects/itenglishlearn-app/messages:send',
                          style: TextStyle(
                              fontSize: 11, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Firebase Console Instructions
                  _SectionCard(
                    title: '🔥 Via Firebase Console',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        _Step(
                          number: '1',
                          text:
                              'Buka Firebase Console → Cloud Messaging → Send your first message',
                        ),
                        _Step(
                          number: '2',
                          text:
                              'Isi Notification title dan Notification text',
                        ),
                        _Step(
                          number: '3',
                          text:
                              'Pilih target: "Device" → paste FCM Token di atas',
                        ),
                        _Step(
                          number: '4',
                          text:
                              'Klik Send message dan periksa notifikasi di perangkat',
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Konstanta payload JSON ───────────────────────────────────────────────────

const String _jsonPayloadExample = '''{
  "message": {
    "token": "<YOUR_FCM_TOKEN>",
    "notification": {
      "title": "ITEnglishLearn 📚",
      "body": "Waktunya belajar vocabulary baru!"
    },
    "data": {
      "route": "/vocabulary",
      "type": "learning_reminder"
    },
    "android": {
      "notification": {
        "channel_id": "it_english_high_importance",
        "priority": "HIGH",
        "sound": "default"
      }
    }
  }
}''';

// ─── Widget helpers ───────────────────────────────────────────────────────────

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 14,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String description;
  final Color color;
  const _StatusRow({
    required this.icon,
    required this.label,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: color)),
              Text(description,
                  style: const TextStyle(
                      fontSize: 11, color: AppColors.textSecondary)),
            ],
          ),
        ),
        Icon(Icons.check_circle, color: color, size: 18),
      ],
    );
  }
}

class _Step extends StatelessWidget {
  final String number;
  final String text;
  const _Step({required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(number,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text,
                style: const TextStyle(
                    fontSize: 12, color: AppColors.textSecondary)),
          ),
        ],
      ),
    );
  }
}
