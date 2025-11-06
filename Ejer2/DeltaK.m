function Y =DeltaK(N)
  for i=1:length(N)
    if N(i)==0
        Y(i)=1;
    end
    if N(i)~=0
            Y(i)=0;
    end
  end
end
