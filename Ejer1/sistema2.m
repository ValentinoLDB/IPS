function [Y] = sistema2(x)
  Y(1)=0.5*x(1) ;
  for k = 2:length(x)
      Y(k)=0.5*x(k)-0.5*x(k-1);
end
