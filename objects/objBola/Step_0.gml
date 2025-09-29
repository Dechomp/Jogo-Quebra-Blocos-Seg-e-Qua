/*
Primeiro, no inicio do jogo, a bola vai acompanhar o player
Por enquanto, vamos apenas checar se as direções são iguais a zero
Se sim, vamos seguir o player
*/
/* Jeito "errado" de verificar o incio do jogo
if direcaoHorizontal == 0 and direcaoVertical == 0{
	x = objPlayer.x
}
*/
/*E para começar o jogo, vamos adcionar a tecla W ou seta para cima
Mas, temos que fazer uma validação para isto, então vamos criar uma
- variavel
*/

// Jeito "certo"
//Então caso o jogo não esteja iniciado, iremos seguir o player
//E esperar a tecla para cima ser apertada
if !isStart{
	x = objPlayer.x
	if keyboard_check(vk_up) or keyboard_check(ord("W")){
		//Assim que apertado, inciamos o jogo
		isStart = true
		direcaoVertical = -1
	}
}

//No fim soma a direções em suas respectivas variaveis vezes
//a velocidade

x += direcaoHorizontal * velocidade
y += direcaoVertical * velocidade