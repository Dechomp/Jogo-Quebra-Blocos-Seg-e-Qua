if global.isFimJogo{
	exit
}

//Assim que terminar criar, vamos descer todos os blocos até 
//um chegar na posição que queiramos
//E a validação vai ser, se não houver bloco nesta posição, continue descendo, e 
//para validar, vamops criar uma variável global d everdadeiro ou falso
//E assim que tiver um bloco na posição certa, ele pulará o código

//Nós usaremops uma função parecida com o break, ouy seja, pulará o código
if global.posicaoCerta{ 
	exit
}

if y < 320 {
	y ++
}
else{
	global.posicaoCerta = true
}