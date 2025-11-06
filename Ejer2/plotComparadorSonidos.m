function plotComparadorSonidos(t, x,y,x1,x2, eje_x)
  grosor=8;

  letra=23; % Tamanio de la letra

  figure('units', 'normalized', 'outerposition', [0 0 1 1]); % Creo y maximizo la figura.

  subplot(1,4,1);   plot(t,x,'b'); % Grafico. Color (y marcador) y grosor.

  limites=[t(1) t(end) (min(x)-0.2) (max(x)+0.2)];
  axis(limites); grid on; % Limites de los ejes. Grilla.
  set(gca,'FontSize', 10);
  xlabel(eje_x, 'Interpreter', 'Latex', 'FontSize', letra); % Nombro el eje x.
  ylabel('x(t)', 'Interpreter', 'Latex', 'FontSize', letra); % Nombro el eje y.
  title('Sonido Original', 'Interpreter', 'Latex', 'FontSize', letra); % Coloco titulo para el grafico



  subplot(1,4,2);   plot(t,y,'g'); % Grafico. Color (y marcador) y grosor.

  limites=[t(1) t(end) (min(y)-0.2) (max(y)+0.2)];
  axis(limites); grid on; % Limites de los ejes. Grilla.
  set(gca,'FontSize', 8);
  xlabel(eje_x, 'Interpreter', 'Latex', 'FontSize', letra); % Nombro el eje x.
  ylabel('y(t)', 'Interpreter', 'Latex', 'FontSize', letra); % Nombro el eje y.
  title('Sonido con ECO', 'Interpreter', 'Latex', 'FontSize', letra); % Coloco titulo para el grafico

  subplot(1,4,3);   plot(t,x1,'k'); % Grafico. Color (y marcador) y grosor.

  limites=[t(1) t(end) min(x1)-0.2 max(x1)+0.2];
  axis(limites); grid on; % Limites de los ejes. Grilla.
  set(gca,'FontSize', 8);
  xlabel(eje_x, 'Interpreter', 'Latex', 'FontSize', letra); % Nombro el eje x.
  ylabel('y1(t)', 'Interpreter', 'Latex', 'FontSize', letra); % Nombro el eje y.
  title('Salida al filtro 2R', 'Interpreter', 'Latex', 'FontSize', letra); % Coloco titulo para el grafico

   subplot(1,4,4);   plot(t,x2,'r'); % Grafico. Color (y marcador) y grosor.

  limites=[t(1) t(end) min(x2)-0.2 max(x2)+0.2];
  axis(limites); grid on; % Limites de los ejes. Grilla.
  set(gca,'FontSize', 8);
  xlabel(eje_x, 'Interpreter', 'Latex', 'FontSize', letra); % Nombro el eje x.
  ylabel('y2(t)', 'Interpreter', 'Latex', 'FontSize', letra); % Nombro el eje y.
  title('Salida al filtro 3R', 'Interpreter', 'Latex', 'FontSize', letra); % Coloco titulo para el grafico
end
