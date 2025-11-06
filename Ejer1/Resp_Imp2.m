function h = Resp_Imp2(N)
  for i=1:length(N)
    h(i)=DeltaK(N(i))/2 - DeltaK(N(i)-1)/2 ;
end
