import 'package:flutter/material.dart';
import 'package:ecocircuito/model/dispositivo.dart';
import 'package:ecocircuito/view/cadastrar.dart';
import 'package:ecocircuito/view/conteudo.dart';
import 'package:ecocircuito/view/dispositivos.dart';
import 'package:ecocircuito/view/mapa.dart';

// Agora é StatefulWidget para atualizar os contadores
// quando voltamos de outra tela (ex: depois de cadastrar um aparelho)
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Abre uma tela e, quando ela fechar, redesenha a Home com os números novos
  Future<void> abrirTela(Widget tela) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => tela),
    );
    if (!mounted) return;
    setState(() {});
  }

  // Número grande + legenda do card "Impacto até agora"
  Widget contador(String numero, String rotulo) {
    return Column(
      children: [
        Text(
          numero,
          style: const TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(rotulo),
      ],
    );
  }

  // Card de opção do menu (Cadastrar, Ver dispositivos e Conteúdo)
  Widget botaoMenu({
    required IconData icone,
    required String titulo,
    required String subtitulo,
    required VoidCallback aoTocar,
  }) {
    return InkWell(
      onTap: aoTocar,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: Colors.green,
              child: Icon(
                icone,
                color: Colors.white,
                size: 30,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitulo,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Contadores calculados a partir da lista compartilhada
    int cadastrados = Dispositivo.lista.length;
    int recuperados = Dispositivo.contarPorEstado(Dispositivo.reuso);
    int descartados = Dispositivo.contarPorEstado(Dispositivo.descartado);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        // Scroll para a tela não estourar em celulares menores
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              const Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Olá, Beatriz!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Que bom ter você por aqui.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.notifications),
                    iconSize: 30,
                    onPressed: () {
                      // Notificações ainda não implementadas (planejado)
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Impacto até agora',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        contador('$cadastrados', 'Cadastrados'),
                        Container(
                          height: 60,
                          width: 2,
                          color: Colors.green,
                        ),
                        contador('$recuperados', 'Recuperados'),
                        Container(
                          height: 60,
                          width: 2,
                          color: Colors.green,
                        ),
                        contador('$descartados', 'Descartados'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'O que você deseja fazer?',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              botaoMenu(
                icone: Icons.add,
                titulo: 'Cadastrar dispositivo',
                subtitulo: 'Adicione um novo dispositivo',
                aoTocar: () => abrirTela(const Cadastrar()),
              ),
              const SizedBox(height: 15),
              botaoMenu(
                icone: Icons.list,
                titulo: 'Ver dispositivos',
                subtitulo: 'Acompanhe seus dispositivos cadastrados',
                aoTocar: () => abrirTela(const Dispositivos()),
              ),
              const SizedBox(height: 15),
              botaoMenu(
                icone: Icons.library_books_rounded,
                titulo: 'Conteúdo educativo',
                subtitulo: 'Guias e tutoriais para te ajudar',
                aoTocar: () => abrirTela(const ConteudoOffline()),
              ),
              const SizedBox(height: 15),
              // Card azul de Pontos de coleta (agora abre a tela de pontos)
              InkWell(
                onTap: () => abrirTela(const Maps()),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.blue[50],
                  ),
                  child: const Row(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.blueAccent,
                        child: Icon(
                          Icons.location_on,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pontos de coleta',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Encontre locais para descarte de dispositivos eletrônicos',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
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
    );
  }
}
