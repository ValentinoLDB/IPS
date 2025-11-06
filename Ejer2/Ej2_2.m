clc, close all, clear all

numAl=029152;

[n, h] = hcanald(numAl);

HA=sistemah(DeltaK(n));

plotSVIDComparacion(n, HA , n , h ,'Comparativa entre las respuestas impulsionales' ,'H canal','H sistema','N','H(N)');
