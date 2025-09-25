function [wll,wrr,BB]=SR1(wl,Bl,wr,Br)
  global N
  
  for i=1:N
            wll(i) = wl(i) + max(0,min(Br(i)-Bl(i),wr(i)-wl(i)));
            wrr(i) = wr(i) + max(0,min(Bl(i)-Br(i),wl(i)-wr(i)));
            BB(i) = max(Bl(i),Br(i));


  end

   
        
        
        