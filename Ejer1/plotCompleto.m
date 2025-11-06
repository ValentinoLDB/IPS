function plotCompleto (t, x, titulo, eje_x)
  % Realiza un grafico de un SVIC limitando sus ejes.

  Mx=abs(x);
  Fx=angle(x);
  color='b';
  letra=18; %tamanio de la letra
  grosor=1;
  figure('units', 'normalized', 'outerposition', [0.1 0.1 0.7 0.7]);

  %%% MODULO %%%
  subplot(2,1,1);   plot(t,Mx,color); % Grafico. Color y grosor.
  lim_Mod=[t(1) t(end) min(Mx)-1 max(Mx)+1];
  axis(lim_Mod); grid on; % Limites de los ejes. Grilla.
  set(gca,'FontSize', 10); % Tamanio de letra.
  xlabel(eje_x, 'Interpreter', 'Latex', 'FontSize', letra); % Nombro el eje x.
  ylabel('abs()', 'Interpreter', 'Latex', 'FontSize', letra); % Nombro el eje y.
  title(titulo, 'Interpreter', 'Latex', 'FontSize', letra); % Coloco titulo para el grafico

  %%% FASE %%%
  subplot(2,1,2);   plot(t,Fx,color); % Grafico. Color y grosor.
  lim_Fase=[t(1) t(end) min(Fx)-1 max(Fx)+1];
  axis(lim_Fase); grid on; % Limites de los ejes. Grilla.
  set(gca,'FontSize', 10); % Tamanio de letra.
  xlabel(eje_x, 'Interpreter', 'Latex', 'FontSize', letra); % Nombro el eje x.
  ylabel('angle(X)', 'Interpreter', 'Latex', 'FontSize', letra); % Nombro el eje y.
  title('Fase', 'Interpreter', 'Latex', 'FontSize', letra); % Coloco titulo para el grafico.

end
