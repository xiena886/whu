function [wl,wr,Bl,Br]=reconstructionwb(wc,Bc,dwc,dBc)

   global N dx
  
    for i = 1:N-1
    wl(i) = wc(i) + (dx/2.0) * dwc(i);
    wr(i) = wc(i+1) - (dx/2.0) * dwc(i+1);
    Bl(i) = Bc(i) + (dx/2.0) * dBc(i);
    Br(i) = Bc(i+1) - (dx/2.0) * dBc(i+1); 
    end
    wl(N) = wc(N) + (dx/2.0) * dwc(N);
    wr(N) = wc(N);
    Bl(N) = Bc(N) + (dx/2.0) * dBc(N);
    Br(N) = Bc(N);  
    
   end
   