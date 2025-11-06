clc, close all, clear all

[x, fs] = audioread('audio.wav');
letra = 18; % Tamaño de la letra

sonido = x(:, 1);
y1 = sistemah(sonido);

while true
    disp('Seleccione una opción:');
    disp('1. Reproducir audio original');
    disp('2. Reproducir audio con eco');
    disp('3. Graficar y salir');
    opcion = input('Ingrese su opción: ');

    switch opcion
        case 1
            disp('Reproduciendo el audio original...');
            sound(sonido, fs);
            pause(length(sonido) / fs + 1);
        case 2
            disp('Reproduciendo el audio con eco...');
            sound(y1, fs);
            pause(length(y1) / fs + 1);
        case 3
            disp('Saliendo...');
            break;
        otherwise
            disp('Opción no válida. Intente nuevamente.');
    end
end

% Graficar los resultados
figure('units', 'normalized', 'outerposition', [0.1 0.1 0.7 0.7]);

subplot(2, 1, 1), plot(1:length(sonido), sonido, 'b');
grid on;
xlabel('t', 'Interpreter', 'Latex', 'FontSize', letra);
ylabel('x(t)', 'Interpreter', 'Latex', 'FontSize', letra);
title('Señal x(t)', 'Interpreter', 'Latex', 'FontSize', letra);

subplot(2, 1, 2), plot(y1, 'b');
grid on;
xlabel('t', 'Interpreter', 'Latex', 'FontSize', letra);
ylabel('y(t)', 'Interpreter', 'Latex', 'FontSize', letra);
title('Salida y(t) al sistema', 'Interpreter', 'Latex', 'FontSize', letra);

