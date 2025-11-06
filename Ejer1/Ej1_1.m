clc, close all, clear all
numAl=029152; % Numero de alumno de Tiago Klimavicius
[N,x]=senial(numAl) ;

plotCompletoSVID(N, x, 'Senial X','N','X[N]')

[s,X]=TFTD(x,0.5);
plotCompleto(s, X , 'TFTD de la Senial X. Modulo:', 's')

