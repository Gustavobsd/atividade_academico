import 'package:flutter_test/flutter_test.dart';
import 'package:lista_estudos_aula10/main.dart';

void main() {
  testWidgets('shows the empty study sessions screen', (tester) async {
    await tester.pumpWidget(const SessaoApp());

    expect(find.text('Minhas sessões'), findsOneWidget);
    expect(find.text('Sessões nesta execução: 0'), findsOneWidget);
    expect(
      find.text('Nenhuma sessão. Toque em Cadastrar para começar.'),
      findsOneWidget,
    );
    expect(find.text('Cadastrar'), findsOneWidget);
  });
}
