function [dwc,dBc]=reconstruction(wl,wr,Bl,Br,dwc,dBc)

   global N dx
    
   %Step 2----NPP 修正斜率
   for i = 2:N
   if wr(i-1) < Br(i-1) || wl(i) < Bl(i)
       aaa=1;
   dwc(i) = minminmod((Bl(i)-Br(i-1))/dx,(wl(i)-wr(i-1))/dx);
   dBc(i) = minminmod((Bl(i)-Br(i-1))/dx,(wl(i)-wr(i-1))/dx);
   else
       dwc(i) = dwc(i);
       dBc(i) = dBc(i);
   end
   end
   if  wl(1) < Bl(1) || wr(1) < Br(1)
       dwc(1) = minminmod((Bl(1)-Br(1))/dx,(wl(1)-wr(1))/dx);
       dBc(1) = dwc(1);
   else
       dwc(1) = dwc(1);
       dBc(1) = dBc(1);
   end
   

   
    % for i = 1:N-1
    % wl(i) = wc(i) + (dx/2.0) * dwc(i);
    % wr(i) = wc(i+1) - (dx/2.0) * dwc(i+1);
    % Bl(i) = Bc(i) + (dx/2.0) * dBc(i);
    % Br(i) = Bc(i+1) - (dx/2.0) * dBc(i+1); 
    % end
    % wl(N) = wc(N) + (dx/2.0) * dwc(N);
    % wr(N) = wc(N);
    % Bl(N) = Bc(N) + (dx/2.0) * dBc(N);
    % Br(N) = Bc(N);  

   end
   