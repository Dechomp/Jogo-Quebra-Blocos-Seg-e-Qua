/*
Agora queremos criar um contador para os blocos quebrados, mas como
Já sabemos a quantidade exata de blocos, iremos contar a quantidade de blocos
Futuramente, caso queira criar a quantdade exata idependente da quantidade
E só usar a lógica do contador de quantVidas
Ou seja, apenas criaremos os blocos, e quando todos forem destruidos
Iremos recrialos
*/

//E agora, toda vez que um bloco for destruido, ele diminuirá em 1
//A quantBlocos 

//Mesma teoria de criação das váriaveis globais
if ! variable_global_exists("posicaoCerta"){
	global.posicaoCerta = false
}

/*
Inicio dos poderes

Vamos estipular um valor de cada poder, por enquanto
Vamos utilizar a randomização com os números de 1 a 14
Sendo entre 13 e 14, será um bloco com bola

Para aleatorizar, usaremos a função irandom_range()
Descrição:
function irandom_range(n1: Real, n2: Real) -> Real
This function is similar to random_range() only with
integer values as the input.
n1 The low end of the range from which the random
number will be selected.
n2 The high end of the range from which the random
number will be selected.

Função irandom_range(n1 : valor Real, n2: valor Real) retorno valor Real
Esta função é similar ao random_range(), mas apenas com valores
inteiros
n1: O menor valor do intervalo de que você deseja randomizar
n2: O maior valor do intervalo de que você deseja randomizar

E caso tire o valor desejado, iremos transformar o sprite no sprite
Que tenha a bola
*/

tipoBloco = irandom_range(1, 15)

if tipoBloco == 14{
	sprite_index = sprBlocoBola
}

//Só vira um bloco com vida, quando a vida do player está abaixo de 3
if tipoBloco == 15 and global.vidas < 3{
	sprite_index = sprBlocoVida
}