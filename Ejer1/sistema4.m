function [Y] = sistema4(x)
  Y(1)=0.25*x(1) ;
  for k = 2:length(x)
      Y(k)=0.25*x(k)-0.25*x(k-1)-0.5*Y(k-1) ;
end
