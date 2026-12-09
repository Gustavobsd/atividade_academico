# Organizador de Sessões de Estudo

Aplicativo móvel desenvolvido com Flutter para organizar sessões de estudo. O projeto permite registrar um tema, definir a duração da sessão e adicionar observações, oferecendo também recursos para editar e excluir registros.

> Projeto acadêmico desenvolvido para praticar construção de interfaces, formulários, validação de dados e operações de cadastro em Flutter.

## Funcionalidades

- Cadastrar sessões com tema, duração e observação opcional.
- Validar os campos obrigatórios e limitar a duração entre 1 e 240 minutos.
- Consultar a lista de sessões cadastradas durante a execução do aplicativo.
- Editar e excluir sessões, com confirmação antes da exclusão.
- Exibir um estado inicial informativo quando ainda não há sessões.

## Tecnologias

- [Flutter](https://flutter.dev/)
- [Dart](https://dart.dev/)
- Material Design

## Como executar

É necessário ter o [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado e configurado.

```bash
git clone https://github.com/Gustavobsd/atividade_academico.git
cd atividade_academico
flutter pub get
flutter run
```

Para executar a análise estática e os testes:

```bash
flutter analyze
flutter test
```

## Estrutura do projeto

```text
lib/                 Código principal do aplicativo
  main.dart           Interface e lógica das sessões de estudo
test/                Testes de interface e validação
android/, web/,      Plataformas suportadas pelo projeto
windows/
```

## Persistência dos dados

Atualmente, as sessões são mantidas somente em memória. Portanto, os registros são perdidos quando o aplicativo é encerrado ou reiniciado. A persistência local pode ser adicionada como evolução futura do projeto.

## Possíveis evoluções

- Armazenar sessões localmente para mantê-las após reiniciar o aplicativo.
- Adicionar filtros, categorias e acompanhamento do histórico de estudos.
- Incluir capturas de tela e documentação de uso.
