import 'package:flutter/material.dart';
import 'package:ecocircuito/model/dispositivo.dart';

// Agora é StatefulWidget para guardar o que a pessoa digitou e selecionou
class Cadastrar extends StatefulWidget {
  const Cadastrar({super.key});

  @override
  State<Cadastrar> createState() => _CadastrarState();
}

class _CadastrarState extends State<Cadastrar> {
  // Controllers para ler o texto dos campos
  final TextEditingController marcaController = TextEditingController();
  final TextEditingController modeloController = TextEditingController();

  // Opções do dropdown
  final List<String> tipos = ['Celular', 'Notebook', 'Tablet', 'Outro'];

  // Valores escolhidos (null = ainda não escolheu)
  String? tipoSelecionado;
  String? estadoSelecionado;

  @override
  void dispose() {
    marcaController.dispose();
    modeloController.dispose();
    super.dispose();
  }

  // Valida os campos e adiciona o aparelho à lista compartilhada
  Future<void> finalizar() async {
    String marca = marcaController.text.trim();
    String modelo = modeloController.text.trim();

    // Não deixa cadastrar com campo vazio
    if (tipoSelecionado == null ||
        marca.isEmpty ||
        modelo.isEmpty ||
        estadoSelecionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha todos os campos antes de finalizar.'),
        ),
      );
      return;
    }

    // Insere no começo da lista para aparecer primeiro na tela de Dispositivos
    Dispositivo.lista.insert(
      0,
      Dispositivo(
        tipo: tipoSelecionado!,
        marca: marca,
        modelo: modelo,
        estado: estadoSelecionado!,
        dataCadastro: DateTime.now(),
      ),
    );

    // Espera o aviso ser fechado e depois volta para a tela anterior
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cadastro concluído!'),
        content: const Text(
            'Acesse a aba "Dispositivos" para visualizar a lista de aparelhos cadastrados.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        // Scroll para o teclado não causar erro de overflow
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              const Text(
                'Adicionar dispositivo',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Tipo de dispositivo',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButton<String>(
                  isExpanded: true,
                  underline: const SizedBox(),
                  hint: const Text('Selecione o tipo de dispositivo'),
                  value: tipoSelecionado,
                  items: tipos.map((tipo) {
                    return DropdownMenuItem(
                      value: tipo,
                      child: Text(tipo),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      tipoSelecionado = value;
                    });
                  },
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Marca',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: marcaController,
                decoration: InputDecoration(
                  hintText: 'Ex: Samsung',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Modelo',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: modeloController,
                decoration: InputDecoration(
                  hintText: 'Ex: Galaxy A10',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Estado de conservação',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              estadoCard(
                titulo: 'Funcionado',
                subtitulo: 'Em perfeito estado de funcionamento',
                selecionado: estadoSelecionado == Dispositivo.reuso,
                aoTocar: () {
                  setState(() {
                    estadoSelecionado = Dispositivo.reuso;
                  });
                },
              ),
              const SizedBox(height: 10),
              estadoCard(
                titulo: 'Precisa de reparo',
                subtitulo: 'Precisa de conserto',
                selecionado: estadoSelecionado == Dispositivo.emReparo,
                aoTocar: () {
                  setState(() {
                    estadoSelecionado = Dispositivo.emReparo;
                  });
                },
              ),
              const SizedBox(height: 10),
              estadoCard(
                titulo: 'Sucata/ Irrecuperável',
                subtitulo: 'Não pode ser reparado',
                selecionado: estadoSelecionado == Dispositivo.descartado,
                aoTocar: () {
                  setState(() {
                    estadoSelecionado = Dispositivo.descartado;
                  });
                },
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: finalizar,
                  child: const Text(
                    'Finalizar',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Card de estado: fica verde e com o círculo marcado quando selecionado
Widget estadoCard({
  required String titulo,
  required String subtitulo,
  required bool selecionado,
  required VoidCallback aoTocar,
}) {
  return InkWell(
    onTap: aoTocar,
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(
          color: selecionado ? Colors.green : Colors.grey.shade300,
          width: selecionado ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            selecionado
                ? Icons.radio_button_checked
                : Icons.radio_button_unchecked,
            color: selecionado ? Colors.green : null,
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                subtitulo,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
