import 'dart:convert';

class Produto {
  final int id;
  String nome;
  double preco;
  bool favorito;

  Produto({
    required this.id,
    required this.nome,
    required this.preco,
    this.favorito = false,
  });

  Map<String, dynamic> toMap() {
    return {'id': id, 'nome': nome, 'preco': preco, 'favorito': favorito};
  }

  factory Produto.fromMap(Map<String, dynamic> map) {
    return Produto(
      id: map['id'] ?? 0,

      nome: map['nome'] ?? '',

      preco: (map['preco'] ?? 0).toDouble(),

      favorito: map['favorito'] ?? false,
    );
  }

  void alterarFavorito() {
    favorito = !favorito;
  }

  static String encode(List<Produto> produtos) =>
      json.encode(produtos.map((p) => p.toMap()).toList());

  static List<Produto> decode(String jsonString) =>
      (json.decode(jsonString) as List)
          .map((item) => Produto.fromMap(item))
          .toList();
}
