import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import 'chat_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0.9, -0.8),
          radius: 1.1,
          colors: [Color(0x332E125F), AppTheme.background],
        ),
      ),
      child: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('İyi akşamlar,', style: TextStyle(color: Colors.white54)),
                          const SizedBox(height: 3),
                          const Text('Emre', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
                        ],
                      ),
                    ),
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(colors: [AppTheme.purple, Color(0xFF6544B8)]),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: const Icon(Icons.person_outline_rounded),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
              sliver: SliverToBoxAdapter(
                child: GlassCard(
                  padding: const EdgeInsets.all(18),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatScreen())),
                  child: Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFFA978FF), Color(0xFF6040C8)],
                          ),
                          boxShadow: [
                            BoxShadow(color: AppTheme.purple.withValues(alpha: 0.28), blurRadius: 18),
                          ],
                        ),
                        child: const Icon(Icons.auto_awesome_rounded, size: 27),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Yeni görev başlat', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                            SizedBox(height: 5),
                            Text('Gemini ajanına talimat ver', style: TextStyle(color: Colors.white54, fontSize: 13)),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.white38),
                    ],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        icon: Icons.bolt_rounded,
                        color: AppTheme.purpleLight,
                        value: '12',
                        label: 'Aktif ajan',
                        trend: '+2',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatCard(
                        icon: Icons.check_circle_outline_rounded,
                        color: AppTheme.green,
                        value: '98%',
                        label: 'Başarı oranı',
                        trend: '+4.2%',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
              sliver: SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Hızlı işlemler', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                    Text('Tümünü gör', style: TextStyle(color: AppTheme.purpleLight, fontSize: 12)),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _QuickAction(icon: Icons.add_rounded, label: 'Ajan ekle', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatScreen(agentName: 'Yeni Ajan')))),
                    _QuickAction(icon: Icons.route_rounded, label: 'Akış kur', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatScreen(agentName: 'Akış Kurucu')))),
                    _QuickAction(icon: Icons.search_rounded, label: 'Araştır', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatScreen(agentName: 'Research')))),
                    _QuickAction(icon: Icons.groups_rounded, label: 'Takım', onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Takım modülü açıldı')))),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
              sliver: SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Aktif görevler', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                    Text('3 görev', style: TextStyle(color: Colors.white38, fontSize: 12)),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
              sliver: SliverList.separated(
                itemCount: 3,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, index) => _TaskTile(index: index),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String value;
  final String label;
  final String trend;

  const _StatCard({required this.icon, required this.color, required this.value, required this.label, required this.trend});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color, size: 21),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.green.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(trend, style: const TextStyle(color: AppTheme.green, fontSize: 10, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 13),
          Text(value, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
          const SizedBox(height: 3),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.white54)),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickAction({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 74,
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.055),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            ),
            child: IconButton(onPressed: onTap, icon: Icon(icon, color: AppTheme.purpleLight)),
          ),
          const SizedBox(height: 8),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: Colors.white70)),
        ],
      ),
    );
  }
}

class _TaskTile extends StatelessWidget {
  final int index;
  const _TaskTile({required this.index});

  @override
  Widget build(BuildContext context) {
    const titles = ['Pazar analizi raporu', 'Müşteri biletlerini sınıflandır', 'Haftalık içerik planı'];
    const agents = ['Research Agent', 'Support Agent', 'Content Agent'];
    const colors = [AppTheme.cyan, AppTheme.green, AppTheme.purple];
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 42,
                height: 42,
                child: CircularProgressIndicator(
                  value: (index + 2) / 4,
                  strokeWidth: 3,
                  backgroundColor: Colors.white10,
                  valueColor: AlwaysStoppedAnimation(colors[index]),
                ),
              ),
              Text('${((index + 2) * 25)}%', style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titles[index], style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                const SizedBox(height: 5),
                Text(agents[index], style: const TextStyle(fontSize: 11, color: Colors.white38)),
              ],
            ),
          ),
          const Icon(Icons.more_horiz_rounded, color: Colors.white38),
        ],
      ),
    );
  }
}
