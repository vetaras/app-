import 'package:flutter/material.dart';

void main() {
  runApp(const FormularioMensagemApp());
}

class FormularioMensagemApp extends StatelessWidget {
  const FormularioMensagemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Formulário de Mensagem',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const TelaMensagem(),
    );
  }
}

class TelaMensagem extends StatefulWidget {
  const TelaMensagem({super.key});

  @override
  State<TelaMensagem> createState() => _TelaMensagemState();
}

class _TelaMensagemState extends State<TelaMensagem> {
  final TextEditingController _controlador = TextEditingController();
  String _mensagemEnviada = '';

  void _enviarMensagem() {
    final texto = _controlador.text.trim();
    if (texto.isEmpty) return;

    setState(() {
      _mensagemEnviada = texto;
      _controlador.clear();
    });
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulário de Mensagem'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'Digite sua mensagem',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controlador,
            minLines: 1,
            maxLines: 4,
            textInputAction: TextInputAction.send,
            onSubmitted: (_) => _enviarMensagem(),
            decoration: const InputDecoration(
              labelText: 'Mensagem',
              hintText: 'Escreva aqui...',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.message_outlined),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _enviarMensagem,
              icon: const Icon(Icons.send),
              label: const Text('Enviar mensagem'),
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            'Mensagem enviada:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                _mensagemEnviada.isEmpty
                    ? 'Sua mensagem aparecerá aqui.'
                    : _mensagemEnviada,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
