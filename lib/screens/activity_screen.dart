import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.check_circle_rounded, AppTheme.green, 'Görev tamamlandı', 'Pazar analizi raporu başarıyla oluşturuldu', '2 dk önce'),
      (Icons.smart_toy_rounded, AppTheme.purple, 'Ajan çalışmaya başladı', 'Content Agent yeni görev aldı', '8 dk önce'),
      (Icons.route_rounded, AppTheme.cyan, 'Akış tetiklendi', 'Destek akışı 42 bileti işledi', '18 dk önce'),
      (Icons.warning_amber_rounded, AppTheme.red, 'Yeniden deneme gerekli', 'Data Agent dış veri kaynağına erişemedi', '31 dk önce'),
      (Icons.person_add_alt_1_rounded, AppTheme.purpleLight, 'Ekip üyesi eklendi', 'Yeni operator çalışma alanına katıldı', '1 sa önce'),
    ];

    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF100A19), AppTheme.background])),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 14, 20, 18),
              child: Text('Aktivite', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, index) {
                  final item = items[index];
                  return GlassCard(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(color: item.$2.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(13)),
                          child: Icon(item.$1, color: item.$2, size: 21),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.$3, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 5),
                              Text(item.$4, style: const TextStyle(fontSize: 12, color: Colors.white54)),
                              const SizedBox(height: 7),
                              Text(item.$5, style: const TextStyle(fontSize: 10, color: Colors.white38)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
