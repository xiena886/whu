
  for i = 1:N
    
    if starhl(i) == 0  && starhr(i) ~= 0
    Rl(i) = 0;
    Ql(i) = 0;
    lam0l(i) = 0;
    lam1l(i) = 0;
    al(i) = 0;
    Rr(i) = 1/54*(9*g*ur(i)*(2*starhr(i)-3*A*ur(i).^2)-2*ur(i).^3);
    Qr(i) = -1/9*(ur(i).^2+3*g*(starhr(i)+3*A*ur(i).^2));
    lam0r(i) = 2*sqrt(-Qr(i))*cos(1/3*acos(Rr(i)./(sqrt(-Qr(i).^3))))+2/3*ur(i);
    lam1r(i) = 2*sqrt(-Qr(i))*cos(1/3*(acos(Rr(i)./(sqrt(-Qr(i).^3)))+2*pi))+2/3*ur(i);
    ar(i) = max([lam0r(i), lam0l(i),lam1r(i), lam1l(i),0]);
    elseif starhr(i) == 0 && starhl(i) ~= 0
    Qr(i) = 0;
    Rr(i) = 0;
    lam0r(i) = 0;
    lam1r(i) = 0;
    ar(i) = 0;
    Rl(i) = 1/54*(9*g*ul(i)*(2*starhl(i)-3*A*ul(i).^2)-2*ul(i).^3);
    Ql(i) = -1/9*(ul(i).^2+3*g*(starhl(i)+3*A*ul(i).^2));
    lam0l(i) = 2*sqrt(-Ql(i))*cos(1/3*acos(Rl(i)./(sqrt(-Ql(i).^3))))+2/3*ul(i);
    lam1l(i) = 2*sqrt(-Ql(i))*cos(1/3*(acos(Rl(i)./(sqrt(-Ql(i).^3)))+2*pi))+2/3*ul(i);
    al(i) = min([lam0r(i), lam0l(i),lam1r(i), lam1l(i),0]);
    elseif starhr(i) == 0 && starhl(i) == 0
    Rl(i) = 0;
    Ql(i) = 0;
    lam0l(i) = 0;
    lam1l(i) = 0;
    al(i) = 0;
    Rr(i) = 0;
    Qr(i) = 0;
    lam0r(i) = 0;
    lam1r(i) = 0;
    ar(i) = 0;

    else
    Rl(i) = 1/54*(9*g*ul(i)*(2*starhl(i)-3*A*ul(i).^2)-2*ul(i).^3);
    Ql(i) = -1/9*(ul(i).^2+3*g*(starhl(i)+3*A*ul(i).^2));
    lam0l(i) = 2*sqrt(-Ql(i))*cos(1/3*acos(Rl(i)./(sqrt(-Ql(i).^3))))+2/3*ul(i);
    lam1l(i) = 2*sqrt(-Ql(i))*cos(1/3*(acos(Rl(i)./(sqrt(-Ql(i).^3)))+2*pi))+2/3*ul(i);
    Rr(i) = 1/54*(9*g*ur(i)*(2*starhr(i)-3*A*ur(i).^2)-2*ur(i).^3);
    Qr(i) = -1/9*(ur(i).^2+3*g*(starhr(i)+3*A*ur(i).^2));
    lam0r(i) = 2*sqrt(-Qr(i))*cos(1/3*acos(Rr(i)./(sqrt(-Qr(i).^3))))+2/3*ur(i);
    lam1r(i) = 2*sqrt(-Qr(i))*cos(1/3*(acos(Rr(i)./(sqrt(-Qr(i).^3)))+2*pi))+2/3*ur(i);
    ar(i) = max([lam0r(i), lam0l(i),lam1r(i), lam1l(i),0]);
    al(i) = min([lam0r(i), lam0l(i),lam1r(i), lam1l(i),0]);
    end
    % oml(i) = 1/3*sqrt(ul(i).^2+3*g*starhl(i)+3*g*A*ul(i).^2);
    % omr(i) = 1/3*sqrt(ur(i).^2+3*g*starhr(i)+3*g*A*ur(i).^2);
    % al(i) = min(2/3*ul(i)-2*oml(i),2/3*ur(i)-2*omr(i));
    % ar(i) = max(2/3*ul(i)+2*oml(i),2/3*ur(i)+2*omr(i));
    
    %ar(i) = max(abs(ul(i))+sqrt(g*starhl(i)),abs(ur(i))+sqrt(g*starhr(i)));
     if (a_max<max(abs(ar(i)),abs(al(i))))
     a_max=max(abs(ar(i)),abs(al(i)));
     end
    %计算最大局部传播速度
    % a_max(step) = max(ar(i),-al(i));
    %a_max = max(a(i));
  end
%计算最大局部传播速度
% a_max(step) = max(ar(i),-al(i));
% a_max = max(a);
%计算时间步长
dt = CFL*dx/a_max;
%更新时间t
if (t + dt) >tend
    dt = tend - t;
    t = tend;
else
    t = t + dt;
end

