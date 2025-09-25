 function [starBl,starBr,starhl,starhr]=SR2(wl,Bl,wr,Br,wll,wrr,BB)
     global N
     for i=1:N
            % starhl(i) = wll(i) - max(Bl(i),Br(i));
            % starhr(i) = wrr(i) - max(Bl(i),Br(i));
            starhl(i) = max(wl(i)-BB(i),0);
            starhr(i) = max(wr(i)-BB(i),0);
     end
     for i=1:N
            if Bl(i) >= Br(i)
             starBl(i) = BB(i);
             starBr(i) = BB(i) - (wrr(i) - wr(i));
            else
             starBl(i) = BB(i) - (wll(i) - wl(i));
             starBr(i) = BB(i);
            end
    
     end