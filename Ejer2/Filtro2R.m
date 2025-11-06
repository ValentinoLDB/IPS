function [y] = Filtro2R(x)
  for k= 1:8820
      y(k)=x(k);
  end
  for k = 8821:26460
          y(k)=x(k)-0.45*x(k-8820) ;
  end
  for k = 26461:length(x)
          y(k)=x(k)-0.45*x(k-8820)+0.091125*x(k-26460);
  end
end
