/*
Quando a instancia do objVIda for criada, ela irá criar um 
identifcador para ela
Que irá começar em 1, e vai aumentar após isto
Faremos a verificação através da váriável global quantVidas
Se ela exitir, ela aumentrá a quantidade
Se ela não existir, aumentará em 1 a variável
E após criar, para não perdemos o valor de identificação, iremos
Armazenalo em uma variável, para sabermos qual instancia é qual
*/
if variable_global_exists("quantVidas"){
	global.quantVidas++
}
else{
	global.quantVidas = 1
}

identificadorVida = global.quantVidas