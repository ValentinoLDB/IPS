function plot_TCompara(t, x1, x2, titulo, Senial1, Senial2, eje_x, eje_y)
  Mx1 = abs(x1);
  Fx1 = angle(x1);
  Mx2 = abs(x2);
  Fx2 = angle(x2);
  color = 'b';
  letra = 18; % Tamaño de la letra
  grosor = 1;

  figure('units', 'normalized', 'outerposition', [0.1 0.1 0.7 0.7]); % Creo y maximizo la figura.

  % Subgráfico 1: Magnitud
  subplot(2, 1, 1);
  plot(t, Mx1, color, 'LineWidth', 4);
  hold on;
  plot(t, Mx2, 'm', 'LineWidth', 2);
  legend({Senial1, Senial2}, 'FontSize', 14, 'TextColor', 'black');
  lim_Mod = [t(1) t(end) min(Mx1) - 1 max(Mx1) + 1];
  axis(lim_Mod);
  grid on; % Grilla
  set(gca, 'FontSize', 8); % Tamaño de letra para la leyenda y ejes.
  xlabel(eje_x, 'Interpreter', 'Latex', 'FontSize', letra);
  ylabel('Magnitud', 'Interpreter', 'Latex', 'FontSize', letra);
  title(titulo, 'Interpreter', 'Latex', 'FontSize', letra);

  % Subgráfico 2: Fase
  subplot(2, 1, 2);
  plot(t, Fx1, color, 'LineWidth', 4);
  hold on;
  plot(t, Fx2, 'm', 'LineWidth', 2);
  legend({Senial1, Senial2}, 'FontSize', 14, 'TextColor', 'black');
  lim_Frec = [t(1) t(end) min(Fx1) - 1 max(Fx1) + 1];
  axis(lim_Frec);
  grid on; % Grilla
  set(gca, 'FontSize', 8); % Tamaño de letra para la leyenda y ejes.
  xlabel(eje_x, 'Interpreter', 'Latex', 'FontSize', letra);
  ylabel('Fase', 'Interpreter', 'Latex', 'FontSize', letra);
  title('Fase', 'Interpreter', 'Latex', 'FontSize', letra);
end

