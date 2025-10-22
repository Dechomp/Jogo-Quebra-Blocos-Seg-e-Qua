/*Como agora podemos destruir os blocos, assim que forem destruidos, -
- iremos aumentar os pontos
*/

global.pontos += 10
//Agora que  configuramos o pontos, iremos mostra-los na tela
//Vamos criar o objPontos

//Diminui a quantidade
global.quantBlocos--
/*
Para poderemos fazer o controle de criação dos blocos, vamos criar
um objeto para isto
*/

//Vamos verificar qual que era o tipo do bloco
//Se ele for um com bola, iremos criar um a bola no lugar que ele foi
//Destruido
if sprite_index == sprBlocoBola{
	//Criamos a bola
	instance_create_layer(x,y,"Instances", objBola)
}

if sprite_index == sprBlocoVida{
	//Cria a vida
	instance_create_layer(x,y,"Instances", objVidaColetavel)
}