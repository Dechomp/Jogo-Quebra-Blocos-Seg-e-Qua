//Toda vez que colidir com o objPlayer
//Aumentamos o número de batidas
batidas++

//Diminuimos o valor da velocidade pulo(Consecutivamente, fazendo o coração subir)
velocidadePulo = -4

//Se o coração tivesse pulando para direita, vai pular para esquerda
//E vice-versa
if direcaoHorizontal >= 0{
	direcaoHorizontal = -2.2
	giro = -5
}
else{
	direcaoHorizontal = 2.2
	giro = 5
}