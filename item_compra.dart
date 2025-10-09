import 'produto.dart';

class ItemCompra {
  Produto produto;
  int quantidade;

  ItemCompra(this.produto, this.quantidade);

  double get valorTotal => produto.valorUnitario * quantidade;

  @override
  String toString() {
    return '${produto.nome} - Quantidade: $quantidade - Total: R\$ ${valorTotal.toStringAsFixed(2)}';
  }
}
