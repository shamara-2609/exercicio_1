import 'dart:io';
import 'produto.dart';
import 'item_compra.dart';
import 'carrinho_compras.dart';

class PDVApp {
  final CarrinhoCompra carrinho = CarrinhoCompra();

  void iniciar() {
    print('\n== SISTEMA DE PDV ==\n');
    print('Bem-vindo ao sistema!');

    while (true) {
      print('\nDeseja adicionar um produto ao carrinho? (S/N)');
      String resposta = stdin.readLineSync()?.trim().toUpperCase() ?? 'N';

      if (resposta == 'S') {
        ItemCompra item = lerDadosProduto();
        carrinho.adicionarItem(item);
        print('Produto adicionado com sucesso!');
      } else if (resposta == 'N') {
        break;
      } else {
        print('Resposta inválida! Por favor, digite S ou N.');
      }
    }

    if (carrinho.estaVazio()) {
      print('\nNenhum produto foi adicionado ao carrinho.');
      print('Obrigado por usar o sistema PDV.');
    } else {
      exibirResumoCompra();
    }
  }

  ItemCompra lerDadosProduto() {
    print('\n-- Adicionar Produto --');

    print('Nome do Produto:');
    String nome = stdin.readLineSync()?.trim() ?? '';
    nome = nome.toUpperCase();

    double valorUnitario = lerDoublePositivo('Valor unitário:');
    int quantidade = lerIntPositivo('Quantidade:');

    Produto produto = Produto(nome, valorUnitario);
    return ItemCompra(produto, quantidade);
  }

  double lerDoublePositivo(String mensagem) {
    while (true) {
      print(mensagem);
      String input = stdin.readLineSync()?.replaceAll(',', '.').trim() ?? '';

      try {
        double valor = double.parse(input);
        if (valor > 0) {
          return valor;
        } else {
          print('O valor deve ser maior que zero.');
        }
      } catch (_) {
        print('Entrada inválida. Digite um número válido.');
      }
    }
  }

  int lerIntPositivo(String mensagem) {
    while (true) {
      print(mensagem);
      String input = stdin.readLineSync()?.trim() ?? '';

      try {
        int valor = int.parse(input);
        if (valor > 0) {
          return valor;
        } else {
          print('A quantidade deve ser maior que zero.');
        }
      } catch (_) {
        print('Entrada inválida. Digite um número válido.');
      }
    }
  }

  void exibirResumoCompra() {
    double total = carrinho.calcularTotal();
    double desconto = carrinho.calcularDesconto();
    double valorFinal = carrinho.calcularValorFinal();

    print('\n-- RESUMO DA COMPRA --');
    print('Itens do carrinho:');

    for (int i = 0; i < carrinho.itens.length; i++) {
      print('${i + 1}. ${carrinho.itens[i]}');
    }

    print('\nTotal de itens: ${carrinho.quantidadeItens()}');
    print('Valor total: R\$ ${total.toStringAsFixed(2)}');

    print('Desconto (10%): R\$ ${desconto.toStringAsFixed(2)}');
    print('Valor final: R\$ ${valorFinal.toStringAsFixed(2)}');

    print('\nObrigado por utilizar o sistema PDV!');
  }
}
