/*
Geralmente os scripts servem para facilitar as criação de funções dentro do sistema
Neste script, farmos as funções de salvamento e carragamento do jogo

O primeiro passo a se fazer é criar duas função, salvarJogo e carregarJogo

Quando formos salvar o jogo, temos que passar qual é o arquivo que queremos salvar
E ao invés de criar uma variável global para isto, vamos receber o nome do arquivo como parâmetro

Mas ao fazer isto, criamos um certo "problema", pois se esquecermos de passar o nome do arquivo
Dará erro no código, para isto não acontecer, vamos receber um nome padrão, isto fará com que ele 
Use um nome como referencia caso esquecemos ou não quisermos passar um nome para a função
Para fazer isot, basta recebermos o nome como se fosse uma variável
Ao final do nome do arquivo, sempre deve guardar o tipo do arquivo como .ini, que é o tipo dos arquivos 
de save do Game Maker

*/

//Função para salvar os dados do jogo
function salvarJogo(nomeArquivo = "saveJogo.ini"){
	/*
	Quando queremos manipular um arquivo de salve, a primeira coisa a se fazer, é abrir o arq
	Para fazermos isto, usarmeos a função ini_open()
	Descrição:
	function ini_open(name: String) -> Undefined
	This opens an ini_file for reading and/writing.
	name The filename for the .ini file.
	
	Tradução:
	Função ini_open(name: tipo String) retorno nulo ou indefinido
	Esta função abre um arquivo ini para ler e/ou escrever nele
	name O nome do arquivo ini
	*/
	
	//Então, abrimos a conexão com o arquivo passando o nomeArquivo como referencia
	ini_open(nomeArquivo)
	
	/*
	Assim que abrimos, podemos começar a escrever nele, para escrever informações, podemos usar duas funções
	O ini_write_real e a ini_write_string
	Elas possuem praticamente a mesma funcionabilidade, sendo a única diferença é que a ini_write_real
	Escreve informações númericas e a string informações de texto
	Descrições:
	****** O que está dentro dos parenteses siginifica que é um ou outro, sendo da esquerda do tipo String
			E o da direita do tipo real
	function ini_write_(string ou real)(section: String, key: String, value: (String ou real)) -> Undefined
	You can use this function to write a (string (text) ou real (Number)) to an ini data file.
	section	The section of the .ini to write to.
	key	The key within the relevant section of the .ini to write to.
	value The (string ou real) to write to the relevant destination.
	
	Traduções
	Função ini_write_(string ou real(section: valor String, key: valor String, value: (String ou real))
	retorno vazio ou indefinido
	Você pode usar esta função para escrever um valor (do tipo String(texto) ou do tipo real(Número))
	para um arquivo de dados do tipo ini
	section: O valor chave referente a uma sessão do arquivo .ini a ser escrito
	key: O valor chave referente ao nome único do dado de uma sessão do arquivo .ini a ser escrito
	value: O valor do tipo (string ou real) a ser escrito referente ao destino
	
	
	Ou seja, quando quisermos salvarmos um dado precisaremos de:
	Primeiro, passar qual vai ser a sessão do dado, a qual podemos chamar também de categoria
	Se fossemos fazer um jogo de RPG, este campo seria por exemplo, a categoria Status do Personagem
	Ou seja, tudo aquilo relacionado ao status do personagem
	
	Segundo, os nomes dos campos aonde seram guardados os valores, podemos chamar também de nome da variável
	Por exemplo, no mesmo exemplo anterior, aqui dariamos nomes aos campos como HP, Força, Velocidade, etc
	
	Por fim, os valores a serem guardos
	Por exemplo, em HP ficará armazenado 250, na força 130, em velocidade 40, etc
	
	No nosso caso, por enquanto, vamos salvar qual é a maior pontuação do jogo
	*/
	ini_write_real("Pontuacao", "maiorPontucao", global.maiorPontuacao)
	
	/*
	Assim que terminarmos de fazer todas as operações, fecharemos o arquivo usando a função ini_close()
	Descrição:
	function ini_close() -> String
	This function should be called the moment you are finished reading or writing to any open ini file.
	
	FUnçãi ini_close() retorno do tipo String
	Esta função pode ser chamada no momento que você finalizar de ler ou escrever em qualquer arquivo ini
	aberto
	*/
	ini_close()
}

//Função para carregar os dados do jogo
function carregarJogo(nomeArquivo = "saveJogo.ini"){
	//Quando quisermos carregar os dados, o processo é parecido
	
	//Primeiro abrimos o arquivo
	ini_open(nomeArquivo)
	
	/*
	Como agora faremos o carregamento dados, não faremos mais a escrita deles, faremos um leitura
	Para isto, usaremos as funções ini_read_real e ini_read_string que possuem a mesma dfireça das de write
	
	*************Farei a diferenciação igual das outras funções, esquerda é dos tipos String e Direita dos
	tipos reais
	Descrições:
	function ini_read_(string ou real)(section: String, key: String, default: (String ou real)) -> 
	(String ou real)
	You can use this function to read a (string (text) ou real) from an ini data file.
	section The section of the .ini to read from.
	key	The key within the relevant section of the .ini to read from.
	default	The (string ou real) to return if a (string ou real) is not found in the defined place 
	(or the .ini file does not exist). Must be a (string ou real).
	
	Traduções:
	Função ini_read_(string ou real)(section: tipo String, key: tipo string, default: tipo (String ou real)
	retorno do tipo(string ou real)
	Você pode usar esta função, para ler um valor (string ou real) de um arquivo de dados ini 
	section: O valor chave referente a uma sessão do arquivo .ini a ser lido
	key: O valor chave referente ao nome único do dado de uma sessão do arquivo .ini a ser lido
	default O valor (string ou real) a ser retortando se um valor (string ou real) não é achado no local 
	indicado (ou se o aruqivo ini não existir). Deve sser um valor (string ou real)
	
	Ou seja, se escrever tudo certinho mas o jogo não tenha sido salvo ainda, podemos ultilizar o valor 
	padrão (no nosso caso, 0) ou se achar, receber o valor salvo ou o valor padrão
	
	No nosso caso, na variável global maiorPontuacao irremos receber o retorno desta função
	*/
	
	//Passo o mesmo caminho do write e passando 0 como valor padrão
	global.maiorPontuacao = ini_read_real("Pontuacao", "maiorPontucao", 0)
	
	//Como já terminamos de ler, basta fechar o arquivo novamente
	ini_close()
	
	/*
	Agora, vamos chamar as funções em seus repectitivos lugares
	*********Detalhe, caso queira ver o arquivo criado basta ir em (lembrando que o que está
				em parenteses é ára ser subistituido):
	C:\Users\SeuUsuario\AppData\Local\NomeDoJogo
	Disco local -> Usuários -> (Seu Usuário) -> AppData -> Local -> (Nome do seu jogo)
	E abrir o arquivo com o nome do arquivo que você definiu
	
	Se não achar, basta abrir o cmd e digitar o seguinte comando
	cd C:\Users\(Seu Usuario)\AppData\Local\(NomeDoJogo) 
	E depois digitar
	(nome do arquivo) open
	
	E agora, toda vez que chamar esta função, mesmo que o jogo tenha sido fechado, ele ainda
	Vai conseguir buscar os dados salvos se achar o Arquivo e o caminho.
	*/
}