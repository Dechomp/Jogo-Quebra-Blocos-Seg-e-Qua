//Caso a vida chegue a zero, encerra o jogo e mostra a tela de fim;

if global.vidas <= 0{
	global.isFimJogo = true
	
	/*
	Queremos mostrar a tela de fim de jogo, mas como fazemos isto?
	Para isto, usarermos a função layer_set_visible()
	Descrição:
	function layer_set_visible(layer_id: String OR Id. Layer, visible: Bool) -> Undefined
	With this function you can toggle the visibility of a layer.
	layer_id  The unique ID value of the layer to target (or the layer name as a string)
	visible Whether the layer should be visible (true) or not (false)
	
	Tradução:
	Função  layer_set_visible(layer_id: nome em texto ou o ID da layer, visible: valor booleano) retorno -
	indefinido ou vazio
	Com esta função, você consegue trocar a visibilidade de uma layer
	layer_id: O unico valor de ID da layer alvo(ou o nome da layer como uma string(texto))
	visible: Se a layer vai ser mostrada(true) ou não(false)
	
	Ou seja, quando quisermos mostrar a tela, ela iniciará no true, e depois quando reiniciarmos o jogo
	Ela ficará no false
 	*/
	
	layer_set_visible("TelaMorte", true)
	layer_set_visible("TelaMorteFundo", true)
	
	/*
	Testamos e funiconou, mas o player ainda pode jogar, para evitarmos isto, vamos bloquear
	Uando o exit, toda vez que o isFimJogo for verdadeiro
	*/
}