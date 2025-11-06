%TFTD de la x[N] ingresada con |s|<I
function [s,X] = TFTD(x,I)
  N=0:length(x)-1 ;
  s= -I:0.001:I ;
  for k = 1:length(s)
    X(k)=sum(x.*exp(-1i*2*pi*s(k)*N));
  end
end
