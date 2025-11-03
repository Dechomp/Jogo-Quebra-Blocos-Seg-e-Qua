if global.isFimJogo{
	exit
}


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



if !global.isStart{
	x = objPlayer.x
	y = objPlayer.y - 20
	direcaoVertical = 0
	direcaoHorizontal = 0
	if keyboard_check(vk_up) or keyboard_check(ord("W")){
		//Assim que apertado, inciamos o jogo
		global.isStart = true
		direcaoVertical = -1
		
		/*
			Vamos calcular se estamos na esquerda ou na direita da sala
			A partir do meio da mesma
			Para calcular o meio, pegamos a largura da sala e dividimos
			Por dois, ou seja, calculamos a metade
			Se eu estiver antes da metade(o meu x é menor que a metade -
			- da sala) estou na esquerda, portanto a bola irá para direita
			Se eu estiver no meio ou depois da metade da largura (meu x-
			- é igual ou maior que a metade da largura), estou na direita
			- portanto a bola irá para esquerda
		*/
		
		if x < room_width / 2{
			direcaoHorizontal = 1
		}
		else{
			direcaoHorizontal = -1
		}
	}
}
//Se começou o jogo
else{
	/*
		Primeiro, vamos criar as rebitadas da bola
		Para isto, iremos usaremos novamente a função place_meeting()
		Só que desta vez, verificando se há colisão das paredes ou -
		- com o player
		Então, dependendo de onde a bola bater, ela irá na direção -
		- oposta
		Ou seja, se bater na esquerda no objColisao, ela vai
		- para direita
		Se bater na direita no objColisao, ela vai para esquerda
		Se bater encima, vai para baixo
		E por fim, se ela estiver indo para baixo e colidir com -
		- o player, ela voltá a subir
		Explicação da função place_meeting: objBola.create linha 18
	*/
	
	//Com o objColisao
	//Verificar colisão acima
	if place_meeting(x, y - velocidade, objColisao){
		/*
		Assim que acontecer, vamos verificar se o valor da direção armazenada é negativa, pois se for,
		Receberemos o valor invertido, se não, receberemos o valor normal
		*/
		if sign(direcaoVerticalArmazenada) == -1{
			direcaoVertical = direcaoVerticalArmazenada * -1
		}
		else{
			direcaoVertical = direcaoVerticalArmazenada
		}
	}
	
	//Verificar a colisão na esquerda
	if place_meeting(x - velocidade,y,objColisao){
		//Quando for na esquerda precisamos verificar se  a colisão armazenda é negativa, se sim, recebela
		//vezes -1, se não, receb-la normal
		
		if sign(direcaoHorizontalArmazenada) == -1{
			direcaoHorizontal = direcaoHorizontalArmazenada * -1
		}
		else{
			direcaoHorizontal = direcaoHorizontalArmazenada
		}
		
	}
	//Verificar a colisão na direita
	if place_meeting(x + velocidade, y, objColisao){
		//Quando for na direita precisamos verificar se  a colisão armazenda é positiva, se sim, recebela
		//vezes -1, se não, recebe-la normal
		if sign(direcaoHorizontalArmazenada) == 1{
			direcaoHorizontal = direcaoHorizontalArmazenada * -1
		}
		else{
			direcaoHorizontal = direcaoHorizontalArmazenada
		}
	}
	
	
	
	
	
	//Começo da destruição dos blocos
	/*
	Nós queremos que, toda vez que eu acerta um bloco
	Iremos mandar a bolinha para outro lado e destruiremos -
	- o bloco que acertamos
	Mas como até agora nós apenas verificamos com o -
	- "tipo", não importava com qual  instancia eu fiz colisão
	Só que agora, queremos destruir uma instancia espefica
	Para isto, nós temos que, verificar se aconteceu uma colisão
	E se aconteceu, vamos pegar a identificação daquela instancia -
	- e destrui-la
	Para isto, usaremos a função instance_place()
	Descrição da função:
	function instance_place(x: Real, y: Real, obj:-
	Id. TileMapElement OR Asset. GMObject OR -
	- Constant.All OR Array) -> Id. Instance
	With this function you can check a position for a collision- 
	- with another instance or all instances of an object-
	using the collision mask of the instance that runs the code -
	-for the check.
	X The x position to check for instances.
	Y The y position to check for instances.
	obj The object to check for instances of.
	
	Tradução:
	Função instace_place(z: valor real, y: valor real, obj: Id. do 
	elemento do TileMap ou uma imagem do Asset. ou um Objeto, constante -
	- todos os objetos ou um vetor de objetos) retorno é o ID da instancia
	Com esta função, você consegue checar uma posição para um colisão com outra instancia -
	ou todas as instancias de um objeto usando a marcará de colisão de uma instancia -
	- desta compilação do código para checar
	X A posição x para checar a instancia
	Y A posição y para checar a instancia
	obj O objeto para checar a instancia dele 
	
	Agora que sabemos usar tanto o place_meeting() quanto o instace_place(), agora vamois programar
	a colisão com o objBloco, de dependendo de onde colidirmos, iremos para a direção oposta
	*/
	//Colisão encima
	if place_meeting(x, y - velocidade, objBloco){
		blocoColidido = instance_place(x, y - velocidade, objBloco)
		
		/*
		Assim que acontecer, vamos verificar se o valor da direção armazenada é negativa, pois se for,
		Receberemos o valor invertido, se não, receberemos o valor normal
		*/
		if sign(direcaoVerticalArmazenada) == -1{
			direcaoVertical = direcaoVerticalArmazenada * -1
		}
		else{
			direcaoVertical = direcaoVerticalArmazenada
		}
		
		instance_destroy(blocoColidido)
		//direcaoVertical = 1
	}
	
	//Colisão embaixo
	if place_meeting(x, y + velocidade, objBloco){
		blocoColidido = instance_place(x, y + velocidade, objBloco)
		
		/*
		Quando for embaixo , vamos verificar se o valor da direção armazenada é positiva, pois se for,
		Receberemos o valor invertido, se não, receberemos o valor normal
		*/
		if sign(direcaoVerticalArmazenada) == 1{
			direcaoVertical = direcaoVerticalArmazenada * -1
		}
		else{
			direcaoVertical = direcaoVerticalArmazenada
		}
		
		instance_destroy(blocoColidido)
		//direcaoVertical = -1
	}
	
	//Primeiro, checar onde aconteceu a colisão
	//Colisão a esquerda
	if place_meeting(x - velocidade, y, objBloco){
		//Agora que sabemos que ouve uma colisão, iremos pegar o ID da instancia que colidimos	
		//Vamos criar uma váriável e usar ela como referencia
		blocoColidido = instance_place(x - velocidade, y, objBloco)
		
		/*
		Agora que sabemos qual é o bloco, iremos destrui-lo, para isto, usaremos a função
		instace_destroy()
		Descrição:
		function instance_destroy([id: Asset.GMObject OR Id. Instance OR Constant.All],-
		- [execute_event_flag: Bool]) -> Undefined
		You call this function whenever you wish to destroy an instance, -
		- normally triggering a Destroy Event and also a Clean Up Event.
		id The instance ID or object_index to destroy (optional, default is the calling instance)
		execute_event_flag	Set to true or false to perform the destroy event or -
		- not (optional, default is true)
		
		Tradução:
		Função instance_destroy([id: Objeto or Id do objeto ou Constante todos os objetos], -
		- [execute_event_flag: valor booleano]) retorno vazio ou indefinido
		Você chama esta função quado desejar destruir uma instancia, normalmente resulta um evento de
		Destruição e também um ebento de Limpeza
		id O ID da instancia ou o index do objeto para destuir (opcional, pois o padrão é destuir a -
		- instancia que chamou a função)
		execute_event_flag Configura para verdadeiro ou falso para performar o evento de destruição -
		- ou não (opcional, pois o padrão é verdadeiro)
		
		Ou seja, por isto não colocamos para destuir o objBloco direto, pois deste jeito,  iriamos -
		- destruir todas as instancia do objBloco, agora, passando para ele a variável blocoCOlidido
		destuiremos apenas este bloco
		
		)
		*/
		
		instance_destroy(blocoColidido)
		
		//Quando for na esquerda precisamos verificar se  a colisão armazenda é negativa, se sim, recebela
		//vezes -1, se não, receb-la normal
		if sign(direcaoHorizontalArmazenada) == -1{
			direcaoHorizontal = direcaoHorizontalArmazenada * -1
		}
		else{
			direcaoHorizontal = direcaoHorizontalArmazenada
		}
	}
	
	//Colisão na direita
	if place_meeting(x + velocidade,y, objBloco){
		blocoColidido =  instance_place(x + velocidade, y, objBloco)
		instance_destroy(blocoColidido)
		//Quando for na direita precisamos verificar se  a colisão armazenda é positiva, se sim, recebela
		//vezes -1, se não, recebe-la normal
		if sign(direcaoHorizontalArmazenada) == 1{
			direcaoHorizontal = direcaoHorizontalArmazenada * -1
		}
		else{
			direcaoHorizontal = direcaoHorizontalArmazenada
		}
	}
	
	
	
	//Lembrando que o padrão está seguindo os dizeres na colisão a esquerda 
	
	/*
	O que são Regiões?
	Regiões é uma forma de organizar o código, de modo que ajuda a identificar
	Vários processos parecidos ou ralcionados em um mesmo lugar
	A sintax é
	#region (nome da região)
	***************Código
	#endregion
	*/
	#region Interação com o player
		//Mandando a bola para cima
		if place_meeting(x, y + velocidade, objPlayer){
			//direcaoVertical = -1
			/*
			Dentro do jogo, queremos que, quanto mais no centro, menos velocidade
			na horizontal ele ganha, e quanto mais nas pontas, mais velocida na 
			horizontal
			Ou seja, como o x dos dos objetos já estão no meio dos sprites
			E já sabemos que hoube colisão
			Nós pegarmos o x dos dois e veremos se:
			Caso a distancia entre os dois seja menos de 10 pixes, a direção
			Horizontal vai ser bem pequena (0.2)
			Caso seja uma distancia até 20, será média (0.5)
			Caso seja entre 30 px, será normal (1)
			Mais que isto, será alta (1.2)
			
			Para armazenar a distancia, usaremos uma variável 
			*/
			/*
				Executamos e vimos que um dos erros, é sempre ir para a direita
				Para corrigirmos isto, multiplicaremos o númerp vez a distancia
				Assim, cobnseguiremos ver se a distancia está indo oara esquerda ou
				direit, mas se apenas multiplicarmos, veremos que ela irá muito longe
				Pois se só quisermos mudar a direção, basta apenas multiplicarmos por -1
				se for na esquerda, mas para não aumentar a quantidade de código/ if e else
				Usaremos uma fubção chamada sign
				Descrição:
				function sign(n: Real) -> Real
				This function returns whether a number is positive, negative 
				or neither and returns 1, -1, 0 respectively.
				n The number to get the sign of.
				
				Tradução:
				Função  sign(n: valor Real) retorno do tipo Real
				Esta função retorna quando um numero é positivo, negativo ou nulo
				e retorna 1, -1 e o repectivamente
				m O número para pegar o sinal
				
				Ou seja, multiplicaremos o valor da drieção vezes o valor de função
				sign usando a disancia como parametro
			*/
			
			
		
			distancia = x - objPlayer.x
			
			if distancia >= - 20 and distancia <= 20{
				direcaoHorizontal = 0.2 * sign(distancia)
				direcaoVertical = - 1.8
			} 
			else if distancia >= -40 and distancia <= 40{
				direcaoHorizontal = 0.5 * sign(distancia)
				direcaoVertical = - 1.5
			}
			else if distancia >= -60 and distancia <= 60{
				direcaoHorizontal = 1 * sign(distancia)
				direcaoVertical = - 1
			}
			else{
				direcaoHorizontal = 1.2 * sign(distancia)
				direcaoVertical = - 0.8
			}
			
			//Podemos fazer a mesma coisa com os blocos
			//Para isto, é só copiar esta lógica e apenas trocas de objPlayer
			//o id do bloco, e por enquanto apenas nas condições verticais dos blocos
			
			//Assim que calculou a direção, armazenaremos o valor
			direcaoVerticalArmazenada = direcaoVertical
			direcaoHorizontalArmazenada = direcaoHorizontal
			
		}
	#endregion
	
}
//No fim soma as direções em suas respectivas variáveis vezes
//a velocidade

x += direcaoHorizontal * velocidade
y += direcaoVertical * velocidade