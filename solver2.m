function [uc,hc,huc,wc,Bc]=solver2(hc,huc,sl,s,sr,F1,F2,F3,Bc,hsc,husc,Bsc)
    global N  epsilon dt dx   

        for i=2:N
          hc(i) = 0.5*(hsc(i)+hc(i)) - 0.5*dt/dx*(F1(i)-F1(i-1));
          huc(i) = 0.5*(husc(i)+huc(i)) - 0.5*dt/dx*(F2(i)-F2(i-1)) + 0.5*dt/dx*(sl(i)+s(i-1)+s(i)+sr(i-1));
          Bc(i) = 0.5*(Bsc(i)+Bc(i)) - 0.5*dt/dx*(F3(i)-F3(i-1));
        end 
          hc(1) = hc(2);
          huc(1) = huc(2);
          Bc(1) = Bc(2);

          % hc(N) = hc(N-1);
          % huc(N) = huc(N-1);
          % Bc(N) = Bc(N-1);


      for i = 1:N
         wc(i) = hc(i) + Bc(i);
        if hc(i) <= epsilon
         uc(i) = sqrt(2.0) * hc(i) .* huc(i) ./ sqrt(hc(i)^4 + max(hc(i)^4, 1.0E-15));
        else
         uc(i) = huc(i) ./ hc(i);
         huc(i) = uc(i).*hc(i);
        end
     end



