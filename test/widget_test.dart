import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_ai/main.dart';
import 'package:nexus_ai/models/agent.dart';

void main() {
  testWidgets('App opens on dashboard', (tester) async {
    await tester.pumpWidget(const NexusAIApp());
    await tester.pump();

    expect(find.text('İyi akşamlar,'), findsOneWidget);
    expect(find.text('Yeni görev başlat'), findsOneWidget);
  });

  testWidgets('Bottom navigation opens agents screen', (tester) async {
    await tester.pumpWidget(const NexusAIApp());
    await tester.tap(find.text('Ajanlar'));
    await tester.pumpAndSettle();

    expect(find.text('Ajanlar'), findsWidgets);
    expect(find.text('Research'), findsOneWidget);
  });

  test('Agent status enum covers expected states', () {
    expect(AgentStatus.values, contains(AgentStatus.running));
    expect(AgentStatus.values, contains(AgentStatus.idle));
    expect(AgentStatus.values, contains(AgentStatus.error));
  });
}
