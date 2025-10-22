//Primeiro, o coração ficará descendo até encostar no player
if batidas == 0{
	y += 2
}
//Se já tiver batida 5 vezes (uma para iniciar a contagem e as outras enquato está tentando pegar a vida)
else if batidas == 5{
	//Destroi este coração e aumenta  a quantidade de vidas
	global.vidas++
	instance_destroy()
} 
//Se não for nehuma das opções anteriores
else{
	//Começamos fazendo a conta da gravidade, no caso, pega o valor anterior e soma mais a gravidade
	//Isto fará o coração ficar subindo e descendo toda vez que acertarmos o coração
	velocidadePulo += gravidade
	
	//No fim soma no y
	y += velocidadePulo
	//Soma a direção horizontal
	x += direcaoHorizontal
	
	//Faz o coração girar
	image_angle += giro
}