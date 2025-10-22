if global.isFimJogo{
	exit
}
//Região da criação dos blocos
#region Criar Blocos
	//Aqui usaremos assim que, a quantidade de blocos chegar a zero
	if global.quantBlocos == 0{
		//Alteração
		global.posicaoCerta = false
		
		//Começaremos a criar os blocos, usando um laço de repetição
		//Por enquanto, vamos criar apenas uma linha 
		i = 0
		while i < 4{
		//Criaremos um, bloco do lado do outro, no caso, cada um
		//Terá 64 blocos de distancia, para calcular isto, começaremos
		// do 64, e acada bloco criador, multiplicaremos por i, afinal,
		//ele começa do 1 até a quantidade, ou seja, este será o
		//valor no x, enquanto ao y, começaremos do 0
		//e no final do while, enquanto não houver um bloco
		//Aonde queremos que seja o incio, aumentaremos o valor de y
		//Resultando no bloco abaixando automáticamente
		
		//Criando a variável j
		j = 1
		
		while j <= 9{
			instance_create_layer(64 * j, - 64 * i, "Instances", objBloco)
			j ++
		}
		j --
		//Quando criar, aumenta o valor de i e define a quantidade de blocos
		//Criamos por linha, agora criaremos por colunas, usaremos a mesma lógica
		//A diferença, é que para isto, usaremos mais um laço e também ao invés
		//De positivo, deixaremos negativo
		//E usaremos uma nova váriável, o j
		//Então, toda vez que chegarmos no total de linhas, sairemos de um laço
		//Para entrar no de colunas
		i ++
		} 
		global.quantBlocos = i * j
	}
	
	
	
#endregion
