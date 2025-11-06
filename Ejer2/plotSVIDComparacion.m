function plotSVIDComparacion(n1, x1, n2, x2, titulo, Senial1, Senial2, eje_x, eje_y)
  % Definición de los límites de la gráfica
  limites = [n1(1) n1(end) min(x1) - 1 max(x1) + 1];

  % Parámetros de la gráfica
  color = 'b';
  letra = 18; % Tamaño de la letra
  grosor = 1;

  % Creación de la figura
  figure('units', 'normalized', 'outerposition', [0.1 0.1 0.7 0.7]);

  % Ploteo de la primera señal
  stem(n1, x1, color, 'Linewidth', grosor);
  hold on;

  % Ploteo de la segunda señal
  stem(n2, x2, 'm', 'Linewidth', grosor);

  % Configuración de la leyenda
  legend({Senial1, Senial2}, 'FontSize', 16, 'TextColor', 'black');

  % Configuración de los ejes y la cuadrícula
  axis(limites);
  grid on;

  % Ajuste de la fuente de los ejes
  set(gca, 'FontSize', 8);

  % Etiquetas de los ejes y título
  xlabel(eje_x, 'Interpreter', 'Latex', 'FontSize', letra);
  ylabel(eje_y, 'Interpreter', 'Latex', 'FontSize', letra);
  title(titulo, 'Interpreter', 'Latex', 'FontSize', letra);
end

