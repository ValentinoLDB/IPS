function h =Resp_Imp4(t)
  h(1)=1/4 ;
  for k = 0:length(t)-2
      h(k+2)=(-3/8)*(-0.5)^(k) ;
end
