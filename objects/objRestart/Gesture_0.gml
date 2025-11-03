//Toda vez que clicarmos no botão
//Rsetaremos todas as variáveis do jogo, e depois esconderemos as tela de morte

//Reset dos pontos
global.pontos = 0

//Reset das vidas
global.vidas = 3

//Reseta para o inicio do jogo
global.isStart = false

//Não haverá blocos na posição certa
global.posicaoCerta = false

//Não haverá blocos
global.quantBlocos = 0

//Não haverá bolinhas
global.quantBolinhas = 0

//A quantidade de vidas mostrada, iniciára vazia
global.quantVidas = 0


//Agora, também chamaremos a função de salvar o jogo
salvarJogo()
//Lembrando que passar o nome do arquivo não é obrigatório, pois já existe um nome padrão


//Reiniciamos o jogo
room_restart()


//Professor, por que resetamos todas as variáveis, se vamos usar o rrom restart?
//Pois, quando usamos o room_restart, ele não apaga a existencia das variáveis globais
//Fazendo com que os nossos contaodres não voltem ao estado inicial

//Por fim, escondemos as duas layers de morte
layer_set_visible("TelaMorte", false)
layer_set_visible("TelaMorteFundo", false)