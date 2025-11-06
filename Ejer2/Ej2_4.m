clc, close all, clear all

[x, fs] = audioread('audio.wav');

numAl = 029152;
[n, h] = hcanald(numAl);

N = 0:36000;

HA = sistemah(DeltaK(N));

HF2R = Filtro2R(DeltaK(N));
HFF2 = conv(HA, HF2R);

plotCompletoSVID(0:length(HFF2)-1, HFF2, ...
    'Respuesta Impulsional de la cascada con filtro de 2 ramas', 'n', 'h[n]');

HF3R = Filtro3R(DeltaK(N));
HFF3 = conv(HA, HF3R);

plotCompletoSVID(0:length(HFF3)-1, HFF3, ...
    'Respuesta Impulsional de la cascada con filtro de 3 ramas', 'n', 'h[n]');


