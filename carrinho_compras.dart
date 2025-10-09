import 'item_compra.dart';

class CarrinhoCompra {
  List<ItemCompra> itens = [];

  void adicionarItem(ItemCompra item) {
    itens.add(item);
  }

  bool estaVazio() => itens.isEmpty;

  double calcularTotal() {
    return itens.fold(0, (total, item) => total + item.valorTotal);
  }

  double calcularDesconto() {
    double total = calcularTotal();
    return total > 100 ? total * 0.1 : 0;
  }

  double calcularValorFinal() {
    return calcularTotal() - calcularDesconto();
  }

  int quantidadeItens() {
    return itens.length;
  }
}
