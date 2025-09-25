function [ul,ur,wl,wr,Bl,Br]=restep1(uc,wc,Bc,duc,dwc,dBc)
    global N dx
   %second-order
   %Step 1
   %计算交错点的左右极限值
    for i = 1:N-1
    
    ul(i) = uc(i) + (dx/2.0) * duc(i);
    ur(i) = uc(i+1) - (dx/2.0) * duc(i+1);
    wl(i) = wc(i) + (dx/2.0) * dwc(i);
    wr(i) = wc(i+1) - (dx/2.0) * dwc(i+1);
    Bl(i) = Bc(i) + (dx/2.0) * dBc(i);
    Br(i) = Bc(i+1) - (dx/2.0) * dBc(i+1);

    end
   
    ul(N) = uc(N) + (dx/2.0) * duc(N);
    ur(N) = uc(N);
    wl(N) = wc(N) + (dx/2.0) * dwc(N);
    wr(N) = wc(N);
    Bl(N) = Bc(N) + (dx/2.0) * dBc(N);
    Br(N) = Bc(N);  
