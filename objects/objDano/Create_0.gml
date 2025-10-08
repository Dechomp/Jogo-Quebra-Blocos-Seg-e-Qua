/*
Toda vez que criamos uma instacia do objDano nós 
usaremos um novo evento, o alarm
Sobre o alarm temos algumas coisas a dizer
1º É que eles funcionam iguais a um vetor, ou seja
o primeiro alarm, vai ser o alrm na posição 0
O segundo na posição 1, etc
2º Para eles funcionarem, temos que passar um tempo
para eles, e ao final do tempo, eles executarão o código
3º eles funcionam a base de fps(Frames por segundo)
Como cada segundo possui 60 frames, para cada segundo
Que quisermos, usaremos a base de 60, e depois 
multiplaremos ou dividimos pela quantidade que quisermos
Ou seja, caso quereimos que algo só aconteça daqui a 2
segundos no primeiro alarm, a sintax ficaria assim
alarm[0] = 60 * 2
*/
alarm[0] = 60 * 2