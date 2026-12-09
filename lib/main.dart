import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const SessaoApp());
}

class SessaoApp extends StatelessWidget {
  const SessaoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TelaInicio(),
    );
  }
}

// Cada sessão é um Map com id, tema, minutos e observacao.
class TelaInicio extends StatefulWidget {
  const TelaInicio({super.key});

  @override
  State<TelaInicio> createState() => _TelaInicioState();
}

class _TelaInicioState extends State<TelaInicio> {
  // A coleção existe somente na memória durante esta execução.
  final List<Map<String, Object>> _sessoes = [];
  int _proximoId = 1;

  String resumoSessao() {
    return 'Sessões nesta execução: ${_sessoes.length}';
  }

  Future<void> abrirFormulario({Map<String, Object>? sessao}) async {
    final resultado = await Navigator.push<Map<String, Object>>(
      context,
      MaterialPageRoute<Map<String, Object>>(
        builder: (context) => TelaFormulario(sessao: sessao),
      ),
    );

    if (!mounted || resultado == null) {
      return;
    }

    if (sessao == null) {
      setState(() {
        _sessoes.add(<String, Object>{
          'id': _proximoId,
          'tema': resultado['tema'] as String,
          'minutos': resultado['minutos'] as int,
          'observacao': resultado['observacao'] as String,
        });
        _proximoId++;
      });
    } else {
      final index = _sessoes.indexWhere((item) => item['id'] == sessao['id']);

      if (index == -1) {
        return;
      }

      setState(() {
        _sessoes[index] = resultado;
      });
    }
  }

  Future<void> excluirSessao(Map<String, Object> sessao) async {
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Excluir sessão?'),
        content: Text('Excluir "${sessao['tema']}" (ID ${sessao['id']})?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop<bool>(dialogContext, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop<bool>(dialogContext, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (!mounted || confirmou != true) {
      return;
    }

    setState(() {
      _sessoes.removeWhere((item) => item['id'] == sessao['id']);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Minhas sessões')),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(resumoSessao()),
            ),
            Expanded(
              child: _sessoes.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text(
                          'Nenhuma sessão. Toque em Cadastrar para começar.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _sessoes.length,
                      itemBuilder: (context, index) {
                        final sessao = _sessoes[index];

                        return Card(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                ListTile(
                                  leading: CircleAvatar(
                                    child: Text('${sessao['id']}'),
                                  ),
                                  title: Text(sessao['tema'] as String),
                                  subtitle: Text(
                                    '${sessao['minutos']} minutos\n'
                                    '${(sessao['observacao'] as String).isEmpty ? 'Sem observação' : sessao['observacao']}',
                                  ),
                                ),
                                Wrap(
                                  spacing: 12,
                                  runSpacing: 8,
                                  alignment: WrapAlignment.end,
                                  children: [
                                    TextButton.icon(
                                      onPressed: () =>
                                          abrirFormulario(sessao: sessao),
                                      icon: const Icon(Icons.edit_outlined),
                                      label: const Text('Editar'),
                                    ),
                                    TextButton.icon(
                                      onPressed: () => excluirSessao(sessao),
                                      icon: const Icon(Icons.delete_outline),
                                      label: const Text('Excluir'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => abrirFormulario(),
        tooltip: 'Nova sessão',
        icon: const Icon(Icons.add),
        label: const Text('Cadastrar'),
      ),
    );
  }
}

class TelaFormulario extends StatefulWidget {
  final Map<String, Object>? sessao;

  const TelaFormulario({super.key, this.sessao});

  @override
  State<TelaFormulario> createState() => _TelaFormularioState();
}

class _TelaFormularioState extends State<TelaFormulario> {
  final _formKey = GlobalKey<FormState>();
  final _temaController = TextEditingController();
  final _minutosController = TextEditingController();
  final _observacaoController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final sessao = widget.sessao;
    if (sessao != null) {
      _temaController.text = sessao['tema'] as String;
      _minutosController.text = (sessao['minutos'] as int).toString();
      _observacaoController.text = sessao['observacao'] as String;
    }
  }

  @override
  void dispose() {
    _temaController.dispose();
    _minutosController.dispose();
    _observacaoController.dispose();
    super.dispose();
  }

  void confirmar() {
    final valido = _formKey.currentState?.validate() ?? false;
    if (!valido) {
      return;
    }

    final minutos = int.tryParse(_minutosController.text.trim());
    if (minutos == null || minutos < 1 || minutos > 240) {
      return;
    }

    final novaSessao = <String, Object>{
      'id': widget.sessao?['id'] ?? 0,
      'tema': _temaController.text.trim(),
      'minutos': minutos,
      'observacao': _observacaoController.text.trim(),
    };

    Navigator.pop<Map<String, Object>>(context, novaSessao);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.sessao == null ? 'Nova sessão' : 'Editar sessão'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Planeje uma sessão de estudo.'),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _temaController,
                  textCapitalization: TextCapitalization.sentences,
                  validator: (value) {
                    final tema = (value ?? '').trim();
                    if (tema.isEmpty) {
                      return 'Informe o tema do estudo.';
                    }
                    if (tema.length < 3) {
                      return 'Use pelo menos 3 caracteres no tema.';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(
                    labelText: 'Tema do estudo',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _minutosController,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    final minutos = int.tryParse((value ?? '').trim());
                    if (value == null || value.trim().isEmpty) {
                      return 'Informe a duração.';
                    }
                    if (minutos == null) {
                      return 'Informe um número inteiro de minutos.';
                    }
                    if (minutos < 1 || minutos > 240) {
                      return 'A duração deve ser de 1 a 240 minutos.';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(
                    labelText: 'Duração em minutos',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _observacaoController,
                  textCapitalization: TextCapitalization.sentences,
                  minLines: 2,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Observação (opcional)',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: confirmar,
                  child: const Text('Confirmar'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
