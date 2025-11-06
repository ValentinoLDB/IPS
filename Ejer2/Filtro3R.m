function [y] = Filtro3R(x)
  for k= 1:8820
      y(k)=x(k);
  end
  for k = 8821:26461
          y(k)=x(k)-0.45*x(k-8820) ;
  end
  for k = 26461:35280
          y(k)=x(k)-0.45*x(k-8820)+0.091125*x(k-26460);
  end
  for k = 35281:length(x)
          y(k)=x(k)-0.45*x(k-8820)+0.091125*x(k-26460)-0.04100625*x(k-35280);
  end
end
