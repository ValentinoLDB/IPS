function [y] = sistemah(x)
  % Inicialización del vector de salida con ceros (para evitar errores en indices no inicializados)
  y = zeros(size(x));

  %retrasos
  r1 = 8820;
  r2 = 17640;

  % Cálculo de la salida del sistema
  for k = 1:length(x)
    y(k) = x(k);
    if k > r1
      y(k) = y(k) + 0.45 * x(k - r1);
    end
    if k > r2
      y(k) = y(k) + 0.2025 * x(k - r2);
    end
  end
end

