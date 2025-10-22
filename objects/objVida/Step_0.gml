if global.isFimJogo{
	exit
}
/*
Agora, quando as vidas que o player tem forem menores ou iguais ao
identifcador, ele contrá como vida usada, caso não, contará como
vida cheia
Exemplo: Caso ela tenha 3 vidas
A primeira instancia do objVida está cheia pois 3 não é
menor ou igual ao identificadorVida, pois ele armazena 1

A segunda instancia também ficará cheia, pois o identificadorVida 
dela é 2, ou seja, não maior ou igual a 3

Mas a terceira vida estará vazia, pois ela sim armazena 3
que por sua vez, é maior ou igual a 3

E caso passe de 3 vidas, a primeira vida continuará cheia

Como no nosso jogo usaremos apenas 3 vidas, não precisaremos
Criar as instancias dentro do código, mas caso futuramente
Forem criar as instancias de via dentro do jogo, usaremos
a função instance_create_layer(), que aprenderemos mais tarde
*/

if global.vidas <= identificadorVida{
	sprite_index = sprVidaUsada
}
else{
	sprite_index = sprBola
}