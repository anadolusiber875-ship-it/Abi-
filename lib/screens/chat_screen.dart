import 'package:flutter/material.dart';
import '../services/gemini_service.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class ChatScreen extends StatefulWidget {
  final String agentName;
  const ChatScreen({super.key, this.agentName = 'Gemini'});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();
  final scrollController = ScrollController();
  final messages = <_Message>[
    const _Message(text: 'Merhaba! Size nasıl yardımcı olabilirim?', isUser: false),
  ];
  bool loading = false;

  @override
  void dispose() {
    controller.dispose();
    scrollController.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = controller.text.trim();
    if (text.isEmpty || loading) return;
    setState(() {
      messages.add(_Message(text: text, isUser: true));
      controller.clear();
      loading = true;
    });
    _scrollDown();
    try {
      final response = await GeminiService.instance.sendMessage(
        text,
        agentRole: widget.agentName,
      );
      if (!mounted) return;
      setState(() => messages.add(_Message(text: response, isUser: false)));
    } catch (error) {
      if (!mounted) return;
      setState(() => messages.add(_Message(text: error.toString().replaceFirst('Exception: ', ''), isUser: false)));
    } finally {
      if (mounted) setState(() => loading = false);
      _scrollDown();
    }
  }

  void _scrollDown() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 19)),
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppTheme.purple, Color(0xFF6544B8)]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.auto_awesome_rounded, size: 18),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.agentName, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                const Text('Gemini Flash', style: TextStyle(fontSize: 10, color: AppTheme.green)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ajan seçenekleri hazır'))), icon: const Icon(Icons.more_horiz_rounded)),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: RadialGradient(center: Alignment(0.8, -0.8), radius: 1.2, colors: [Color(0x302E125F), AppTheme.background])),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                itemCount: messages.length + (loading ? 1 : 0),
                itemBuilder: (_, index) {
                  if (loading && index == messages.length) {
                    return const Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(8, 8, 80, 8),
                        child: GlassCard(padding: EdgeInsets.all(14), child: Text('Düşünüyor...', style: TextStyle(color: Colors.white54))),
                      ),
                    );
                  }
                  final message = messages[index];
                  return Align(
                    alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 310),
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        gradient: message.isUser
                            ? const LinearGradient(colors: [Color(0xFF8F55E8), Color(0xFF6540B2)])
                            : null,
                        color: message.isUser ? null : Colors.white.withValues(alpha: 0.055),
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(17),
                          topRight: const Radius.circular(17),
                          bottomLeft: Radius.circular(message.isUser ? 17 : 5),
                          bottomRight: Radius.circular(message.isUser ? 5 : 17),
                        ),
                        border: message.isUser ? null : Border.all(color: Colors.white.withValues(alpha: 0.07)),
                      ),
                      child: Text(message.text, style: const TextStyle(fontSize: 14, height: 1.38)),
                    ),
                  );
                },
              ),
            ),
            SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                decoration: BoxDecoration(
                  color: const Color(0xFF0D0A12),
                  border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.07))),
                ),
                child: Row(
                  children: [
                    IconButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ek dosya veya görev eklenebilir'))), icon: const Icon(Icons.add_rounded, color: Colors.white54)),
                    Expanded(
                      child: TextField(
                        controller: controller,
                        minLines: 1,
                        maxLines: 4,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => _send(),
                        decoration: const InputDecoration(
                          hintText: 'Mesaj yaz...',
                          contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(colors: [AppTheme.purple, Color(0xFF6544B8)]),
                      ),
                      child: IconButton(onPressed: _send, icon: const Icon(Icons.arrow_upward_rounded, size: 20)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Message {
  final String text;
  final bool isUser;
  const _Message({required this.text, required this.isUser});
}
