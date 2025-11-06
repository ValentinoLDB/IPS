clc, close all, clear all

% Cargar archivo de audio
[x, fs] = audioread('audio.wav');

numAl = 029152;
[n, h] = hcanald(numAl);

% Procesamiento de señales
sonido = x(1:length(x), 1);
y = sistemah(sonido);
y_filtrada2 = Filtro2R(y);
y_filtrada3 = Filtro3R(y);

t = 1:length(y);

% Menú interactivo para seleccionar qué audio reproducir
while true
    disp('Seleccione una opción:');
    disp('1. Reproducir audio original');
    disp('2. Reproducir audio con ECO');
    disp('3. Reproducir audio con el filtro de 2 Ramas');
    disp('4. Reproducir audio con el filtro de 3 Ramas');
    disp('5. Graficar y Salir');

    opcion = input('Ingrese su opción: ');

    switch opcion
        case 1
            disp('Reproduciendo el audio original...');
            sound(sonido, fs);
            pause(length(sonido) / fs + 1);
        case 2
            disp('Reproduciendo el audio con ECO...');
            sound(y, fs);
            pause(length(y) / fs + 1);
        case 3
            disp('Reproduciendo el audio con el filtro de 2 Ramas...');
            sound(y_filtrada2, fs);
            pause(length(y_filtrada2) / fs + 1);
        case 4
            disp('Reproduciendo el audio con el filtro de 3 Ramas...');
            sound(y_filtrada3, fs);
            pause(length(y_filtrada3) / fs + 1);
        case 5
            disp('Saliendo...');
            break;
        otherwise
            disp('Opción no válida. Intente nuevamente.');
    end
end

% Graficar las señales
plotComparadorSonidos(t, sonido, y, y_filtrada2, y_filtrada3, 't');

