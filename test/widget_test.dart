import 'package:flutter/material.dart';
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

  testWidgets('validates required fields and duration limits', (tester) async {
    await tester.pumpWidget(const SessaoApp());
    await tester.tap(find.text('Cadastrar'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Confirmar'));
    await tester.pump();
    expect(find.text('Informe o tema do estudo.'), findsOneWidget);
    expect(find.text('Informe a duração.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Matemática');
    await tester.enterText(find.byType(TextFormField).at(1), '241');
    await tester.tap(find.text('Confirmar'));
    await tester.pump();
    expect(find.text('A duração deve ser de 1 a 240 minutos.'), findsOneWidget);
  });

  testWidgets('creates, edits, confirms deletion, and loses data on restart', (
    tester,
  ) async {
    await tester.pumpWidget(const SessaoApp());
    await tester.tap(find.text('Cadastrar'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'Matemática');
    await tester.enterText(find.byType(TextFormField).at(1), '30');
    await tester.enterText(find.byType(TextFormField).at(2), 'Capítulo 2');
    await tester.tap(find.text('Confirmar'));
    await tester.pumpAndSettle();

    expect(find.text('Matemática'), findsOneWidget);
    expect(find.text('Sessões nesta execução: 1'), findsOneWidget);

    await tester.tap(find.text('Editar'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'História');
    await tester.tap(find.text('Confirmar'));
    await tester.pumpAndSettle();
    expect(find.text('História'), findsOneWidget);
    expect(find.text('Matemática'), findsNothing);

    await tester.tap(find.widgetWithText(TextButton, 'Excluir'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('Cancelar'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('História'), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, 'Excluir'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('Excluir'),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Nenhuma sessão. Toque em Cadastrar para começar.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Cadastrar'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'Física');
    await tester.enterText(find.byType(TextFormField).at(1), '45');
    await tester.tap(find.text('Confirmar'));
    await tester.pumpAndSettle();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(const SessaoApp());
    await tester.pumpAndSettle();
    expect(
      find.text('Nenhuma sessão. Toque em Cadastrar para começar.'),
      findsOneWidget,
    );
  });
}
