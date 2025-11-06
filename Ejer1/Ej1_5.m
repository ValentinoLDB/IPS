clc;
close all;
clear all;
format long

numAl = 029152; % Número de alumno de Tiago Klimavicius
[N, x] = senial(numAl);
I = 0.5;
t = 0:15;

%%% SISTEMA 1 %%%
y1 = sistema1(x);
[s, Y1] = TFTD(y1, I);
plotCompleto(s, Y1, 'TFTD numérico de la salida Y al sistema 1. Módulo:', 'S');

%%% SISTEMA 2 %%%
y2 = sistema2(x);
[s, Y2] = TFTD(y2, I);
plotCompleto(s, Y2, 'TFTD numérico de la salida Y al sistema 2. Módulo:', 'S');

%%% SISTEMA 3 %%%
y3 = sistema3(x);
[s, Y3] = TFTD(y3, I);
plotCompleto(s, Y3, 'TFTD numérico de la salida Y al sistema 3. Módulo:', 'S');

%%% SISTEMA 4 %%%
y4 = sistema4(x);
[s, Y4] = TFTD(y4, I);
plotCompleto(s, Y4, 'TFTD numérico de la salida Y al sistema 4. Módulo:', 'S');

