import 'package:flutter/material.dart';
import '../models/agent.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import 'chat_screen.dart';

class AgentsScreen extends StatefulWidget {
  const AgentsScreen({super.key});

  @override
  State<AgentsScreen> createState() => _AgentsScreenState();
}

class _AgentsScreenState extends State<AgentsScreen> {
  String query = '';
  final agents = const [
      AgentModel(name: 'Research', role: 'Araştırma ajanı', description: 'Web, veri ve içgörü analizi', icon: Icons.travel_explore_rounded, color: AppTheme.cyan, status: AgentStatus.running, tasks: 24, successRate: 98),
      AgentModel(name: 'Content', role: 'İçerik ajanı', description: 'Metin, özet ve sosyal içerik', icon: Icons.edit_note_rounded, color: AppTheme.purple, status: AgentStatus.running, tasks: 18, successRate: 96),
      AgentModel(name: 'Support', role: 'Destek ajanı', description: 'Bilet sınıflandırma ve yanıt', icon: Icons.support_agent_rounded, color: AppTheme.green, status: AgentStatus.idle, tasks: 42, successRate: 99),
      AgentModel(name: 'Data', role: 'Veri ajanı', description: 'ETL, raporlama ve tahmin', icon: Icons.analytics_rounded, color: Color(0xFFFFB86B), status: AgentStatus.error, tasks: 9, successRate: 91),
    ];

  Future<void> _showCreateAgent(BuildContext context) async {
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppTheme.surface,
        title: const Text('Yeni ajan'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Ajan adı'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('İptal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, controller.text.trim()),
            child: const Text('Oluştur'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (!context.mounted || name == null || name.isEmpty) return;
    Navigator.push(context, MaterialPageRoute(builder: (_) => ChatScreen(agentName: name)));
  }

  @override
  Widget build(BuildContext context) {
    final filtered = agents.where((agent) {
      final search = query.toLowerCase();
      return search.isEmpty ||
          agent.name.toLowerCase().contains(search) ||
          agent.role.toLowerCase().contains(search);
    }).toList();
    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF100A19), AppTheme.background])),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
              child: Row(
                children: [
                  const Expanded(child: Text('Ajanlar', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800))),
                  Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [AppTheme.purple, Color(0xFF7049C9)]),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: IconButton(onPressed: () => _showCreateAgent(context), icon: const Icon(Icons.add_rounded)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: TextField(
                onChanged: (value) => setState(() => query = value),
                decoration: const InputDecoration(
                  hintText: 'Ajan ara...',
                  prefixIcon: Icon(Icons.search_rounded, color: Colors.white38),
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, index) {
                  final agent = filtered[index];
                  return GlassCard(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatScreen(agentName: agent.name))),
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: agent.color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(17),
                            border: Border.all(color: agent.color.withValues(alpha: 0.24)),
                          ),
                          child: Icon(agent.icon, color: agent.color),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(agent.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                                  const SizedBox(width: 8),
                                  _StatusDot(status: agent.status),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(agent.role, style: const TextStyle(fontSize: 12, color: Colors.white60)),
                              const SizedBox(height: 7),
                              Text('${agent.tasks} görev  •  %${agent.successRate.toStringAsFixed(0)} başarı', style: const TextStyle(fontSize: 11, color: Colors.white38)),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded, color: Colors.white38),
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

class _StatusDot extends StatelessWidget {
  final AgentStatus status;
  const _StatusDot({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      AgentStatus.running => AppTheme.green,
      AgentStatus.idle => Colors.white38,
      AgentStatus.error => AppTheme.red,
    };
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: color.withValues(alpha: 0.5), blurRadius: 7)],
      ),
    );
  }
}
