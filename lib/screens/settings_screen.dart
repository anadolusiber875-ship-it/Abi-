import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../services/gemini_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notifications = true;
  bool autoRun = true;
  late final TextEditingController keyController;

  @override
  void initState() {
    super.initState();
    keyController = TextEditingController(text: GeminiService.instance.apiKey);
  }

  @override
  void dispose() {
    GeminiService.instance.apiKey = keyController.text;
    keyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF100A19), AppTheme.background])),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          children: [
            const Text('Profil ve ayarlar', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
            const SizedBox(height: 20),
            GlassCard(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: [AppTheme.purple, Color(0xFF6544B8)]),
                    ),
                    child: const Icon(Icons.person_rounded, size: 28),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Emre Yılmaz', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                        SizedBox(height: 4),
                        Text('Professional plan', style: TextStyle(color: AppTheme.purpleLight, fontSize: 12)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded, color: Colors.white38),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('Gemini bağlantısı', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
            const SizedBox(height: 10),
            GlassCard(
              child: TextField(
                controller: keyController,
                obscureText: true,
                onChanged: (value) => GeminiService.instance.apiKey = value,
                decoration: const InputDecoration(
                  hintText: 'API anahtarı',
                  prefixIcon: Icon(Icons.key_rounded, color: Colors.white38),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Tercihler', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
            const SizedBox(height: 10),
            GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              child: Column(
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Bildirimler', style: TextStyle(fontSize: 14)),
                    subtitle: const Text('Görev ve ajan güncellemeleri', style: TextStyle(fontSize: 11, color: Colors.white38)),
                    activeThumbColor: AppTheme.purpleLight,
                    value: notifications,
                    onChanged: (value) => setState(() => notifications = value),
                  ),
                  Divider(color: Colors.white.withValues(alpha: 0.07)),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Otomatik çalıştırma', style: TextStyle(fontSize: 14)),
                    subtitle: const Text('Yeni görevleri hemen başlat', style: TextStyle(fontSize: 11, color: Colors.white38)),
                    activeThumbColor: AppTheme.purpleLight,
                    value: autoRun,
                    onChanged: (value) => setState(() => autoRun = value),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _SettingsTile(icon: Icons.shield_outlined, title: 'Güvenlik', onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Güvenlik ayarları aktif')))),
            const SizedBox(height: 10),
            _SettingsTile(icon: Icons.help_outline_rounded, title: 'Yardım merkezi', onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Yardım merkezi yakında')))),
          ],
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _SettingsTile({required this.icon, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.purpleLight, size: 21),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700))),
          const Icon(Icons.chevron_right_rounded, color: Colors.white38),
        ],
      ),
    );
  }
}
