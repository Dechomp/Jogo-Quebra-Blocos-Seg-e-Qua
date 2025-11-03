//Para não perder a variável
if ! variable_global_exists("maiorPontuacao"){
	global.maiorPontuacao = 0
}

//Assim que o objMaiorPontos for criado, iremos chamar a função carregarJogo, assim
//ele já recberá a maior pontuação salva, e caso não exista, receberá 0
carregarJogo()

//Lembrando que passar o nome do arquivo não é obrigatório, pois já existe um nome padrão