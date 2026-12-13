// Modelo simples de um aparelho cadastrado no app
class Dispositivo {
  // Estados possíveis (usados na lista, nos cards e nos contadores da Home)
  static const String reuso = 'Reuso';
  static const String emReparo = 'Em reparo';
  static const String descartado = 'Descartado';

  final String tipo;
  final String marca;
  final String modelo;
  final String estado;
  final DateTime dataCadastro;

  Dispositivo({
    required this.tipo,
    required this.marca,
    required this.modelo,
    required this.estado,
    required this.dataCadastro,
  });

  // Data no formato dd/mm/aaaa (sem precisar de pacote extra)
  String get dataFormatada {
    String dia = dataCadastro.day.toString().padLeft(2, '0');
    String mes = dataCadastro.month.toString().padLeft(2, '0');
    return '$dia/$mes/${dataCadastro.year}';
  }

  // Lista compartilhada entre as telas (fica só na memória:
  // ao fechar o app, os cadastros novos somem)
  static final List<Dispositivo> lista = [
    Dispositivo(
      tipo: 'Celular',
      marca: 'Samsung',
      modelo: 'Galaxy A10',
      estado: reuso,
      dataCadastro: DateTime(2026, 5, 12),
    ),
    Dispositivo(
      tipo: 'Notebook',
      marca: 'Dell',
      modelo: 'Inspiron 15',
      estado: emReparo,
      dataCadastro: DateTime(2026, 5, 10),
    ),
    Dispositivo(
      tipo: 'Tablet',
      marca: 'Multilaser',
      modelo: 'M7',
      estado: descartado,
      dataCadastro: DateTime(2026, 5, 8),
    ),
    Dispositivo(
      tipo: 'Celular',
      marca: 'Motorola',
      modelo: 'Moto G7',
      estado: emReparo,
      dataCadastro: DateTime(2026, 5, 6),
    ),
  ];

  // Conta quantos aparelhos da lista estão em determinado estado
  static int contarPorEstado(String estado) {
    int total = 0;
    for (Dispositivo d in lista) {
      if (d.estado == estado) {
        total++;
      }
    }
    return total;
  }
}
