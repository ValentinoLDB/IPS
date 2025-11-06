clc;
close all;
clear all;
format long

numAl = 029152; % Número de alumno de Tiago Klimavicius
[N, x] = senial(numAl);
t = 0:15;

%%% SISTEMA 1 %%%
y1 = sistema1(x);
plotCompletoSVID(N, y1, 'Salida del Sistema 1', 'N', 'y1(N)');

%%% SISTEMA 2 %%%
y2 = sistema2(x);
plotCompletoSVID(N, y2, 'Salida del Sistema 2', 'N', 'y2(N)');

%%% SISTEMA 3 %%%
y3 = sistema3(x);
plotCompletoSVID(N, y3, 'Salida del Sistema 3', 'N', 'y3(N)');

%%% SISTEMA 4 %%%
y4 = sistema4(x);
plotCompletoSVID(N, y4, 'Salida del Sistema 4', 'N', 'y4(N)');

