function plotCompletoSVID(n, x, titulo, eje_x, eje_y)
  % Realiza un grafico de un SVID limitando sus ejes.

  color='b';
  letra=18; %tamanio de la letra
  grosor=1;
  figure('units','normalized','outerposition',[0.1 0.1 0.7 0.7]);
  stem(n, x, color, 'Linewidth',grosor)

  limites=[n(1) n(end) (min(x)-1) (max(x)+1)]; %limites de los ejes
  axis(limites);
  grid on;

  set(gca,'FontSize', 10); % Tamanio de letra para la leyenda y ejes.
  xlabel(eje_x, 'Interpreter', 'Latex', 'FontSize', letra); % Nombro el eje x.
  ylabel(eje_y, 'Interpreter', 'Latex', 'FontSize', letra); % Nombro el eje y.
  title(titulo, 'Interpreter', 'Latex', 'FontSize', letra); % Coloco titulo para el grafico

end
