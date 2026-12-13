import 'package:flutter/material.dart';

// Tela "Pontos de coleta": por enquanto é uma lista fixa (sem Google Maps)
class Maps extends StatelessWidget {
  const Maps({super.key});

  // Pontos de exemplo (nome, endereço e tipos aceitos).
  // Os dados são fictícios: troque pelos locais reais quando tiver.
  static const List<Map<String, String>> pontos = [
    {
      'nome': 'Ecoponto Central',
      'endereco': 'Rua das Flores, 120 - Centro',
      'tipos': 'Celulares, tablets e baterias',
    },
    {
      'nome': 'Recicla Tech',
      'endereco': 'Av. das Palmeiras, 850 - Jardim América',
      'tipos': 'Notebooks, computadores e periféricos',
    },
    {
      'nome': 'Ponto Verde do Mercado',
      'endereco': 'Rua do Comércio, 45 - Vila Nova',
      'tipos': 'Pilhas, baterias e carregadores',
    },
    {
      'nome': 'Cooperativa EcoVida',
      'endereco': 'Rua Santa Clara, 300 - Bairro Alto',
      'tipos': 'Eletrônicos em geral',
    },
  ];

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
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Pontos de coleta',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Encontre locais para descarte de dispositivos eletrônicos.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 25),
            Expanded(
              child: ListView.builder(
                itemCount: pontos.length,
                itemBuilder: (context, index) {
                  Map<String, String> ponto = pontos[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: pontoCard(
                      nome: ponto['nome']!,
                      endereco: ponto['endereco']!,
                      tipos: ponto['tipos']!,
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

  Widget pontoCard({
    required String nome,
    required String endereco,
    required String tipos,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.blue[50],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 25,
            backgroundColor: Colors.blueAccent,
            child: Icon(
              Icons.location_on,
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
                  nome,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  endereco,
                  style: const TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 4),
                Text(
                  'Aceita: $tipos',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
