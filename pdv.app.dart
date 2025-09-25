import 'dart.io';
import 'produto.dart';
import 'item_compra.dart';
import 'carrinho_compra.dart';

class PDVapp{
    carrinho_compra carrinho = carrinho_compra ();
    void iniciar (){
        print('\n== SISTEMA DE PDV\n');
        print('Bem Vindo ao sistema!');

        bool continuar =true;

        while (continuar){
            print('Deseja adicionar um produto ao carrinho? (S/N)');
            String resposta = stdin.readLineSync ()? .toUpperCase() ?? 'n'

            if (resposta == 'S'){
                ItemCompra item = lerDadosCompras ();
                carrinho.adicionaritem (item);
                print ('\nProduto adicionado com Sucesso!');
            }else {
                continuar = false;
        
            }
        }

        if(carrinho.estaVazio()){
            print('\nNenhum produto foi adicionado ao carrinho.');
            print('\nObrigado por usar o sistema PDV.');
        } else {
            exibirResuldado();

        }
        ItemCompra lerDadosProdutos(){
            print('\n-- Adicionar Produto--');
            print('\nNome do Produto:');
            String nome = stdin.readLineSync()? .toUpperCase() ?? '';
            
            double valor = 0;
            bool valorValido = false;

            while(!valorValido){
                print('\nValor unitário:');
                string input = stdin.readLineSync() ?? '0';
                valorUnitario = double.parse(input.reaplaceAll(','',''.'));
                if(valorUnitario <= 0){
                    print('\nValor deve ser maior que zero.');

                } else {
                    valorValido = true;
                
                } 
            }
            int quantidade = 0;
            bool quantidadeValida = true;

            while(quantidadeValida){
                print('\nQuantidade:');
                string input = stdin.readLineSync() ?? '0';
                quantidade = int.parse(input);
                if(quantidade <= 0){
                    print('\nErro: A quantidade deve ser maior que zero.');
                } else {
                    quantidadeValida =true;
                
                }
            }
            Produto produto = Produto(nome,valorUnitario);
            return ItemCompra(produto, quantidade);
        }
        
        void exibirResuldado(){
            double total = carrinho.calcularTotal();
            double desconto = carrinho.calcularDesconto();
            double valorFinal = carrinho.calcularvalorFinal();

            print('\n--RESUMO DA COMPRA==');
            print('\nItens do carrinho');

            for(int i = 0; i < carrinho.itens.length;i++){
                print('${1+1}, $(carrinho.itens[1]})');

            }
            print('\nTotal de itens: ${carrinho.quantidadeitens()}');
            print('\nValor total: R\S ${total.toStringAsFixed(2)}');

            if (desconto > 0){
                print('\nDesconto (10%): R\S ${desconto.toStringAsFixed(2)}');
            } else {
                print('\nDesconto: R\S 0.00');

            }   
            print('\nValor final: R\S ${valorFinal.toStringAsFixed(2)}');
            print('\nObrigado por utilizar o sistema PDV'); 
            }
        }

    }
}