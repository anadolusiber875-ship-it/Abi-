import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  String filter = 'Tümü';

  @override
  Widget build(BuildContext context) {
    final tasks = [
      ('Pazar analizi raporu', 'Research', 72, AppTheme.cyan),
      ('Müşteri biletlerini sınıflandır', 'Support', 45, AppTheme.green),
      ('Haftalık içerik planı', 'Content', 28, AppTheme.purple),
      ('Satış verisi temizliği', 'Data', 90, const Color(0xFFFFB86B)),
    ];
    final filtered = filter == 'Tümü'
        ? tasks
        : tasks.where((task) => filter == 'Devam eden' ? task.$3 > 50 : task.$3 <= 50).toList();
    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF100A19), AppTheme.background])),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(20, 14, 20, 14),
              child: Text('Görevler', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  _TaskFilter(label: 'Tümü', selected: filter == 'Tümü', onTap: () => setState(() => filter = 'Tümü')),
                  SizedBox(width: 8),
                  _TaskFilter(label: 'Devam eden', selected: filter == 'Devam eden', onTap: () => setState(() => filter = 'Devam eden')),
                  SizedBox(width: 8),
                  _TaskFilter(label: 'Bekliyor', selected: filter == 'Bekliyor', onTap: () => setState(() => filter = 'Bekliyor')),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, index) {
                  final task = filtered[index];
                  return GlassCard(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text(task.$1, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800))),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                              decoration: BoxDecoration(color: task.$4.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
                              child: Text(task.$2, style: TextStyle(color: task.$4, fontSize: 10, fontWeight: FontWeight.w700)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: task.$3 / 100,
                            minHeight: 5,
                            backgroundColor: Colors.white10,
                            valueColor: AlwaysStoppedAnimation(task.$4),
                          ),
                        ),
                        const SizedBox(height: 9),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('%${task.$3} tamamlandı', style: const TextStyle(color: Colors.white38, fontSize: 11)),
                            Text('${index + 2} dk kaldı', style: const TextStyle(color: Colors.white38, fontSize: 11)),
                          ],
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

class _TaskFilter extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _TaskFilter({required this.label, this.selected = false, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? AppTheme.purple.withValues(alpha: 0.18) : Colors.white.withValues(alpha: 0.045),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: selected ? AppTheme.purple.withValues(alpha: 0.35) : Colors.white10),
        ),
        child: Text(label, style: TextStyle(fontSize: 12, color: selected ? AppTheme.purpleLight : Colors.white54)),
      ),
    );
  }
}
