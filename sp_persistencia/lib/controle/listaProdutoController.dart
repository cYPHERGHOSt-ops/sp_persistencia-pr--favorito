import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../modelo/classes/produto.dart';

class ListaProdutoController {
  // chave usada para salvar no celular
  static const String chaveProdutos = "produtos";

  // ============================
  // SALVAR LISTA
  // ============================

  static Future<void> salvarProdutos(List<Produto> produtos) async {
    final prefs = await SharedPreferences.getInstance();

    String dados = Produto.encode(produtos);

    await prefs.setString(chaveProdutos, dados);
  }

  // ============================
  // LISTAR PRODUTOS
  // ============================

  static Future<List<Produto>> listarProdutos() async {
    final prefs = await SharedPreferences.getInstance();

    String? dados = prefs.getString(chaveProdutos);

    if (dados == null) {
      return [];
    }

    return Produto.decode(dados);
  }

  // ============================
  // INSERIR PRODUTO
  // ============================

  static Future<void> inserirProduto(int id, String nome, double preco) async {
    List<Produto> produtos = await listarProdutos();

    Produto novo = Produto(id: id, nome: nome, preco: preco);

    produtos.add(novo);

    await salvarProdutos(produtos);
  }

  // ============================
  // DELETAR PRODUTO
  // ============================

  static Future<void> deletarProduto(int id) async {
    List<Produto> produtos = await listarProdutos();

    produtos.removeWhere((produto) => produto.id == id);

    await salvarProdutos(produtos);
  }

  // ============================
  // ATUALIZAR PRODUTO
  // ============================

  static Future<void> atualizarProduto(
    int id,
    String nome,
    double preco,
  ) async {
    List<Produto> produtos = await listarProdutos();

    int indice = produtos.indexWhere((produto) => produto.id == id);

    if (indice != -1) {
      produtos[indice].nome = nome;

      produtos[indice].preco = preco;

      await salvarProdutos(produtos);
    }
  }

  // ============================
  // FAVORITAR PRODUTO
  // ============================

  static Future<void> favoritarProduto(int id) async {
    List<Produto> produtos = await listarProdutos();

    Produto produto = produtos.firstWhere((p) => p.id == id);

    produto.alterarFavorito();

    await salvarProdutos(produtos);
  }
}
