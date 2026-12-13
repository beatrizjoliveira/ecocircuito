import 'package:flutter/material.dart';
import 'package:ecocircuito/model/dispositivo.dart';
import 'package:ecocircuito/view/cadastrar.dart';

// Agora é StatefulWidget para atualizar a lista ao voltar do cadastro
class Dispositivos extends StatefulWidget {
  const Dispositivos({super.key});

  @override
  State<Dispositivos> createState() => _DispositivosState();
}

class _DispositivosState extends State<Dispositivos> {
  // Abre o cadastro e, ao voltar, redesenha a lista
  Future<void> abrirCadastro() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Cadastrar()),
    );
    if (!mounted) return;
    setState(() {});
  }

  // Escolhe o ícone de acordo com o tipo do aparelho
  IconData iconePorTipo(String tipo) {
    if (tipo == 'Celular') return Icons.phone_android;
    if (tipo == 'Notebook') return Icons.laptop;
    if (tipo == 'Tablet') return Icons.tablet;
    return Icons.devices_other;
  }

  // Escolhe a cor do status de acordo com o estado
  Color corPorEstado(String estado) {
    if (estado == Dispositivo.reuso) return Colors.green;
    if (estado == Dispositivo.emReparo) return Colors.orange;
    return Colors.red;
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
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: abrirCadastro,
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.phone_android),
            label: 'Dispositivos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Conteúdo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Column(
                children: [
                  Text(
                    'Meus dispositivos',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Acompanhe todos os dispositivos cadastrados.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  filtro(
                    texto: 'Todos',
                    cor: Colors.green,
                    textoCor: Colors.white,
                  ),
                  const SizedBox(width: 10),
                  filtro(
                    texto: 'Reuso',
                    cor: Colors.grey.shade200,
                    textoCor: Colors.black,
                  ),
                  const SizedBox(width: 10),
                  filtro(
                    texto: 'Em reparo',
                    cor: Colors.grey.shade200,
                    textoCor: Colors.black,
                  ),
                  const SizedBox(width: 10),
                  filtro(
                    texto: 'Descartado',
                    cor: Colors.grey.shade200,
                    textoCor: Colors.black,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            // Lista compartilhada (exemplos + cadastrados), com rolagem
            Expanded(
              child: ListView.builder(
                itemCount: Dispositivo.lista.length,
                itemBuilder: (context, index) {
                  Dispositivo d = Dispositivo.lista[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: dispositivoCard(
                      nome: d.tipo,
                      modelo: '${d.marca} ${d.modelo}',
                      status: d.estado,
                      statusColor: corPorEstado(d.estado),
                      data: d.dataFormatada,
                      icone: iconePorTipo(d.tipo),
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

  Widget filtro({
    required String texto,
    required Color cor,
    required Color textoCor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: cor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        texto,
        style: TextStyle(
          color: textoCor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget dispositivoCard({
    required String nome,
    required String modelo,
    required String status,
    required Color statusColor,
    required String data,
    required IconData icone,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                icone,
                size: 45,
                color: Colors.black54,
              ),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nome,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    modelo,
                    style: const TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ],
          ),
          Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                data,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
