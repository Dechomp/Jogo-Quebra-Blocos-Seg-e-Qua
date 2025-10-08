/*
O outside room é ativado, toda vez que a instacia sai da sala
Como nós só temos uma direção possivel para sair
Iremos utilizala
Ok, mas como vamos utiliza-la?
Nós queremos que toda vez que a bolnha saia da sala:
1 - Diminui a vida em 1
2 - Faça uma animação de dano
3 - Crie uma nova bolinha

Então, primeiro vamos começar pelo mais fácil, diminuir a 
quantidade de vidas em 1
*/

global.vidas--

//Primeira parte feita, agora inicaremos uma animação de dano
//Para isto, criaremos um objeto chamado objDano, e cria-lo
//No x de onde a bolinha saiu, deixar até a animação acabar e 
//depois destrui-lo

