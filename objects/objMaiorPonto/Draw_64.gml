//Analiza para ver se a pontuação atual é maior que a maior pontuação
//Se for verdadeiro, armazenamos este valor

if global.pontos > global.maiorPontuacao{
	global.maiorPontuacao = global.pontos
}



//Mostrar com alguns zeros na frente
if global.pontos < 10{
	mensagem = "0000" + string(global.maiorPontuacao)
}
else if global.pontos < 100{
	mensagem = "000" + string(global.maiorPontuacao)
}
else if global.pontos < 1000{
	mensagem = "00" + string(global.maiorPontuacao)
}
else if global.pontos < 10000{
	mensagem = "0" + string(global.maiorPontuacao)
}
else{
	mensagem = string(global.maiorPontuacao)
}

//Cria a mensagem da maior pontuação
mensagemMaiorPontos = "Maior pontuacao: " + mensagem

draw_set_font(fntPontos)
draw_set_halign(fa_center)
draw_set_valign(fa_top)

draw_text(x, y, mensagemMaiorPontos)







